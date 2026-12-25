package dev.consoledeck.ui

import android.content.Intent
import android.content.pm.ActivityInfo
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Process
import android.view.InputDevice
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.widget.RelativeLayout
import android.widget.Toast
import dev.consoledeck.bridge.EngineSettingsSnapshot
import dev.consoledeck.bridge.GamepadState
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
import org.libsdl.app.SDLActivity
import java.io.File
import kotlin.math.abs

class GameActivity : SDLActivity() {
    private var padButtonsMask: Int = 0
    private val padAnalog = ByteArray(8)
    private var padLx: Int = 0
    private var padLy: Int = 0
    private var padRx: Int = 0
    private var padRy: Int = 0

    private val gameScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private lateinit var db: ConsoleDeckDatabase
    private lateinit var crashLogger: CrashLogger
    private lateinit var engineBridge: RuntimeEngineBridge
    private lateinit var saveManager: SaveArchiveManager

    private var layoutEditorBar: LayoutEditorBar? = null
    private var settingsDialog: SettingsOverlayDialog? = null

    private var gameId: String = LauncherActivity.ID_FF1
    private var gameDir: String = ""
    private var iconsUploaded: Boolean = false
    @Volatile private var sdlMainStarted: Boolean = false

    override fun getLibraries(): Array<String> = arrayOf("c++_shared", "SDL3", "main")

    override fun getArguments(): Array<String> = arrayOf("--game", gameId, "--dir", gameDir)

    override fun setOrientationBis(w: Int, h: Int, resizable: Boolean, hint: String?) {
        super.setOrientationBis(w, h, resizable, "LandscapeLeft LandscapeRight")
    }

    override fun main() {
        if (gameDir.isBlank() || !File(gameDir).isDirectory) {
            return
        }
        sdlMainStarted = true
        super.main()
    }

    override fun loadLibraries() {
        super.loadLibraries()
        if (!::engineBridge.isInitialized) {
            engineBridge = JniRuntimeEngineBridge()
        }
        if (!iconsUploaded) {
            engineBridge.uploadControlAtlas(ControlAtlasLoader.buildDefaultAtlas())
            iconsUploaded = true
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        // Read launch extras BEFORE super.onCreate(), which calls loadLibraries() and spawns SDL_main(getArguments())
        val extraGameId = intent?.getStringExtra(LauncherActivity.EXTRA_GAME_ID)
        val extraGameDir = intent?.getStringExtra(LauncherActivity.EXTRA_GAME_DIR)
        if (!extraGameId.isNullOrBlank()) {
            gameId = if (extraGameId == LauncherActivity.ID_FF2) LauncherActivity.ID_FF2 else LauncherActivity.ID_FF1
        }
        if (!extraGameDir.isNullOrBlank()) {
            gameDir = extraGameDir
        }

        requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
        db = ConsoleDeckDatabase.get(this)
        crashLogger = CrashLogger(this, db.exitLogDao())
        saveManager = SaveArchiveManager(
            stagingRootDir = File(cacheDir, "save_staging"),
            backupDir = File(filesDir, "save_backups")
        )

        super.onCreate(savedInstanceState)
        if (!::engineBridge.isInitialized) {
            engineBridge = JniRuntimeEngineBridge()
        }

        if (gameDir.isBlank() || !File(gameDir).isDirectory) {
            Toast.makeText(
                this,
                "Game directory missing: ${gameDir.ifBlank { "(unset)" }}",
                Toast.LENGTH_LONG
            ).show()
            finish()
            return
        }

        hideSystemBars()
        setupOverlays()
    }

    private fun setupOverlays() {
        val layout = mLayout ?: return
        val bar = LayoutEditorBar(this, engineBridge) { hideLayoutEditor() }.apply {
            visibility = View.GONE
        }
        val params = RelativeLayout.LayoutParams(
            RelativeLayout.LayoutParams.WRAP_CONTENT,
            RelativeLayout.LayoutParams.WRAP_CONTENT
        ).apply {
            addRule(RelativeLayout.ALIGN_PARENT_TOP)
            addRule(RelativeLayout.CENTER_HORIZONTAL)
            topMargin = dp(8)
        }
        layoutEditorBar = bar
        layout.addView(bar, params)
    }

    // Invoked via JNI from libmain.so on SDL_GetAndroidActivity()
    @Suppress("unused")
    fun openSettingsMenu() {
        runOnUiThread {
            if (settingsDialog?.isShowing == true) return@runOnUiThread
            showSettingsOverlay()
        }
    }

    // Invoked via JNI from libmain.so on SDL_GetAndroidActivity()
    @Suppress("unused")
    fun toggleSettingsMenu() {
        runOnUiThread {
            val current = settingsDialog
            if (current != null && current.isShowing) {
                current.dismiss()
                settingsDialog = null
            } else {
                showSettingsOverlay()
            }
        }
    }

    // Invoked via JNI from libmain.so on SDL_GetAndroidActivity()
    @Suppress("unused")
    fun setLayoutBarVisible(visible: Boolean) {
        runOnUiThread {
            if (visible) {
                showLayoutEditor()
            } else {
                hideLayoutEditor()
            }
        }
    }

    fun exitToLauncher() {
        runOnUiThread {
            if (sdlMainStarted && ::engineBridge.isInitialized) {
                engineBridge.flushRuntimeState()
            }
            finish()
            Process.killProcess(Process.myPid())
        }
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) hideSystemBars()
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (event.action == KeyEvent.ACTION_DOWN) {
            if (event.keyCode == KeyEvent.KEYCODE_MENU) {
                toggleSettingsMenu()
                return true
            }
            if (event.keyCode == KeyEvent.KEYCODE_BACK && layoutEditorBar?.visibility == View.VISIBLE) {
                hideLayoutEditor()
                return true
            }
        }
        if (iconsUploaded && isGamepadSource(event.source)) {
            if (updateLooseKey(event.keyCode, event.action == KeyEvent.ACTION_DOWN)) {
                dispatchGamepadState(active = true)
            }
        }
        return super.dispatchKeyEvent(event)
    }

