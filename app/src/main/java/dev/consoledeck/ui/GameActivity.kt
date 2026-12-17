package dev.consoledeck.ui

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.widget.FrameLayout
import android.widget.Toast
import dev.consoledeck.bridge.EngineSettingsSnapshot
import dev.consoledeck.bridge.JniRuntimeEngineBridge
import dev.consoledeck.bridge.RuntimeEngineBridge
import dev.consoledeck.data.AudioProfileEntity
import dev.consoledeck.data.ConsoleDeckDatabase
import dev.consoledeck.data.ControlsProfileEntity
import dev.consoledeck.data.GraphicsProfileEntity
import dev.consoledeck.diagnostics.CrashLogger
import dev.consoledeck.saves.ExportResult
import dev.consoledeck.saves.ImportResult
import dev.consoledeck.saves.SaveArchiveManager
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

class GameActivity : Activity() {
    private val gameScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private lateinit var db: ConsoleDeckDatabase
    private lateinit var crashLogger: CrashLogger
    private lateinit var engineBridge: RuntimeEngineBridge
    private lateinit var saveManager: SaveArchiveManager
    private lateinit var rootFrame: FrameLayout
    private var layoutEditorBar: LayoutEditorBar? = null

    private var gameId: String = ""
    private var mediaTreeUri: String? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        gameId = intent.getStringExtra(LauncherActivity.EXTRA_GAME_ID).orEmpty()
        mediaTreeUri = intent.getStringExtra(LauncherActivity.EXTRA_MEDIA_TREE_URI)

        db = ConsoleDeckDatabase.get(this)
        crashLogger = CrashLogger(this, db.exitLogDao())
        engineBridge = JniRuntimeEngineBridge()
        saveManager = SaveArchiveManager(
            stagingRootDir = File(cacheDir, "save_staging"),
            backupDir = File(filesDir, "save_backups")
        )

        rootFrame = FrameLayout(this)
        setContentView(rootFrame)

