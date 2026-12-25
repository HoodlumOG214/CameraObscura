package dev.consoledeck.ui

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.graphics.Outline
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.Settings
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.view.ViewOutlineProvider
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.view.WindowManager
import android.view.animation.DecelerateInterpolator
import android.widget.FrameLayout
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

    private val cardFrames = arrayOfNulls<FrameLayout>(2)
    private val cardBorders = arrayOfNulls<View>(2)
    private val cardBadges = arrayOfNulls<View>(2)
    private lateinit var titleLabel: TextView
    private lateinit var metaPill: TextView
    private lateinit var statusDot: View
    private lateinit var readinessLabel: TextView
    private lateinit var playButton: TextView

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

        window.addFlags(WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            window.attributes = window.attributes.apply {
                layoutInDisplayCutoutMode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
                } else {
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
                }
            }
        }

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

        setContentView(buildUi())
        hideSystemBars()

        uiScope.launch {
            seedAndPruneCatalog()
            db.gameTitleDao().observeAll().collectLatest { list ->
                // Strictly keep only the two Fatal Frame slots
                titles = list
                    .filter { it.id == ID_FF1 || it.id == ID_FF2 }
                    .sortedBy { if (it.id == ID_FF1) 0 else 1 }
                if (selectedIndex >= titles.size) selectedIndex = 0
                refreshSelection(animate = false)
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

    private fun buildUi(): View {
        val dm = resources.displayMetrics
        val host = FrameLayout(this).apply {
            setBackgroundColor(Color.parseColor("#0A060E"))
        }

        // Layer 1: Full-bleed blurred parallax cover backdrop
        val backdropView = ImageView(this)
        backdropController = ParallaxBackdropController(this, backdropView)
        host.addView(backdropView, matchParent())

        // Layer 2: Cinematic vignette scrim
        val scrim = View(this).apply {
            background = GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                intArrayOf(
                    Color.parseColor("#B80A060F"),
                    Color.parseColor("#720B0712"),
                    Color.parseColor("#990B0712"),
                    Color.parseColor("#F008050C")
                )
            )
        }
        host.addView(scrim, matchParent())

        // Layer 3: Foreground content
        val content = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(36), dp(22), dp(36), dp(24))
            clipChildren = false
            clipToPadding = false
        }

        // Top bar: Wordmark + subtle pill actions
        val topBar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }

        val brandRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        val lensDot = View(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(COLOR_ACCENT)
                setStroke(dp(2), COLOR_ACCENT_GLOW)
            }
        }
        brandRow.addView(lensDot, LinearLayout.LayoutParams(dp(12), dp(12)).apply {
            rightMargin = dp(10)
        })
        brandRow.addView(TextView(this).apply {
            text = "CameraObscura"
            textSize = 20f
            typeface = Typeface.DEFAULT_BOLD
            letterSpacing = 0.04f
            setTextColor(COLOR_TEXT)
        })
        topBar.addView(brandRow, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))

        topBar.addView(makeTopPill("Storage") { requestStorageIfNeeded(force = true) }, pillParams(rightMarginDp = 8))
        topBar.addView(makeTopPill("Folder") { launchFolderPicker() }, pillParams(rightMarginDp = 8))
        topBar.addView(makeTopCircleButton("?") { modals.show(LauncherModals.Mode.GUIDE) }, circleParams(rightMarginDp = 8))
        topBar.addView(makeTopCircleButton("i") { modals.show(LauncherModals.Mode.INFO) }, circleParams(rightMarginDp = 0))
        content.addView(topBar)

        // Center: Two-slot hero card showcase
        val showcase = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            clipChildren = false
            clipToPadding = false
        }

        val maxCardH = (minOf(dm.widthPixels, dm.heightPixels) * 0.56f).toInt().coerceIn(dp(170), dp(310))
        val cardW = (maxCardH * 0.72f).toInt()
        val radius = dp(12).toFloat()

        val coverResList = listOf(R.drawable.cover_ff1, R.drawable.cover_ff2)
        for (i in 0 until 2) {
            val frame = FrameLayout(this).apply {
                clipToOutline = true
                outlineProvider = object : ViewOutlineProvider() {
                    override fun getOutline(view: View, outline: Outline) {
                        outline.setRoundRect(0, 0, view.width, view.height, radius)
                    }
                }
                background = roundedBox(Color.parseColor("#130E18"), Color.TRANSPARENT, 0, 12)
                isClickable = true
                isFocusable = true
                setOnClickListener {
                    if (selectedIndex == i) {
                        launchSelected()
                    } else {
                        selectedIndex = i
                        refreshSelection(animate = true)
                    }
                }
            }

            frame.addView(
                ImageView(this).apply {
                    setImageResource(coverResList[i])
                    scaleType = ImageView.ScaleType.CENTER_CROP
                },
                matchParent()
            )

            // Crisp bottom inner shadow for depth
            frame.addView(
                View(this).apply {
                    background = GradientDrawable(
                        GradientDrawable.Orientation.TOP_BOTTOM,
                        intArrayOf(Color.TRANSPARENT, Color.TRANSPARENT, Color.parseColor("#7008050C"))
                    )
                },
                matchParent()
            )

            // Media-ready status dot in top-right corner of each cover
            val badge = View(this).apply {
                background = GradientDrawable().apply {
                    shape = GradientDrawable.OVAL
                    setColor(COLOR_READY)
                    setStroke(dp(2), Color.parseColor("#CC0A060E"))
                }
            }
            frame.addView(
                badge,
                FrameLayout.LayoutParams(dp(12), dp(12), Gravity.TOP or Gravity.END).apply {
                    topMargin = dp(10)
                    rightMargin = dp(10)
                }
            )
            cardBadges[i] = badge

            // Selection rim glow border
            val border = View(this).apply {
                background = roundedBox(Color.TRANSPARENT, COLOR_ACCENT_GLOW, 2, 12)
                alpha = 0f
            }
            frame.addView(border, matchParent())

            cardFrames[i] = frame
            cardBorders[i] = border

            val lp = LinearLayout.LayoutParams(cardW, maxCardH).apply {
                leftMargin = dp(20)
                rightMargin = dp(20)
            }
            showcase.addView(frame, lp)
        }
        content.addView(
            showcase,
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f)
        )

        // Bottom hero footer: Title / metadata / status on left, Play pill on right
        val footer = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            background = roundedBox(Color.parseColor("#99120D1A"), Color.parseColor("#33FFFFFF"), 1, 14)
            setPadding(dp(22), dp(14), dp(18), dp(14))
        }

        val infoCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
        }

        val titleRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        titleLabel = TextView(this).apply {
            textSize = 20f
            typeface = Typeface.DEFAULT_BOLD
            setTextColor(COLOR_TEXT)
        }
        metaPill = TextView(this).apply {
            textSize = 11f
            typeface = Typeface.DEFAULT_BOLD
            setTextColor(Color.parseColor("#D8C8E0"))
            background = roundedBox(Color.parseColor("#339E1B24"), Color.parseColor("#66D64B55"), 1, 6)
            setPadding(dp(8), dp(3), dp(8), dp(3))
        }
        titleRow.addView(titleLabel)
        titleRow.addView(metaPill, LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT,
            ViewGroup.LayoutParams.WRAP_CONTENT
        ).apply { leftMargin = dp(12) })
        infoCol.addView(titleRow)

        val statusRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(5), 0, 0)
        }
        statusDot = View(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(COLOR_READY)
            }
        }
        readinessLabel = TextView(this).apply {
            textSize = 12f
            setTextColor(COLOR_MUTED)
            maxLines = 1
        }
        statusRow.addView(statusDot, LinearLayout.LayoutParams(dp(8), dp(8)).apply { rightMargin = dp(8) })
        statusRow.addView(readinessLabel, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        infoCol.addView(statusRow)

        footer.addView(infoCol, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
            rightMargin = dp(16)
        })

        playButton = TextView(this).apply {
            text = "PLAY"
            textSize = 15f
            typeface = Typeface.DEFAULT_BOLD
            letterSpacing = 0.08f
            gravity = Gravity.CENTER
            isClickable = true
            isFocusable = true
            setOnClickListener { launchSelected() }
        }
        footer.addView(playButton, LinearLayout.LayoutParams(dp(148), dp(46)))

        content.addView(footer, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT))
        host.addView(content, matchParent())
        return host
    }

    private suspend fun seedAndPruneCatalog() = withContext(Dispatchers.IO) {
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
        hideSystemBars()
        if (::backdropController.isInitialized) backdropController.start()
        uiScope.launch {
            withContext(Dispatchers.IO) { ensureStandardFolders() }
            refreshSelection(animate = false)
            crashLogger.recordRecentGameExits(gameProcessSuffix = ":game")
        }
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) hideSystemBars()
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
                refreshSelection(animate = false)
            }
        }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        if (titles.size >= 2) {
            when (keyCode) {
                KeyEvent.KEYCODE_DPAD_RIGHT -> {
                    if (selectedIndex != 1) {
                        selectedIndex = 1
                        refreshSelection(animate = true)
                    }
                    return true
                }
                KeyEvent.KEYCODE_DPAD_LEFT -> {
                    if (selectedIndex != 0) {
                        selectedIndex = 0
                        refreshSelection(animate = true)
                    }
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

    private fun refreshSelection(animate: Boolean) {
        if (titles.isEmpty()) return
        val clamped = selectedIndex.coerceIn(0, titles.lastIndex)
        selectedIndex = clamped

        val interp = DecelerateInterpolator(2f)
        for (i in 0 until 2) {
            val frame = cardFrames[i] ?: continue
            val border = cardBorders[i]
            val badge = cardBadges[i]
            val item = titles.getOrNull(i)
            val status = item?.let { inspectTitle(it) }
            val ready = status?.ready == true
            badge?.background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(if (ready) COLOR_READY else COLOR_MISSING)
                setStroke(dp(2), Color.parseColor("#CC0A060E"))
            }

            val selected = i == selectedIndex
            val targetScale = if (selected) 1.05f else 0.88f
            val targetAlpha = if (selected) 1.0f else 0.56f
            val targetElev = dp(if (selected) 16 else 4).toFloat()
            val targetBorder = if (selected) 1f else 0f

            if (animate) {
                frame.animate().scaleX(targetScale).scaleY(targetScale).alpha(targetAlpha)
                    .setDuration(220).setInterpolator(interp).start()
                border?.animate()?.alpha(targetBorder)?.setDuration(220)?.start()
            } else {
                frame.scaleX = targetScale
                frame.scaleY = targetScale
                frame.alpha = targetAlpha
                border?.alpha = targetBorder
            }
            frame.elevation = targetElev
        }

        val current = titles[selectedIndex]
        val status = inspectTitle(current)
        if (::backdropController.isInitialized) {
            val resId = if (current.id == ID_FF2) R.drawable.cover_ff2 else R.drawable.cover_ff1
            backdropController.setCoverRes(resId)
        }

        titleLabel.text = current.title
        metaPill.text = current.subtitle.ifBlank { current.folderName }
        statusDot.background = GradientDrawable().apply {
            shape = GradientDrawable.OVAL
            setColor(if (status.ready) COLOR_READY else COLOR_MISSING)
        }
        readinessLabel.text = if (status.ready) {
            "Ready (${status.foundFile}) • ${status.directory.absolutePath}"
        } else {
            "Missing default.xbe or .iso • ${status.directory.absolutePath}"
        }
        readinessLabel.setTextColor(if (status.ready) Color.parseColor("#B5E8C7") else Color.parseColor("#F0A5A5"))

        playButton.isEnabled = status.ready
        playButton.alpha = if (status.ready) 1.0f else 0.55f
        playButton.background = if (status.ready) {
            pillButtonBg(COLOR_ACCENT, COLOR_ACCENT_GLOW, 10)
        } else {
            roundedBox(Color.parseColor("#2A2433"), Color.parseColor("#443C50"), 1, 10)
        }
        playButton.setTextColor(if (status.ready) Color.WHITE else Color.parseColor("#9A92A6"))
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
            if (resolvedPath == null) {
                Toast.makeText(
                    this@LauncherActivity,
                    "Folder path isn't directly accessible. Place media in FF-Collection/FatalFrame or FatalFrame2.",
                    Toast.LENGTH_LONG
                ).show()
                return@launch
            }

            val pickedDir = File(resolvedPath)
            val now = System.currentTimeMillis()
            val directStatus = withContext(Dispatchers.IO) { inspectDir(pickedDir) }

            if (directStatus.ready) {
                // Link directly to the matching slot (by folder name or currently selected card)
                val targetId = when {
                    pickedDir.name.equals(FOLDER_FF2, ignoreCase = true) -> ID_FF2
                    pickedDir.name.equals(FOLDER_FF1, ignoreCase = true) -> ID_FF1
                    else -> titles.getOrNull(selectedIndex)?.id ?: ID_FF1
                }
                val target = db.gameTitleDao().getById(targetId) ?: return@launch
                db.gameTitleDao().upsert(target.copy(mediaTreeUri = resolvedPath, updatedAt = now))
                Toast.makeText(this@LauncherActivity, "Linked ${target.title}: ${directStatus.foundFile}", Toast.LENGTH_SHORT).show()
                return@launch
            }

            // Otherwise check if the user selected a parent folder (e.g. FF-Collection) containing FatalFrame / FatalFrame2
            var linked = 0
            val mapping = listOf(ID_FF1 to FOLDER_FF1, ID_FF2 to FOLDER_FF2)
            for ((id, sub) in mapping) {
                val subDir = File(pickedDir, sub)
                val subStatus = withContext(Dispatchers.IO) { inspectDir(subDir) }
                if (subStatus.ready) {
                    val existing = db.gameTitleDao().getById(id) ?: continue
                    db.gameTitleDao().upsert(existing.copy(mediaTreeUri = subDir.absolutePath, updatedAt = now))
                    linked++
                }
            }
            if (linked > 0) {
                Toast.makeText(this@LauncherActivity, "Linked $linked Fatal Frame folder(s)", Toast.LENGTH_SHORT).show()
            } else {
                Toast.makeText(this@LauncherActivity, "No default.xbe or .iso found in ${pickedDir.name}", Toast.LENGTH_LONG).show()
            }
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
        val folder = if (item.id == ID_FF2) FOLDER_FF2 else FOLDER_FF1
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
        val engineGameId = if (current.id == ID_FF2) ID_FF2 else ID_FF1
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

    private fun makeTopPill(label: String, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 12f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setTextColor(COLOR_TEXT)
            setPadding(dp(14), 0, dp(14), 0)
            background = pillButtonBg(Color.parseColor("#881B1526"), Color.parseColor("#44FFFFFF"), 18)
            isClickable = true
            isFocusable = true
            setOnClickListener { onClick() }
        }

    private fun makeTopCircleButton(label: String, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 14f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setTextColor(COLOR_TEXT)
            background = pillButtonBg(Color.parseColor("#881B1526"), Color.parseColor("#44FFFFFF"), 18)
            isClickable = true
            isFocusable = true
            setOnClickListener { onClick() }
        }

    private fun pillParams(rightMarginDp: Int): LinearLayout.LayoutParams =
        LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(34)).apply {
            rightMargin = dp(rightMarginDp)
        }

    private fun circleParams(rightMarginDp: Int): LinearLayout.LayoutParams =
        LinearLayout.LayoutParams(dp(34), dp(34)).apply {
            rightMargin = dp(rightMarginDp)
        }

    private fun pillButtonBg(fill: Int, stroke: Int, radiusDp: Int): StateListDrawable =
        StateListDrawable().apply {
            addState(
                intArrayOf(android.R.attr.state_pressed),
                roundedBox(Color.parseColor("#CC9E1B24"), COLOR_ACCENT_GLOW, 2, radiusDp)
            )
            addState(
                intArrayOf(android.R.attr.state_focused),
                roundedBox(fill, COLOR_ACCENT_GLOW, 2, radiusDp)
            )
            addState(
                intArrayOf(),
                roundedBox(fill, stroke, 1, radiusDp)
            )
        }

    private fun roundedBox(fill: Int, stroke: Int, strokeDp: Int, radiusDp: Int): GradientDrawable =
        GradientDrawable().apply {
            setColor(fill)
            cornerRadius = dp(radiusDp).toFloat()
            if (strokeDp > 0) setStroke(dp(strokeDp), stroke)
        }

    private fun matchParent(): FrameLayout.LayoutParams =
        FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.MATCH_PARENT
        )

    @Suppress("DEPRECATION")
    private fun hideSystemBars() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            window.setDecorFitsSystemWindows(false)
            window.insetsController?.let { controller ->
                controller.hide(WindowInsets.Type.statusBars() or WindowInsets.Type.navigationBars())
                controller.systemBarsBehavior = WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            }
        } else {
            window.decorView.systemUiVisibility = (
                View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY or
                    View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or
                    View.SYSTEM_UI_FLAG_FULLSCREEN or
                    View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
                    View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION or
                    View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                )
        }
    }

    private fun dp(value: Int): Int =
        (value * resources.displayMetrics.density + 0.5f).toInt()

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

        private val COLOR_ACCENT = Color.parseColor("#FF9E1B24")
        private val COLOR_ACCENT_GLOW = Color.parseColor("#FFE05A66")
        private val COLOR_READY = Color.parseColor("#FF4ADE80")
        private val COLOR_MISSING = Color.parseColor("#FFE07A7A")
        private val COLOR_TEXT = Color.parseColor("#FFF5F3F8")
        private val COLOR_MUTED = Color.parseColor("#FFB8B0C4")
    }
}