    override fun dispatchGenericMotionEvent(event: MotionEvent): Boolean {
        if (iconsUploaded && isGamepadSource(event.source) && event.action == MotionEvent.ACTION_MOVE) {
            padLx = axisToShort(event.getAxisValue(MotionEvent.AXIS_X))
            padLy = axisToShort(-event.getAxisValue(MotionEvent.AXIS_Y))

            var rx = event.getAxisValue(MotionEvent.AXIS_Z)
            var ry = event.getAxisValue(MotionEvent.AXIS_RZ)
            if (abs(rx) < 0.01f && abs(ry) < 0.01f) {
                rx = event.getAxisValue(MotionEvent.AXIS_RX)
                ry = event.getAxisValue(MotionEvent.AXIS_RY)
            }
            padRx = axisToShort(rx)
            padRy = axisToShort(-ry)

            val lt = event.getAxisValue(MotionEvent.AXIS_LTRIGGER)
                .coerceAtLeast(event.getAxisValue(MotionEvent.AXIS_BRAKE))
            val rt = event.getAxisValue(MotionEvent.AXIS_RTRIGGER)
                .coerceAtLeast(event.getAxisValue(MotionEvent.AXIS_GAS))
            padAnalog[6] = toTriggerByte(lt)
            padAnalog[7] = toTriggerByte(rt)

            val hatX = event.getAxisValue(MotionEvent.AXIS_HAT_X)
            val hatY = event.getAxisValue(MotionEvent.AXIS_HAT_Y)
            padButtonsMask = (padButtonsMask and DPAD_MASK.inv()) or
                (if (hatY < -0.5f) BTN_DPAD_UP else 0) or
                (if (hatY > 0.5f) BTN_DPAD_DOWN else 0) or
                (if (hatX < -0.5f) BTN_DPAD_LEFT else 0) or
                (if (hatX > 0.5f) BTN_DPAD_RIGHT else 0)

            dispatchGamepadState(active = true)
        }
        return super.dispatchGenericMotionEvent(event)
    }

    private fun isGamepadSource(source: Int): Boolean =
        (source and InputDevice.SOURCE_GAMEPAD) == InputDevice.SOURCE_GAMEPAD ||
            (source and InputDevice.SOURCE_JOYSTICK) == InputDevice.SOURCE_JOYSTICK