        if (gameId.isNotBlank()) {
            gameScope.launch {
                val gfx = db.profileDao().getGraphics(gameId)
                val ctrl = db.profileDao().getControls(gameId)
                val audio = db.profileDao().getAudio(gameId)

                val snapshot = EngineSettingsSnapshot(
                    renderPercent = gfx?.renderPercent ?: 70,
                    aaMode = gfx?.aaMode ?: 0,
                    anisoLevel = gfx?.anisoLevel ?: 0,
                    upscalerEnabled = gfx?.upscalerEnabled ?: false,
                    sharpness = gfx?.sharpness ?: 0.5f,
                    fpsCap60 = gfx?.fpsCap60 ?: false,
                    frameskipMode = gfx?.frameskipMode ?: 0,
                    cameraMode = gfx?.cameraMode ?: 0,
                    aspectMode = gfx?.aspectMode ?: 2,
                    vsyncEnabled = gfx?.vsyncEnabled ?: false,
                    fpsCounterEnabled = gfx?.fpsCounterEnabled ?: false,
                    gamma = gfx?.gamma ?: 1.0f,
                    touchMode = ctrl?.touchMode ?: 0,
                    touchOpacity = ctrl?.touchOpacity ?: 0.65f,
                    touchStyle = ctrl?.touchStyle ?: 0,
                    stickFloating = ctrl?.stickFloating ?: false,
                    toggleRun = ctrl?.toggleRun ?: false,
                    lookSensitivity = ctrl?.lookSensitivity ?: 1.3f,
                    gyroEnabled = ctrl?.gyroEnabled ?: false,
                    gyroSensitivity = ctrl?.gyroSensitivity ?: 1.2f,
                    rumbleEnabled = ctrl?.rumbleEnabled ?: true,
                    volume = audio?.volume ?: 1.0f,
                    outputMode = audio?.outputMode ?: 0,
                    muted = audio?.muted ?: false
                )
                engineBridge.applySettings(snapshot)
            }
        }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        if (keyCode == KeyEvent.KEYCODE_BACK || keyCode == KeyEvent.KEYCODE_MENU) {
            if (layoutEditorBar != null) {
                hideLayoutEditor()
            } else {
                showSettingsOverlay()
            }
            return true
        }
        return super.onKeyDown(keyCode, event)
    }

    private fun showSettingsOverlay() {
        SettingsOverlayDialog(
            context = this,
            gameId = gameId,
            bridge = engineBridge,
            onPersist = { persistSnapshot(it) },
            onStartLayoutEdit = { showLayoutEditor() },
            onExportSaves = { launchExportPicker() },
            onImportSaves = { launchImportPicker() },
            onExitGame = { finish() }
        ).show()
    }

    private fun launchExportPicker() {
        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/zip"
            putExtra(Intent.EXTRA_TITLE, "${gameId.ifBlank { "consoledeck" }}_saves.zip")
        }
        startActivityForResult(intent, REQ_EXPORT_SAVES)
    }

    private fun launchImportPicker() {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/zip"
        }
        startActivityForResult(intent, REQ_IMPORT_SAVES)
    }

    @Deprecated("Using standard Activity result API for minimal dependencies")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (resultCode != RESULT_OK) return
        val uri: Uri = data?.data ?: return
        val saveDir = File(filesDir, "saves/${gameId.ifBlank { "default" }}")

        gameScope.launch {
            when (requestCode) {
                REQ_EXPORT_SAVES -> {
                    val result = contentResolver.openOutputStream(uri)?.use { out ->
                        saveManager.exportToZip(gameId.ifBlank { "default" }, saveDir, out)
                    } ?: ExportResult.Error("Could not open destination stream")
                    withContext(Dispatchers.Main) {
                        val msg = when (result) {
                            is ExportResult.Success -> "Exported ${result.fileCount} save file(s)"
                            ExportResult.Empty -> "No save files found to export"
                            is ExportResult.Error -> "Export failed: ${result.message}"
                        }
                        Toast.makeText(this@GameActivity, msg, Toast.LENGTH_SHORT).show()
                    }
                }
                REQ_IMPORT_SAVES -> {
                    val result = contentResolver.openInputStream(uri)?.use { input ->
                        saveManager.importFromZip(gameId.ifBlank { "default" }, saveDir, input)
                    } ?: ImportResult.Error("Could not open archive stream")
                    withContext(Dispatchers.Main) {
                        val msg = when (result) {
                            is ImportResult.Success -> "Imported ${result.fileCount} save file(s)"
                            is ImportResult.Error -> "Import failed: ${result.message}"
                        }
                        Toast.makeText(this@GameActivity, msg, Toast.LENGTH_SHORT).show()
                    }
                }
            }
        }
    }

    private fun showLayoutEditor() {
        engineBridge.beginLayoutEdit()
        if (layoutEditorBar != null) return
        val bar = LayoutEditorBar(this, engineBridge) { hideLayoutEditor() }
        val params = FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT,
            FrameLayout.LayoutParams.WRAP_CONTENT,
            Gravity.TOP
        )
        layoutEditorBar = bar
        rootFrame.addView(bar, params)
    }

    private fun hideLayoutEditor() {
        layoutEditorBar?.let {
            it.visibility = View.GONE
            rootFrame.removeView(it)
        }
        layoutEditorBar = null
    }

    private fun persistSnapshot(s: EngineSettingsSnapshot) {
        if (gameId.isBlank()) return
        val now = System.currentTimeMillis()
        gameScope.launch {
            db.profileDao().upsertGraphics(
                GraphicsProfileEntity(
                    gameId = gameId,
                    renderPercent = s.renderPercent,
                    aaMode = s.aaMode,
                    anisoLevel = s.anisoLevel,
                    upscalerEnabled = s.upscalerEnabled,
                    sharpness = s.sharpness,
                    fpsCap60 = s.fpsCap60,
                    frameskipMode = s.frameskipMode,
                    cameraMode = s.cameraMode,
                    aspectMode = s.aspectMode,
                    vsyncEnabled = s.vsyncEnabled,
                    fpsCounterEnabled = s.fpsCounterEnabled,
                    gamma = s.gamma,
                    updatedAt = now
                )
            )
            db.profileDao().upsertControls(
                ControlsProfileEntity(
                    gameId = gameId,
                    touchMode = s.touchMode,
                    touchOpacity = s.touchOpacity,
                    touchStyle = s.touchStyle,
                    stickFloating = s.stickFloating,
                    toggleRun = s.toggleRun,
                    lookSensitivity = s.lookSensitivity,
                    gyroEnabled = s.gyroEnabled,
                    gyroSensitivity = s.gyroSensitivity,
                    rumbleEnabled = s.rumbleEnabled,
                    updatedAt = now
                )
            )
            db.profileDao().upsertAudio(
                AudioProfileEntity(
                    gameId = gameId,
                    volume = s.volume,
                    outputMode = s.outputMode,
                    muted = s.muted,
                    updatedAt = now
                )
            )
        }
    }

    override fun onTrimMemory(level: Int) {
        super.onTrimMemory(level)
        crashLogger.logMemoryEvent(level = level, tag = "game_trim_memory")
    }

    override fun onDestroy() {
        engineBridge.flushRuntimeState()
        gameScope.cancel()
        super.onDestroy()
    }

    private companion object {
        const val REQ_EXPORT_SAVES = 1001
        const val REQ_IMPORT_SAVES = 1002
    }
}
