package dev.consoledeck.ui

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.Settings
import android.view.Gravity
import android.view.KeyEvent
import android.view.ViewGroup
import android.widget.Button
import android.widget.FrameLayout
import android.widget.HorizontalScrollView
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import dev.consoledeck.R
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
import java.io.File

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
    private var storageRequested: Boolean = false

    private data class MediaStatus(
        val ready: Boolean,
        val directory: File,
        val foundFile: String?
    )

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
                requestStorageIfNeeded()
            }
        )

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#B0101216"))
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
            text = "Storage"
            setOnClickListener { requestStorageIfNeeded(force = true) }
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
        readinessLabel = TextView(this).apply {
            textSize = 13f
            setTextColor(Color.parseColor("#7FD68A"))
            setPadding(0, 0, 0, 12)
        }
        playButton = Button(this).apply {
            text = "Play"
            isEnabled = false
            setOnClickListener { launchSelected() }
        }

        root.addView(titleLabel)
        root.addView(subtitleLabel)
        root.addView(readinessLabel)
        root.addView(playButton, LinearLayout.LayoutParams(320, ViewGroup.LayoutParams.WRAP_CONTENT))

        val backdropView = ImageView(this)
        val hostFrame = FrameLayout(this).apply {
            addView(
                backdropView,
                FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
                )
            )
            addView(
                root,
                FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT
                )
            )
        }
        backdropController = ParallaxBackdropController(this, backdropView)
        setContentView(hostFrame)

        uiScope.launch {
            seedDefaultCatalog()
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
        } else {
            requestStorageIfNeeded()
        }
    }

    private suspend fun seedDefaultCatalog() = withContext(Dispatchers.IO) {
        val now = System.currentTimeMillis()
        val defaults = listOf(
            GameTitleEntity(
                id = ID_FF1,
                title = "Fatal Frame",
                subtitle = "NTSC-U • XDK 4721",
                folderName = FOLDER_FF1,
                coverAssetKey = "cover_ff1",
                sortOrder = 0,
                createdAt = now,
                updatedAt = now
            ),
            GameTitleEntity(
                id = ID_FF2,
                title = "Fatal Frame II: Crimson Butterfly",
                subtitle = "Director's Cut • XDK 5849",
                folderName = FOLDER_FF2,
                coverAssetKey = "cover_ff2",
                sortOrder = 1,
                createdAt = now,
                updatedAt = now
            )
        )
        for (entry in defaults) {
            if (db.gameTitleDao().getById(entry.id) == null) {
                db.gameTitleDao().upsert(entry)
            }
        }
    }

    override fun onResume() {
        super.onResume()
        if (::backdropController.isInitialized) backdropController.start()
        uiScope.launch {
            withContext(Dispatchers.IO) { ensureStandardFolders() }
            renderCarousel()
            crashLogger.recordRecentGameExits(gameProcessSuffix = ":game")
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == REQ_STORAGE) {
            uiScope.launch {
                withContext(Dispatchers.IO) { ensureStandardFolders() }
                renderCarousel()
            }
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
                    if (playButton.isEnabled) launchSelected()
                    return true
                }
            }
        }
        return super.onKeyDown(keyCode, event)
    }

    private fun requestStorageIfNeeded(force: Boolean = false) {
        if (storageRequested && !force) return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            if (Environment.isExternalStorageManager()) {
                if (force) {
                    Toast.makeText(this, "All-files access already granted", Toast.LENGTH_SHORT).show()
                }
                return
            }
            storageRequested = true
            try {
                startActivity(
                    Intent(
                        Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                        Uri.parse("package:$packageName")
                    )
                )
            } catch (_: Exception) {
                startActivity(Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION))
            }
        } else {
            val readOk = checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED
            val writeOk = checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED
            if (readOk && writeOk) return
            storageRequested = true
            requestPermissions(
                arrayOf(Manifest.permission.READ_EXTERNAL_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE),
                REQ_STORAGE
            )
        }
    }

    private fun launchFolderPicker() {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
            addFlags(
                Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
            )
        }
        try {
            startActivityForResult(intent, REQ_PICK_MEDIA_TREE)
        } catch (_: Exception) {
            Toast.makeText(this, "No folder picker available", Toast.LENGTH_SHORT).show()
        }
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
            val resolvedPath = resolveTreeUriToPath(treeUri)
            val targetDir = resolvedPath?.let { File(it) }
            val dirStatus = targetDir?.let { withContext(Dispatchers.IO) { inspectDir(it) } }
            val found = dirStatus?.foundFile ?: withContext(Dispatchers.IO) { probeMediaInTree(treeUri) }

            val current = titles.getOrNull(selectedIndex)
            val now = System.currentTimeMillis()
            if (current != null && (current.id == ID_FF1 || current.id == ID_FF2) && resolvedPath != null && dirStatus?.ready == true) {
                db.gameTitleDao().upsert(
                    current.copy(
                        mediaTreeUri = resolvedPath,
                        updatedAt = now
                    )
                )
                Toast.makeText(this@LauncherActivity, "Linked ${current.title}: $found", Toast.LENGTH_SHORT).show()
                return@launch
            }

            val folderName = targetDir?.name ?: treeUri.lastPathSegment?.substringAfterLast(':') ?: "media_folder"
            val id = when {
                folderName.equals(FOLDER_FF2, ignoreCase = true) -> ID_FF2
                folderName.equals(FOLDER_FF1, ignoreCase = true) -> ID_FF1
                else -> "dir_${folderName.hashCode()}"
            }
            val existing = db.gameTitleDao().getById(id)
            db.gameTitleDao().upsert(
                (existing ?: GameTitleEntity(
                    id = id,
                    title = folderName,
                    subtitle = if (found != null) "Detected: $found" else "No default.xbe or .iso found",
                    folderName = folderName,
                    sortOrder = titles.size,
                    createdAt = now,
                    updatedAt = now
                )).copy(
                    mediaTreeUri = resolvedPath ?: treeUri.toString(),
                    updatedAt = now
                )
            )

            val msg = when {
                resolvedPath != null && found != null -> "Ready: $found"
                resolvedPath == null && found != null -> "Found $found, but folder path isn't directly accessible. Place media in FF-Collection/FatalFrame or grant All-Files Access."
                else -> "Folder added (missing default.xbe / .iso)"
            }
            Toast.makeText(this@LauncherActivity, msg, Toast.LENGTH_LONG).show()
        }
    }

    private fun resolveTreeUriToPath(treeUri: Uri): String? {
        return try {
            val docId = DocumentsContract.getTreeDocumentId(treeUri)
            val split = docId.split(":", limit = 2)
            val volume = split[0]
            val rel = split.getOrNull(1).orEmpty().trimStart('/')
            val root = if (volume.equals("primary", ignoreCase = true)) {
                Environment.getExternalStorageDirectory()
            } else {
                File("/storage/$volume")
            }
            val candidate = if (rel.isEmpty()) root else File(root, rel)
            if (candidate.isDirectory) candidate.absolutePath else null
        } catch (_: Exception) {
            null
        }
    }

    private fun ensureStandardFolders() {
        for (folder in listOf(FOLDER_FF1, FOLDER_FF2)) {
            try {
                File(File(Environment.getExternalStorageDirectory(), ROOT_FOLDER), folder).mkdirs()
                val appBase = getExternalFilesDir(null) ?: filesDir
                File(appBase, folder).mkdirs()
            } catch (_: Exception) {
            }
        }
    }

    private fun inspectTitle(item: GameTitleEntity): MediaStatus {
        val candidates = mutableListOf<File>()
        val linked = item.mediaTreeUri
        if (!linked.isNullOrBlank() && linked.startsWith("/")) {
            candidates.add(File(linked))
        }
        val folder = item.folderName.ifBlank {
            if (item.id == ID_FF2) FOLDER_FF2 else FOLDER_FF1
        }
        val shared = File(File(Environment.getExternalStorageDirectory(), ROOT_FOLDER), folder)
        val appDir = File(getExternalFilesDir(null) ?: filesDir, folder)
        candidates.add(shared)
        candidates.add(appDir)

        for (dir in candidates) {
            val status = inspectDir(dir)
            if (status.ready) return status
        }
        return MediaStatus(ready = false, directory = shared, foundFile = null)
    }

    private fun inspectDir(dir: File): MediaStatus {
        if (!dir.isDirectory) return MediaStatus(false, dir, null)
        val xbe = File(dir, "default.xbe")
        if (xbe.isFile && xbe.length() > 0L) {
            return MediaStatus(true, dir, xbe.name)
        }
        val files = dir.listFiles()
        if (files != null) {
            for (f in files) {
                if (f.isFile && f.name.lowercase().endsWith(".iso") && f.length() > 0L) {
                    return MediaStatus(true, dir, f.name)
                }
            }
        }
        return MediaStatus(false, dir, null)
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
            titleLabel.text = "Loading library..."
            subtitleLabel.text = ""
            readinessLabel.text = ""
            playButton.isEnabled = false
            return
        }

        titles.forEachIndexed { index, item ->
            val selected = index == selectedIndex
            val cardFrame = FrameLayout(this).apply {
                alpha = if (selected) 1.0f else 0.55f
                scaleX = if (selected) 1.04f else 0.92f
                scaleY = if (selected) 1.04f else 0.92f
                background = GradientDrawable().apply {
                    setColor(Color.parseColor("#181B22"))
                    setStroke(if (selected) 4 else 2, Color.parseColor(if (selected) "#D64B55" else "#3E3C47"))
                }
                setOnClickListener {
                    selectedIndex = index
                    renderCarousel()
                }
            }

            val coverRes = when (item.coverAssetKey) {
                "cover_ff1" -> R.drawable.cover_ff1
                "cover_ff2" -> R.drawable.cover_ff2
                else -> 0
            }
            if (coverRes != 0) {
                cardFrame.addView(
                    ImageView(this).apply {
                        setImageResource(coverRes)
                        scaleType = ImageView.ScaleType.CENTER_CROP
                    },
                    FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT
                    )
                )
            } else {
                cardFrame.addView(
                    TextView(this).apply {
                        text = item.title
                        gravity = Gravity.CENTER
                        setTextColor(Color.WHITE)
                        setPadding(16, 16, 16, 16)
                    },
                    FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT
                    )
                )
            }

            val params = LinearLayout.LayoutParams(320, 420).apply {
                setMargins(12, 0, 24, 0)
            }
            carouselRow.addView(cardFrame, params)
        }

        val current = titles[selectedIndex]
        if (::backdropController.isInitialized) {
            backdropController.updateAccent(selectedIndex)
        }
        val status = inspectTitle(current)
        titleLabel.text = current.title
        subtitleLabel.text = current.subtitle.ifBlank { "Folder: ${current.folderName}" }
        readinessLabel.text = if (status.ready) {
            "Ready (${status.foundFile}) • ${status.directory.absolutePath}"
        } else {
            "Missing default.xbe or .iso in ${status.directory.absolutePath}"
        }
        readinessLabel.setTextColor(Color.parseColor(if (status.ready) "#7FD68A" else "#E07A7A"))
        playButton.isEnabled = status.ready
        playButton.setBackgroundColor(Color.parseColor(if (status.ready) "#9E1B24" else "#2A2830"))
        playButton.setTextColor(Color.parseColor(if (status.ready) "#FFFFFF" else "#7E7C88"))
    }

    private fun launchSelected() {
        val current = titles.getOrNull(selectedIndex) ?: return
        val status = inspectTitle(current)
        if (!status.ready) {
            Toast.makeText(
                this,
                "Place default.xbe or .iso in ${status.directory.absolutePath}",
                Toast.LENGTH_LONG
            ).show()
            return
        }
        val engineGameId = if (current.id == ID_FF2 || current.folderName.equals(FOLDER_FF2, ignoreCase = true)) {
            ID_FF2
        } else {
            ID_FF1
        }
        launchTitle(current.id, engineGameId, status.directory.absolutePath, current.mediaTreeUri)
    }

    fun launchTitle(dbGameId: String, engineGameId: String, gameDir: String, mediaTreeUri: String?) {
        val now = System.currentTimeMillis()
        uiScope.launch { db.gameTitleDao().markPlayed(dbGameId, now) }
        val intent = Intent(this, GameActivity::class.java).apply {
            putExtra(EXTRA_GAME_ID, engineGameId)
            putExtra(EXTRA_GAME_DIR, gameDir)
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
        const val ID_FF1 = "ff1"
        const val ID_FF2 = "ff2"
        const val FOLDER_FF1 = "FatalFrame"
        const val FOLDER_FF2 = "FatalFrame2"
        const val ROOT_FOLDER = "FF-Collection"

        const val EXTRA_GAME_ID = "extra_game_id"
        const val EXTRA_GAME_DIR = "extra_game_dir"
        const val EXTRA_MEDIA_TREE_URI = "extra_media_tree_uri"
        private const val REQ_PICK_MEDIA_TREE = 2001
        private const val REQ_STORAGE = 2002
        private const val PREFS_NAME = "consoledeck_launcher_prefs"
        private const val KEY_SEEN_GUIDE = "seen_install_guide"
    }
}