    private fun axisToShort(v: Float): Int {
        if (abs(v) < 0.08f) return 0
        return (v * 32767f).toInt().coerceIn(-32768, 32767)
    }

    private fun toTriggerByte(v: Float): Byte =
        Math.round(v.coerceIn(0f, 1f) * 255f).toByte()

    private fun updateLooseKey(keyCode: Int, down: Boolean): Boolean {
        var btnBit = 0
        var analogIdx = -1
        when (keyCode) {
            KeyEvent.KEYCODE_BUTTON_A -> analogIdx = 0
            KeyEvent.KEYCODE_BUTTON_B -> analogIdx = 1
            KeyEvent.KEYCODE_BUTTON_X -> analogIdx = 2
            KeyEvent.KEYCODE_BUTTON_Y -> analogIdx = 3
            KeyEvent.KEYCODE_BUTTON_L1 -> analogIdx = 4
            KeyEvent.KEYCODE_BUTTON_R1 -> analogIdx = 5
            KeyEvent.KEYCODE_BUTTON_L2 -> analogIdx = 6
            KeyEvent.KEYCODE_BUTTON_R2 -> analogIdx = 7
            KeyEvent.KEYCODE_DPAD_UP -> btnBit = BTN_DPAD_UP
            KeyEvent.KEYCODE_DPAD_DOWN -> btnBit = BTN_DPAD_DOWN
            KeyEvent.KEYCODE_DPAD_LEFT -> btnBit = BTN_DPAD_LEFT
            KeyEvent.KEYCODE_DPAD_RIGHT -> btnBit = BTN_DPAD_RIGHT
            KeyEvent.KEYCODE_BUTTON_START -> btnBit = BTN_START
            KeyEvent.KEYCODE_BUTTON_SELECT -> btnBit = BTN_SELECT
            KeyEvent.KEYCODE_BUTTON_THUMBL -> btnBit = BTN_THUMBL
            KeyEvent.KEYCODE_BUTTON_THUMBR -> btnBit = BTN_THUMBR
            else -> return false
        }
        if (btnBit != 0) {
            padButtonsMask = if (down) padButtonsMask or btnBit else padButtonsMask and btnBit.inv()
        }
        if (analogIdx >= 0) {
            padAnalog[analogIdx] = if (down) 0xFF.toByte() else 0
        }
        return true
    }

    private fun dispatchGamepadState(active: Boolean) {
        engineBridge.submitGamepadState(
            GamepadState(
                buttonsMask = padButtonsMask,
                analog = padAnalog.copyOf(),
                lx = padLx,
                ly = padLy,
                rx = padRx,
                ry = padRy,
                active = active
            )
        )
    }

    private fun showSettingsOverlay() {
        val dialog = SettingsOverlayDialog(
            context = this,
            gameId = gameId,
            bridge = engineBridge,
            onPersist = { persistSnapshot(it) },
            onStartLayoutEdit = {
                engineBridge.beginLayoutEdit()
                showLayoutEditor()
            },
            onExportSaves = { launchExportPicker() },
            onImportSaves = { launchImportPicker() },
            onExitGame = { exitToLauncher() }
        )
        dialog.setOnDismissListener {
            if (settingsDialog === dialog) settingsDialog = null
            hideSystemBars()
        }
        settingsDialog = dialog
        dialog.show()
    }

    private fun gameFolder(): String =
        if (gameId == LauncherActivity.ID_FF2) LauncherActivity.FOLDER_FF2 else LauncherActivity.FOLDER_FF1

    private fun saveRootDir(): File =
        File(getExternalFilesDir(null) ?: filesDir, "saves/${gameFolder()}")

