package com.cameraobscura

import android.content.Intent
import android.content.pm.ActivityInfo
import android.os.Build
import android.os.Bundle
import android.os.Process
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.widget.RelativeLayout
import org.libsdl.app.SDLActivity
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

class GameActivity : SDLActivity() {
    private var layoutBar: LayoutBar? = null
    private var settingsMenu: SettingsMenu? = null
    private var gameId: String = GameCatalog.FF1.id
    private var gameDir: String = ""
    private var iconsUploaded = false

    private var looseButtons = 0
    private val looseAnalog = ByteArray(8)
    private var looseLx = 0
    private var looseLy = 0
    private var looseRx = 0
    private var looseRy = 0
    private var looseSeen = false

    override fun getLibraries(): Array<String> = arrayOf("SDL3", "main")

    override fun getArguments(): Array<String> = arrayOf("--game", gameId, "--dir", gameDir)

    override fun onCreate(savedInstanceState: Bundle?) {
        intent?.let {
            val id = it.getStringExtra(EXTRA_GAME_ID)
            val dir = it.getStringExtra(EXTRA_GAME_DIR)
            if (!id.isNullOrEmpty()) gameId = id
            if (dir != null) gameDir = dir
        }
        CrashLogger.install(this, GameCatalog.byId(gameId).folder)
        requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
        super.onCreate(savedInstanceState)
        hideSystemBars()
        setupOverlays()
    }

    override fun loadLibraries() {
        super.loadLibraries()
        if (iconsUploaded) return
        ControlAtlasLoader.loadAll(this, GameCatalog.byId(gameId).folder)
        iconsUploaded = true
    }

    override fun setOrientationBis(w: Int, h: Int, resizable: Boolean, hint: String) {
        super.setOrientationBis(w, h, resizable, "LandscapeLeft LandscapeRight")
    }

    private fun setupOverlays() {
        val root = mLayout ?: return
        val bar = LayoutBar(this).also { layoutBar = it }
        val barParams = RelativeLayout.LayoutParams(
            RelativeLayout.LayoutParams.WRAP_CONTENT,
            RelativeLayout.LayoutParams.WRAP_CONTENT
        ).apply {
            addRule(RelativeLayout.ALIGN_PARENT_TOP)
            addRule(RelativeLayout.CENTER_HORIZONTAL)
            topMargin = dp(8f)
        }
        root.addView(bar, barParams)

        val menu = SettingsMenu(this).also { settingsMenu = it }
        root.addView(
            menu,
            RelativeLayout.LayoutParams(
                RelativeLayout.LayoutParams.MATCH_PARENT,
                RelativeLayout.LayoutParams.MATCH_PARENT
            )
        )
    }

    fun openSettingsMenu() {
        runOnUiThread {
            val menu = settingsMenu ?: return@runOnUiThread
            if (!menu.isOpen()) menu.openMenu()
        }
    }

    fun toggleSettingsMenu() {
        runOnUiThread { settingsMenu?.toggleMenu() }
    }

