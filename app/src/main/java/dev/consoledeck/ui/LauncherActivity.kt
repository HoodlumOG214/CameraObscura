package dev.consoledeck.ui

import android.app.Activity
import android.content.Intent
import android.graphics.Color
import android.net.Uri
import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.ViewGroup
import android.widget.Button
import android.widget.HorizontalScrollView
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import dev.consoledeck.data.ConsoleDeckDatabase
import dev.consoledeck.data.GameTitleEntity
import dev.consoledeck.diagnostics.CrashLogger
import dev.consoledeck.media.MediaScanner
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
    private lateinit var modals: LauncherModals

    private lateinit var carouselRow: LinearLayout
    private lateinit var titleLabel: TextView
    private lateinit var subtitleLabel: TextView
    private lateinit var statusLabel: TextView
    private lateinit var playButton: Button
    private lateinit var folderButton: Button

    private var titles: List<GameTitleEntity> = emptyList()
    private var selectedIndex: Int = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        db = ConsoleDeckDatabase.get(this)
        crashLogger = CrashLogger(this, db.exitLogDao())
        modals = LauncherModals(this)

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
            text = "?"
            setOnClickListener { modals.show(LauncherModalMode.GUIDE, onPickFolder = { openFolderPicker() }) }
        })
        header.addView(Button(this).apply {
            text = "i"
            setOnClickListener { modals.show(LauncherModalMode.INFO) }
        })
        header.addView(Button(this).apply {
            text = "+ Title"
            setOnClickListener { seedSampleTitle() }
        })
        root.addView(header)

        val scroll = HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = false
        }
        carouselRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(8, 24, 8, 24)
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
            setPadding(0, 4, 0, 4)
        }
        statusLabel = TextView(this).apply {
            textSize = 13f
            setTextColor(Color.parseColor("#7CE0A3"))
            setPadding(0, 0, 0, 14)
        }

        val actions = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
        }
        playButton = Button(this).apply {
            text = "Play"
            isEnabled = false
            setOnClickListener {
                val current = titles.getOrNull(selectedIndex) ?: return@setOnClickListener
                launchTitle(current.id, current.mediaTreeUri)
            }
        }
        folderButton = Button(this).apply {
            text = "Pick Folder"
            isEnabled = false
            setOnClickListener { openFolderPicker() }
        }
        actions.addView(playButton, LinearLayout.LayoutParams(280, ViewGroup.LayoutParams.WRAP_CONTENT))
        actions.addView(folderButton, LinearLayout.LayoutParams(280, ViewGroup.LayoutParams.WRAP_CONTENT))

        root.addView(titleLabel)
        root.addView(subtitleLabel)
        root.addView(statusLabel)
        root.addView(actions)

        setContentView(root)

        val prefs = getSharedPreferences("consoledeck_prefs", MODE_PRIVATE)
        if (!prefs.getBoolean("seen_install_guide", false)) {
            prefs.edit().putBoolean("seen_install_guide", true).apply()
            modals.show(LauncherModalMode.GUIDE, onPickFolder = { openFolderPicker() })
        }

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

    private fun openFolderPicker() {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION)
        }
        startActivityForResult(intent, REQ_PICK_FOLDER)
    }

    @Deprecated("Using standard Activity result API for minimal dependencies")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != REQ_PICK_FOLDER || resultCode != RESULT_OK) return
        val uri: Uri = data?.data ?: return
        try {
            contentResolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
        } catch (_: SecurityException) {
            // Provider did not grant persistable permission
        }
        val current = titles.getOrNull(selectedIndex) ?: return
        val probe = MediaScanner.probeTreeUri(this, uri.toString())
        val updated = current.copy(
            mediaTreeUri = uri.toString(),
            updatedAt = System.currentTimeMillis()
        )
        uiScope.launch {
            db.gameTitleDao().upsert(updated)
            val msg = if (probe.ready) {
                "Media ready: ${probe.matchedName} (${probe.kind})"
            } else {
                "No default.xbe or .iso found in selected folder"
            }
            Toast.makeText(this@LauncherActivity, msg, Toast.LENGTH_SHORT).show()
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
                    if (playButton.isEnabled) {
                        launchTitle(current.id, current.mediaTreeUri)
                    } else {
                        openFolderPicker()
                    }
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
            subtitleLabel.text = "Tap '+ Title' to add a collection entry."
            statusLabel.text = ""
            playButton.isEnabled = false
            folderButton.isEnabled = false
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
        val probe = MediaScanner.probeTreeUri(this, current.mediaTreeUri)
        titleLabel.text = current.title
        subtitleLabel.text = current.subtitle.ifBlank { "Folder: ${current.folderName}" }
        statusLabel.text = if (probe.ready) {
            "Ready: ${probe.matchedName} (${probe.kind})"
        } else {
            "Missing media — tap Pick Folder (needs default.xbe or .iso)"
        }
        statusLabel.setTextColor(if (probe.ready) Color.parseColor("#7CE0A3") else Color.parseColor("#F4B860"))
        playButton.isEnabled = probe.ready
        folderButton.isEnabled = true
    }

    private fun seedSampleTitle() {
        val now = System.currentTimeMillis()
        val id = "title_${now % 10000}"
        uiScope.launch {
            db.gameTitleDao().upsert(
                GameTitleEntity(
                    id = id,
                    title = "Title ${titles.size + 1}",
                    subtitle = "Select folder with default.xbe or .iso",
                    folderName = "title_${titles.size + 1}",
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
        private const val REQ_PICK_FOLDER = 2001
    }
}