    private fun launchExportPicker() {
        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/zip"
            putExtra(Intent.EXTRA_TITLE, "${gameFolder()}_saves.zip")
        }
        try {
            startActivityForResult(intent, REQ_EXPORT_SAVES)
        } catch (_: Exception) {
            Toast.makeText(this, "No file picker available", Toast.LENGTH_SHORT).show()
        }
    }

    private fun launchImportPicker() {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(
                Intent.EXTRA_MIME_TYPES,
                arrayOf("application/zip", "application/x-zip-compressed", "application/octet-stream")
            )
        }
        try {
            startActivityForResult(intent, REQ_IMPORT_SAVES)
        } catch (_: Exception) {
            Toast.makeText(this, "No file picker available", Toast.LENGTH_SHORT).show()
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == REQ_EXPORT_SAVES || requestCode == REQ_IMPORT_SAVES) {
            if (resultCode != RESULT_OK) return
            val uri: Uri = data?.data ?: return
            val saveDir = saveRootDir()
            val folder = gameFolder()

            gameScope.launch {
                when (requestCode) {
                    REQ_EXPORT_SAVES -> {
                        val result = contentResolver.openOutputStream(uri, "w")?.use { out ->
                            saveManager.exportToZip(folder, saveDir, out)
                        } ?: ExportResult.Error("Could not open destination stream")
                        withContext(Dispatchers.Main) {
                            val msg = when (result) {
                                is ExportResult.Success -> "Exported ${result.fileCount} save file(s)"
                                ExportResult.Empty -> "No save files found in ${saveDir.absolutePath}"
                                is ExportResult.Error -> "Export failed: ${result.message}"
                            }
                            Toast.makeText(this@GameActivity, msg, Toast.LENGTH_SHORT).show()
                        }
                    }
                    REQ_IMPORT_SAVES -> {
                        val result = contentResolver.openInputStream(uri)?.use { input ->
                            saveManager.importFromZip(folder, saveDir, input)
                        } ?: ImportResult.Error("Could not open archive stream")
                        withContext(Dispatchers.Main) {
                            val msg = when (result) {
                                is ImportResult.Success -> "Imported ${result.fileCount} save file(s)"
                                is ImportResult.Error -> "Import failed: ${result.message}"
                            }
                            Toast.makeText(this@GameActivity, msg, Toast.LENGTH_SHORT).show()
                            if (result is ImportResult.Success) {
                                exitToLauncher()
                            }
                        }
                    }
                }
            }
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    private fun showLayoutEditor() {
        val bar = layoutEditorBar ?: return
        bar.showBar()
    }

    private fun hideLayoutEditor() {
        layoutEditorBar?.hideBar()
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

    @Suppress("DEPRECATION")
    private fun hideSystemBars() {
        window.decorView.post {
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
    }

    private fun dp(value: Int): Int =
        (value * resources.displayMetrics.density + 0.5f).toInt()

    override fun onLowMemory() {
        super.onLowMemory()
        if (::crashLogger.isInitialized) {
            crashLogger.logMemoryEvent(level = -1, tag = "game_low_memory")
        }
    }

    override fun onTrimMemory(level: Int) {
        super.onTrimMemory(level)
        if (::crashLogger.isInitialized && level >= TRIM_MEMORY_RUNNING_CRITICAL) {
            crashLogger.logMemoryEvent(level = level, tag = "game_trim_memory")
        }
    }

    override fun onDestroy() {
        settingsDialog?.dismiss()
        settingsDialog = null
        layoutEditorBar?.hideBar()
        if (sdlMainStarted && ::engineBridge.isInitialized) {
            engineBridge.flushRuntimeState()
        }
        gameScope.cancel()
        val finishing = isFinishing
        super.onDestroy()
        if (finishing) {
            Process.killProcess(Process.myPid())
        }
    }

    private companion object {
        private const val BTN_DPAD_UP = 1
        private const val BTN_DPAD_DOWN = 2
        private const val BTN_DPAD_LEFT = 4
        private const val BTN_DPAD_RIGHT = 8
        private const val DPAD_MASK = BTN_DPAD_UP or BTN_DPAD_DOWN or BTN_DPAD_LEFT or BTN_DPAD_RIGHT
        private const val BTN_START = 16
        private const val BTN_SELECT = 32
        private const val BTN_THUMBL = 64
        private const val BTN_THUMBR = 128

        const val REQ_EXPORT_SAVES = 1001
        const val REQ_IMPORT_SAVES = 1002
    }
}