    fun setLayoutBarVisible(visible: Boolean) {
        runOnUiThread {
            if (visible) layoutBar?.showBar() else layoutBar?.hideBar()
        }
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) hideSystemBars()
    }

    fun exitToLauncher() {
        runOnUiThread {
            if (iconsUploaded) nativeFlushPgo()
            finish()
            Process.killProcess(Process.myPid())
        }
    }

    fun gameFolder(): String = GameCatalog.byId(gameId).folder

    fun exportSaves() {
        SaveTransfer.requestExport(this, gameFolder())
    }

    fun importSaves() {
        SaveTransfer.requestImport(this)
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == 23265 || requestCode == 23266) {
            val uri = data?.data
            if (resultCode != RESULT_OK || uri == null) return
            if (requestCode == 23265) {
                SaveTransfer.export(this, gameFolder(), uri)
            } else {
                SaveTransfer.importFrom(this, gameFolder(), uri) { exitToLauncher() }
            }
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onLowMemory() {
        super.onLowMemory()
        CrashLogger.logEvent(this, gameFolder(), "onLowMemory() received from Android")
    }

    override fun onTrimMemory(level: Int) {
        super.onTrimMemory(level)
        if (level >= 15) {
            CrashLogger.logEvent(this, gameFolder(), "onTrimMemory(level=$level) critical memory pressure")
        }
    }

    override fun onDestroy() {
        if (iconsUploaded) nativeFlushPgo()
        val finishing = isFinishing
        super.onDestroy()
        if (finishing) Process.killProcess(Process.myPid())
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (iconsUploaded && isGamepadSource(event.source)) {
            if (updateLooseKey(event.keyCode, event.action == KeyEvent.ACTION_DOWN)) {
                looseSeen = true
                nativeSetLoosePad(looseButtons, looseAnalog, looseLx, looseLy, looseRx, looseRy, true)
            }
        }
        return super.dispatchKeyEvent(event)
    }

    override fun dispatchGenericMotionEvent(event: MotionEvent): Boolean {
        if (iconsUploaded && isGamepadSource(event.source) && event.action == MotionEvent.ACTION_MOVE) {
            looseLx = axisToShort(event.getAxisValue(MotionEvent.AXIS_X))
            looseLy = axisToShort(-event.getAxisValue(MotionEvent.AXIS_Y))

            var rx = event.getAxisValue(MotionEvent.AXIS_Z)
            var ry = event.getAxisValue(MotionEvent.AXIS_RZ)
            if (abs(rx) < 0.01f && abs(ry) < 0.01f) {
                rx = event.getAxisValue(MotionEvent.AXIS_RX)
                ry = event.getAxisValue(MotionEvent.AXIS_RY)
            }
            looseRx = axisToShort(rx)
            looseRy = axisToShort(-ry)

            val lt = max(event.getAxisValue(MotionEvent.AXIS_LTRIGGER), event.getAxisValue(MotionEvent.AXIS_BRAKE))
            val rt = max(event.getAxisValue(MotionEvent.AXIS_RTRIGGER), event.getAxisValue(MotionEvent.AXIS_GAS))
            looseAnalog[6] = (max(0f, min(1f, lt)) * 255f).roundToInt().toByte()
            looseAnalog[7] = (max(0f, min(1f, rt)) * 255f).roundToInt().toByte()

            val hatX = event.getAxisValue(MotionEvent.AXIS_HAT_X)
            val hatY = event.getAxisValue(MotionEvent.AXIS_HAT_Y)
            looseButtons = (looseButtons and -16) or
                (if (hatY < -0.5f) 1 else 0) or
                (if (hatY > 0.5f) 2 else 0) or
                (if (hatX < -0.5f) 4 else 0) or
                (if (hatX > 0.5f) 8 else 0)

            looseSeen = true
            nativeSetLoosePad(looseButtons, looseAnalog, looseLx, looseLy, looseRx, looseRy, true)
        }
        return super.dispatchGenericMotionEvent(event)
    }

    private fun updateLooseKey(keyCode: Int, pressed: Boolean): Boolean {
        var buttonMask = 0
        var analogIndex = -1
        when (keyCode) {
            KeyEvent.KEYCODE_BUTTON_A -> analogIndex = 0
            KeyEvent.KEYCODE_BUTTON_B -> analogIndex = 1
            KeyEvent.KEYCODE_BUTTON_X -> { buttonMask = 2; analogIndex = 2 }
            KeyEvent.KEYCODE_BUTTON_Y -> { buttonMask = 3; analogIndex = 3 }
            KeyEvent.KEYCODE_DPAD_UP -> buttonMask = 1
            KeyEvent.KEYCODE_DPAD_DOWN -> buttonMask = 2
            KeyEvent.KEYCODE_DPAD_LEFT -> buttonMask = 4
            KeyEvent.KEYCODE_DPAD_RIGHT -> buttonMask = 8
            KeyEvent.KEYCODE_BUTTON_L1 -> { buttonMask = 5; analogIndex = 4 }
            KeyEvent.KEYCODE_BUTTON_R1 -> { buttonMask = 2; analogIndex = 4 }
            KeyEvent.KEYCODE_BUTTON_L2 -> { buttonMask = 6; analogIndex = 4 }
            KeyEvent.KEYCODE_BUTTON_R2 -> { buttonMask = 7; analogIndex = 4 }
            KeyEvent.KEYCODE_BUTTON_THUMBL -> buttonMask = 64
            KeyEvent.KEYCODE_BUTTON_THUMBR -> buttonMask = 128
            KeyEvent.KEYCODE_BUTTON_START -> buttonMask = 16
            KeyEvent.KEYCODE_BUTTON_SELECT -> buttonMask = 32
            else -> return false
        }
        if (buttonMask != 0) {
            looseButtons = if (pressed) looseButtons or buttonMask else looseButtons and buttonMask.inv()
        }
        if (analogIndex >= 0) {
            looseAnalog[analogIndex] = if (pressed) (-1).toByte() else 0
        }
        return true
    }

    private fun hideSystemBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            window.setDecorFitsSystemWindows(false)
            window.insetsController?.let { controller ->
                controller.hide(WindowInsets.Type.statusBars() or WindowInsets.Type.navigationBars())
                controller.systemBarsBehavior = WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            }
            return
        }
        @Suppress("DEPRECATION")
        window.decorView.systemUiVisibility = 5894
    }

    private fun dp(value: Float): Int =
        (value * resources.displayMetrics.density + 0.5f).toInt()

    companion object {
        const val EXTRA_GAME_DIR = "game_dir"
        const val EXTRA_GAME_ID = "game_id"

        private fun isGamepadSource(source: Int): Boolean =
            (source and 1025) == 1025 || (source and 16777232) == 16777232

        private fun axisToShort(value: Float): Int {
            if (abs(value) < 0.08f) return 0
            return max(-32768, min(32767, (value * 32767f).roundToInt()))
        }

        @JvmStatic
        private external fun nativeFlushPgo()

        @JvmStatic
        private external fun nativeSetLoosePad(
            buttons: Int,
            analog: ByteArray,
            lx: Int,
            ly: Int,
            rx: Int,
            ry: Int,
            connected: Boolean
        )
    }
}