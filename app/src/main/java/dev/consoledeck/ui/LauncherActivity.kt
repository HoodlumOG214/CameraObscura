package dev.consoledeck.ui

import android.app.Activity
import android.content.Intent
import android.graphics.Color
import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.ViewGroup
import android.widget.Button
import android.widget.HorizontalScrollView
import android.widget.LinearLayout
import android.widget.TextView
import dev.consoledeck.data.ConsoleDeckDatabase
import dev.consoledeck.data.GameTitleEntity
import dev.consoledeck.diagnostics.CrashLogger
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.collectLatest
import kotlinx.coroutines.launch

class LauncherActivity : Activity() {
    private val uiScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private lateinit var db: ConsoleDeckDatabase
    private lateinit var crashLogger: CrashLogger

    private lateinit var carouselRow: LinearLayout
    private lateinit var titleLabel: TextView
    private lateinit var subtitleLabel: TextView
    private lateinit var playButton: Button

    private var titles: List<GameTitleEntity> = emptyList()
    private var selectedIndex: Int = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        db = ConsoleDeckDatabase.get(this)
        crashLogger = CrashLogger(this, db.exitLogDao())

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#101216"))
            setPadding(48, 36, 48, 36)
        }

        val header = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        header.addView(TextView(this).apply {
            text = "ConsoleDeck"
            textSize = 24f
            setTextColor(Color.WHITE)
        }, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))

        header.addView(Button(this).apply {
            text = "+ Sample Title"
            setOnClickListener { seedSampleTitle() }
        })
        root.addView(header)

        val scroll = HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = false
        }
        carouselRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(8, 32, 8, 32)
        }
        scroll.addView(carouselRow)
        root.addView(scroll, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))

        titleLabel = TextView(this).apply {
            textSize = 22f
            setTextColor(Color.WHITE)
        }
        subtitleLabel = TextView(this).apply {
            textSize = 14f
            setTextColor(Color.parseColor("#AAB2C0"))
            setPadding(0, 4, 0, 16)
        }
        playButton = Button(this).apply {
            text = "Play"
            isEnabled = false
            setOnClickListener {
                val current = titles.getOrNull(selectedIndex) ?: return@setOnClickListener
                launchTitle(current.id, current.mediaTreeUri)
            }
        }

        root.addView(titleLabel)
        root.addView(subtitleLabel)
        root.addView(playButton, LinearLayout.LayoutParams(320, ViewGroup.LayoutParams.WRAP_CONTENT))

        setContentView(root)

        uiScope.launch {
            db.gameTitleDao().observeAll().collectLatest { list ->
                titles = list
                if (selectedIndex >= titles.size) selectedIndex = (titles.size - 1).coerceAtLeast(0)
                renderCarousel()
            }
        }
    }

    override fun onResume() {
        super.onResume()
        uiScope.launch {
            crashLogger.recordRecentGameExits(gameProcessSuffix = ":game")
        }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        if (titles.isNotEmpty()) {
            when (keyCode) {
                KeyEvent.KEYCODE_DPAD_RIGHT -> {
                    selectedIndex = (selectedIndex + 1) % titles.size
                    renderCarousel()
                    return true
                }
                KeyEvent.KEYCODE_DPAD_LEFT -> {
                    selectedIndex = if (selectedIndex - 1 < 0) titles.size - 1 else selectedIndex - 1
                    renderCarousel()
                    return true
                }
                KeyEvent.KEYCODE_BUTTON_A, KeyEvent.KEYCODE_ENTER -> {
                    val current = titles[selectedIndex]
                    launchTitle(current.id, current.mediaTreeUri)
                    return true
                }
            }
        }
        return super.onKeyDown(keyCode, event)
    }

    private fun renderCarousel() {
        carouselRow.removeAllViews()
        if (titles.isEmpty()) {
            titleLabel.text = "No titles yet"
            subtitleLabel.text = "Tap '+ Sample Title' to seed a test entry."
            playButton.isEnabled = false
            return
        }

        titles.forEachIndexed { index, item ->
            val selected = index == selectedIndex
            val card = Button(this).apply {
                text = item.title
                alpha = if (selected) 1.0f else 0.55f
                setPadding(36, 48, 36, 48)
                setOnClickListener {
                    selectedIndex = index
                    renderCarousel()
                }
            }
            val params = LinearLayout.LayoutParams(340, 220).apply {
                setMargins(0, 0, 24, 0)
            }
            carouselRow.addView(card, params)
        }

        val current = titles[selectedIndex]
        titleLabel.text = current.title
        subtitleLabel.text = current.subtitle.ifBlank { "Folder: ${current.folderName}" }
        playButton.isEnabled = true
    }

    private fun seedSampleTitle() {
        val now = System.currentTimeMillis()
        val id = "sample_${now % 10000}"
        uiScope.launch {
            db.gameTitleDao().upsert(
                GameTitleEntity(
                    id = id,
                    title = "Sample Title ${titles.size + 1}",
                    subtitle = "Clean-room test entry",
                    folderName = "sample_${titles.size + 1}",
                    sortOrder = titles.size,
                    createdAt = now,
                    updatedAt = now
                )
            )
        }
    }

    fun launchTitle(gameId: String, mediaTreeUri: String?) {
        val now = System.currentTimeMillis()
        uiScope.launch { db.gameTitleDao().markPlayed(gameId, now) }
        val intent = Intent(this, GameActivity::class.java).apply {
            putExtra(EXTRA_GAME_ID, gameId)
            putExtra(EXTRA_MEDIA_TREE_URI, mediaTreeUri)
        }
        startActivity(intent)
    }

    override fun onDestroy() {
        super.onDestroy()
        uiScope.cancel()
    }

    companion object {
        const val EXTRA_GAME_ID = "extra_game_id"
        const val EXTRA_MEDIA_TREE_URI = "extra_media_tree_uri"
    }
}
