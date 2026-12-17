package dev.consoledeck.ui

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.net.Uri
import android.os.Bundle
import android.provider.DocumentsContract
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
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.collectLatest
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class LauncherActivity : Activity() {
    private lateinit var backdropController: ParallaxBackdropController
    private val uiScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private lateinit var db: ConsoleDeckDatabase
    private lateinit var crashLogger: CrashLogger
    private lateinit var modals: LauncherModals

    private lateinit var carouselRow: LinearLayout
    private lateinit var titleLabel: TextView
    private lateinit var subtitleLabel: TextView
    private lateinit var readinessLabel: TextView
    private lateinit var playButton: Button

    private var titles: List<GameTitleEntity> = emptyList()
    private var selectedIndex: Int = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        db = ConsoleDeckDatabase.get(this)
        crashLogger = CrashLogger(this, db.exitLogDao())
        modals = LauncherModals(
            context = this,
            onPickFolder = { launchFolderPicker() },
            onGuideDismissed = {
                getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                    .edit()
                    .putBoolean(KEY_SEEN_GUIDE, true)
                    .apply()
            }
        )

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
            text = "Folder"
            setOnClickListener { launchFolderPicker() }
        })
        header.addView(Button(this).apply {
            text = "+ Sample"
            setOnClickListener { seedSampleTitle() }
        })
        header.addView(Button(this).apply {
            text = "?"
            setOnClickListener { modals.show(LauncherModals.Mode.GUIDE) }
        })
        header.addView(Button(this).apply {
            text = "i"
            setOnClickListener { modals.show(LauncherModals.Mode.INFO) }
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
            setPadding(0, 4, 0, 4)
        }
        readinessLabel = TextView(this).apply {
            textSize = 13f
            setTextColor(Color.parseColor("#7FD68A"))
            setPadding(0, 0, 0, 12)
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
        root.addView(readinessLabel)
        root.addView(playButton, LinearLayout.LayoutParams(320, ViewGroup.LayoutParams.WRAP_CONTENT))

        val backdropView = android.widget.ImageView(this)
        val hostFrame = android.widget.FrameLayout(this).apply {
            addView(
                backdropView,
                android.widget.FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
                )
            )
            addView(
                root,
                android.widget.FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
                )
            )
        }
        backdropController = ParallaxBackdropController(this, backdropView)
        setContentView(hostFrame)

        uiScope.launch {
            db.gameTitleDao().observeAll().collectLatest { list ->
                titles = list
                if (selectedIndex >= titles.size) selectedIndex = (titles.size - 1).coerceAtLeast(0)
                renderCarousel()
            }
        }

        val seenGuide = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .getBoolean(KEY_SEEN_GUIDE, false)
        if (!seenGuide) {
            modals.show(LauncherModals.Mode.GUIDE)
        }
    }

    override fun onResume() {
        super.onResume()
        if (::backdropController.isInitialized) backdropController.start()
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
                    if (playButton.isEnabled) {
                        launchTitle(current.id, current.mediaTreeUri)
                    }
                    return true
                }
            }
        }
        return super.onKeyDown(keyCode, event)
    }

    private fun launchFolderPicker() {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
            addFlags(
                Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
            )
        }
        startActivityForResult(intent, REQ_PICK_MEDIA_TREE)
    }

    @Deprecated("Using standard Activity result API for minimal dependencies")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != REQ_PICK_MEDIA_TREE || resultCode != RESULT_OK) return
        val treeUri: Uri = data?.data ?: return
        try {
            contentResolver.takePersistableUriPermission(
                treeUri,
                Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            )
        } catch (_: SecurityException) {
        }

        uiScope.launch {
            val found = withContext(Dispatchers.IO) { probeMediaInTree(treeUri) }
            val folderName = treeUri.lastPathSegment?.substringAfterLast(':') ?: "media_folder"
            val now = System.currentTimeMillis()
            val id = "dir_${folderName.hashCode()}"
            val ready = found != null
            db.gameTitleDao().upsert(
                GameTitleEntity(
                    id = id,
                    title = folderName,
                    subtitle = if (ready) "Detected: $found" else "No default.xbe or .iso found",
                    folderName = folderName,
                    mediaTreeUri = if (ready) treeUri.toString() else null,
                    sortOrder = titles.size,
                    createdAt = now,
                    updatedAt = now
                )
            )
            Toast.makeText(
                this@LauncherActivity,
                if (ready) "Ready: $found" else "Folder added (missing default.xbe / .iso)",
                Toast.LENGTH_SHORT
            ).show()
        }
    }

    private fun probeMediaInTree(treeUri: Uri): String? {
        val docId = DocumentsContract.getTreeDocumentId(treeUri)
        val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(treeUri, docId)
        val projection = arrayOf(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
        contentResolver.query(childrenUri, projection, null, null, null)?.use { cursor ->
            val nameIdx = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
            while (cursor.moveToNext()) {
                val name = if (nameIdx >= 0) cursor.getString(nameIdx).orEmpty() else continue
                val lower = name.lowercase()
                if (lower == "default.xbe" || lower.endsWith(".iso")) {
                    return name
                }
            }
        }
        return null
    }

    private fun renderCarousel() {
        carouselRow.removeAllViews()
        if (titles.isEmpty()) {
            titleLabel.text = "No titles yet"
            subtitleLabel.text = "Tap 'Folder' to select a game directory or '+ Sample' to test."
            readinessLabel.text = ""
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
        val isReady = current.mediaTreeUri != null || current.id.startsWith("sample_")
        titleLabel.text = current.title
        subtitleLabel.text = current.subtitle.ifBlank { "Folder: ${current.folderName}" }
        readinessLabel.text = if (isReady) "Media ready" else "Missing default.xbe / .iso"
        readinessLabel.setTextColor(Color.parseColor(if (isReady) "#7FD68A" else "#E07A7A"))
        playButton.isEnabled = isReady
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

    override fun onPause() {
        if (::backdropController.isInitialized) backdropController.stop()
        super.onPause()
    }

    override fun onDestroy() {
        super.onDestroy()
        uiScope.cancel()
    }

    companion object {
        const val EXTRA_GAME_ID = "extra_game_id"
        const val EXTRA_MEDIA_TREE_URI = "extra_media_tree_uri"
        private const val REQ_PICK_MEDIA_TREE = 2001
        private const val PREFS_NAME = "consoledeck_launcher_prefs"
        private const val KEY_SEEN_GUIDE = "seen_install_guide"
    }
}
