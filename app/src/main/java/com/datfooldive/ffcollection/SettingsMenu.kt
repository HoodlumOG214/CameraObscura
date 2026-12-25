package com.cameraobscura

import android.app.AlertDialog
import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.util.TypedValue
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import java.util.Locale
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

internal class SettingsMenu(private val activity: GameActivity) : FrameLayout(activity) {
    private val tabButtons = arrayOfNulls<TextView>(4)
    private val tabBar: LinearLayout
    private val contentBox: LinearLayout
    private val titleView: TextView

    private var activeTab = 0
    private var open = false
    private var renderPercent = 70
    private var antiAliasing = 0
    private var aniso = 0
    private var upscaler = false
    private var sharpness = 0.5f
    private var fps60 = false
    private var frameskip = 0
    private var cameraMode = 0
    private var aspectMode = 2
    private var vsync = false
    private var fpsCounter = false
    private var gamma = 1.0f
    private var touchMode = 0
    private var touchOpacity = 0.65f
    private var touchStyle = 0
    private var stickFloating = false
    private var toggleRun = false
    private var lookSens = 1.3f
    private var gyroEnabled = false
    private var gyroSens = 1.2f
    private var rumble = true
    private var volume = 1.0f
    private var audioOutput = 0
    private var mute = false
    private var screenHeight = 1080
    private var isFF2 = false

    init {
        visibility = GONE
        setBackgroundColor(BG_SCRIM)
        isClickable = true
        setOnClickListener { closeMenu() }

        val panel = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            background = box(BG_PANEL, BORDER)
            isClickable = true
        }

        val header = LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(16f), dp(12f), dp(12f), dp(12f))
            setBackgroundColor(-15329764)
        }
        titleView = makeText("Settings", 17f, TEXT_PRIMARY, true)
        header.addView(titleView, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
        header.addView(
            makeActionButton("RESUME", true) { closeMenu() },
            LinearLayout.LayoutParams(dp(92f), dp(34f))
        )
        panel.addView(header, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT))

        tabBar = LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            setBackgroundColor(-15461350)
        }
        val tabs = arrayOf("Graphics", "Controls", "Audio", "System")
        for (i in tabs.indices) {
            val btn = makeText(tabs[i], 13f, TEXT_MUTED, true).apply {
                gravity = Gravity.CENTER
                setPadding(dp(8f), dp(10f), dp(8f), dp(10f))
                isClickable = true
                setOnClickListener {
                    activeTab = i
                    rebuildContent()
                }
            }
            tabButtons[i] = btn
            tabBar.addView(btn, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
        }
        panel.addView(tabBar, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT))

        val scroll = ScrollView(activity).apply { isFillViewport = true }
        contentBox = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(16f), dp(12f), dp(16f), dp(16f))
        }
        scroll.addView(contentBox, LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT))
        panel.addView(scroll, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f))

        addView(
            panel,
            LayoutParams(dp(490f), LayoutParams.MATCH_PARENT).apply {
                gravity = Gravity.CENTER
                topMargin = dp(16f)
                bottomMargin = dp(16f)
            }
        )
    }

    fun isOpen(): Boolean = open

    fun openMenu() {
        syncFromNative()
        open = true
        nativeSetOpen(true)
        visibility = VISIBLE
        bringToFront()
        rebuildContent()
    }

    fun closeMenu() {
        open = false
        nativeSetOpen(false)
        visibility = GONE
    }

    fun toggleMenu() {
        if (open) closeMenu() else openMenu()
    }

    private fun syncFromNative() {
        val s = nativeGetState()
        if (s == null || s.size < 25) return
        renderPercent = s[0].roundToInt()
        antiAliasing = s[1].roundToInt()
        aniso = s[2].roundToInt()
        upscaler = s[3] > 0.5f
        sharpness = s[4]
        fps60 = s[5] > 0.5f
        aspectMode = max(0, min(2, s[6].roundToInt()))
        vsync = s[7] > 0.5f
        fpsCounter = s[8] > 0.5f
        gamma = s[9]
        touchMode = s[10].roundToInt()
        touchOpacity = s[11]
        stickFloating = s[12] > 0.5f
        lookSens = s[13]
        gyroEnabled = s[14] > 0.5f
        gyroSens = s[15]
        rumble = s[16] > 0.5f
        volume = s[17]
        audioOutput = s[18].roundToInt()
        mute = s[19] > 0.5f
        screenHeight = max(480, s[20].roundToInt())
        isFF2 = s[21] > 0.5f
        cameraMode = max(0, min(if (isFF2) 2 else 1, s[22].roundToInt()))
        frameskip = max(0, min(1, s[23].roundToInt()))
        toggleRun = s[24] > 0.5f
        touchStyle = if (s.size > 25) max(0, min(1, s[25].roundToInt())) else 0
        titleView.text = if (isFF2) "Fatal Frame II" else "Fatal Frame"
    }

    private fun pushToNative() {
        nativeApplySettings(
            renderPercent, antiAliasing, aniso, upscaler, sharpness, fps60, frameskip,
            cameraMode, aspectMode, vsync, fpsCounter, gamma, touchMode, touchOpacity,
            touchStyle, stickFloating, toggleRun, lookSens, gyroEnabled, gyroSens,
            rumble, volume, audioOutput, mute
        )
    }

    private fun rebuildContent() {
        for (i in tabButtons.indices) {
            val selected = i == activeTab
            tabButtons[i]?.setTextColor(if (selected) TEXT_PRIMARY else TEXT_MUTED)
            tabButtons[i]?.setBackgroundColor(if (selected) ACCENT else 0)
        }
        contentBox.removeAllViews()
        when (activeTab) {
            0 -> buildGraphicsTab()
            1 -> buildControlsTab()
            2 -> buildAudioTab()
            else -> buildSystemTab()
        }
    }

    private fun buildGraphicsTab() {
        addSliderRow("Resolution", 25, 150, 5, renderPercent, { "$it%" }) {
            renderPercent = it
            pushToNative()
        }
        addStepperRow("Anti-Aliasing", AA_MODES[antiAliasing.coerceIn(0, 2)]) { step ->
            antiAliasing = (antiAliasing + step + AA_MODES.size) % AA_MODES.size
            pushToNative()
            rebuildContent()
        }
        val anisoIdx = ANISO_VALUES.indexOf(aniso).let { if (it >= 0) it else 0 }
        addStepperRow("Anisotropic", ANISO_NAMES[anisoIdx]) { step ->
            aniso = ANISO_VALUES[(anisoIdx + step + ANISO_VALUES.size) % ANISO_VALUES.size]
            pushToNative()
            rebuildContent()
        }
        addToggleRow("Upscaler", upscaler) {
            upscaler = !upscaler
            pushToNative()
            rebuildContent()
        }
        addSliderRow("Sharpness", 0, 100, 5, (sharpness * 100f).roundToInt(), { "$it%" }) {
            sharpness = it / 100f
            pushToNative()
        }
        val camModes = if (isFF2) CAMERA_MODES_FF2 else CAMERA_MODES_FF1
        val camIdx = cameraMode.coerceIn(0, camModes.size - 1)
        addStepperRow("Camera Mode", camModes[camIdx]) { step ->
            cameraMode = (camIdx + step + camModes.size) % camModes.size
            pushToNative()
            rebuildContent()
        }
        addStepperRow("Aspect Ratio", ASPECT_MODES[aspectMode.coerceIn(0, 2)]) { step ->
            aspectMode = (aspectMode + step + ASPECT_MODES.size) % ASPECT_MODES.size
            pushToNative()
            rebuildContent()
        }
        if (isFF2) {
            addToggleRow("60 FPS", fps60) {
                fps60 = !fps60
                pushToNative()
                rebuildContent()
            }
        }
        addStepperRow("Frameskip", FRAMESKIP_MODES[frameskip.coerceIn(0, 1)]) { step ->
            frameskip = (frameskip + step + FRAMESKIP_MODES.size) % FRAMESKIP_MODES.size
            pushToNative()
            rebuildContent()
        }
        addToggleRow("VSync", vsync) {
            vsync = !vsync
            pushToNative()
            rebuildContent()
        }
        addToggleRow("FPS Counter", fpsCounter) {
            fpsCounter = !fpsCounter
            pushToNative()
            rebuildContent()
        }
        addSliderRow(
            "Brightness", 70, 150, 5, (gamma * 100f).roundToInt(),
            { String.format(Locale.US, "%.2fx", it / 100f) }
        ) {
            gamma = it / 100f
            pushToNative()
        }
    }

    private fun buildControlsTab() {
        contentBox.addView(
            makeActionButton("EDIT LAYOUT", true) {
                closeMenu()
                nativeStartLayoutEdit()
            },
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(40f)).apply {
                bottomMargin = dp(12f)
            }
        )
        addStepperRow("Touch", TOUCH_MODES[touchMode.coerceIn(0, 2)]) { step ->
            touchMode = (touchMode + step + TOUCH_MODES.size) % TOUCH_MODES.size
            pushToNative()
            rebuildContent()
        }
        addStepperRow("Button Style", TOUCH_STYLES[touchStyle.coerceIn(0, 1)]) { step ->
            touchStyle = (touchStyle + step + TOUCH_STYLES.size) % TOUCH_STYLES.size
            pushToNative()
            rebuildContent()
        }
        addSliderRow("Opacity", 15, 100, 5, (touchOpacity * 100f).roundToInt(), { "$it%" }) {
            touchOpacity = it / 100f
            pushToNative()
        }
        addStepperRow("Left Stick", if (stickFloating) "FLOATING" else "FIXED") {
            stickFloating = !stickFloating
            pushToNative()
            rebuildContent()
        }
        addToggleRow("Toggle Run", toggleRun) {
            toggleRun = !toggleRun
            pushToNative()
            rebuildContent()
        }
        addSliderRow(
            "Look Sensitivity", 50, 300, 5, (lookSens * 100f).roundToInt(),
            { String.format(Locale.US, "%.2fx", it / 100f) }
        ) {
            lookSens = it / 100f
            pushToNative()
        }
        addToggleRow("Gyro Aim", gyroEnabled) {
            gyroEnabled = !gyroEnabled
            pushToNative()
            rebuildContent()
        }
        addSliderRow(
            "Gyro Sensitivity", 50, 300, 5, (gyroSens * 100f).roundToInt(),
            { String.format(Locale.US, "%.2fx", it / 100f) }
        ) {
            gyroSens = it / 100f
            pushToNative()
        }
        addToggleRow("Rumble", rumble) {
            rumble = !rumble
            pushToNative()
            rebuildContent()
        }
    }

    private fun buildAudioTab() {
        addSliderRow("Volume", 0, 100, 5, (volume * 100f).roundToInt(), { "$it%" }) {
            volume = it / 100f
            pushToNative()
        }
        addStepperRow("Output", AUDIO_MODES[audioOutput.coerceIn(0, 2)]) { step ->
            audioOutput = (audioOutput + step + AUDIO_MODES.size) % AUDIO_MODES.size
            pushToNative()
            rebuildContent()
        }
        addToggleRow("Mute", mute) {
            mute = !mute
            pushToNative()
            rebuildContent()
        }
    }

    private fun buildSystemTab() {
        contentBox.addView(
            makeActionButton("BACK TO LAUNCHER", true) {
                closeMenu()
                activity.exitToLauncher()
            },
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(42f)).apply {
                bottomMargin = dp(10f)
            }
        )
        contentBox.addView(
            makeActionButton("RESET SETTINGS", false) {
                nativeResetSettings()
                syncFromNative()
                rebuildContent()
            },
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(40f)).apply {
                bottomMargin = dp(18f)
            }
        )
        contentBox.addView(
            makeText("Savedata", 13f, TEXT_MUTED, true),
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply {
                bottomMargin = dp(8f)
            }
        )
        contentBox.addView(
            makeActionButton("EXPORT SAVEDATA", false) { activity.exportSaves() },
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(40f)).apply {
                bottomMargin = dp(10f)
            }
        )
        contentBox.addView(
            makeActionButton("IMPORT SAVEDATA", false) {
                AlertDialog.Builder(activity, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                    .setTitle("Import savedata?")
                    .setMessage("This replaces the current savedata of ${titleView.text} (a backup is kept as backup_before_import.zip) and returns to the launcher.")
                    .setPositiveButton("IMPORT") { _, _ -> activity.importSaves() }
                    .setNegativeButton("CANCEL", null)
                    .show()
            },
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(40f))
        )
    }

    private fun addToggleRow(label: String, value: Boolean, onToggle: () -> Unit) {
        val row = LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(6f), 0, dp(6f))
            addView(makeText(label, 14f, TEXT_PRIMARY, false), LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
            addView(makeActionButton(if (value) "ON" else "OFF", value) { onToggle() }, LinearLayout.LayoutParams(dp(104f), dp(34f)))
        }
        contentBox.addView(row, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT))
    }

    private fun addStepperRow(label: String, display: String, onStep: (Int) -> Unit) {
        val row = LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(6f), 0, dp(6f))
            addView(makeText(label, 14f, TEXT_PRIMARY, false), LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
            val prev = makeActionButton("‹", false) { onStep(-1) }.apply { setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f) }
            val valueView = makeText(display, 12f, TEXT_PRIMARY, true).apply {
                gravity = Gravity.CENTER
                background = box(-15263970, BORDER)
            }
            val next = makeActionButton("›", false) { onStep(1) }.apply { setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f) }
            addView(prev, LinearLayout.LayoutParams(dp(34f), dp(34f)))
            addView(valueView, LinearLayout.LayoutParams(dp(96f), dp(34f)).apply {
                leftMargin = dp(2f)
                rightMargin = dp(2f)
            })
            addView(next, LinearLayout.LayoutParams(dp(34f), dp(34f)))
        }
        contentBox.addView(row, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT))
    }

    private fun addSliderRow(
        label: String,
        minVal: Int,
        maxVal: Int,
        stepSize: Int,
        initial: Int,
        formatter: (Int) -> String,
        onChange: (Int) -> Unit
    ) {
        val container = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(0, dp(7f), 0, dp(7f))
        }
        val top = LinearLayout(activity).apply { orientation = LinearLayout.HORIZONTAL }
        val valueView = makeText(formatter(initial), 13f, TEXT_PRIMARY, true)
        top.addView(makeText(label, 14f, TEXT_PRIMARY, false), LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
        top.addView(valueView)
        container.addView(top)

        val slider = FlatSlider(activity, minVal, maxVal, stepSize, initial) { v ->
            valueView.text = formatter(v)
            onChange(v)
        }
        container.addView(
            slider,
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(34f)).apply { topMargin = dp(2f) }
        )
        contentBox.addView(container, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT))
    }

    private inner class FlatSlider(
        context: Context,
        private val minVal: Int,
        private val maxVal: Int,
        step: Int,
        initial: Int,
        private val listener: (Int) -> Unit
    ) : View(context) {
        private val stepSize = max(1, step)
        private var value = initial.coerceIn(minVal, maxVal)
        private var dragging = false
        private val trackPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = -13948107 }
        private val fillPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = -5038035 }
        private val thumbPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = -657928 }
        private val thumbStroke = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.STROKE
            strokeWidth = dp(1.5f).toFloat()
            color = ACCENT
        }

        override fun onDraw(canvas: Canvas) {
            val pad = dp(8f).toFloat()
            val trackW = max(1f, width - pad * 2f)
            val cy = height * 0.5f
            val halfTrack = dp(4f) * 0.5f
            val frac = if (maxVal > minVal) (value - minVal).toFloat() / (maxVal - minVal) else 0f
            val cx = pad + frac * trackW
            canvas.drawRect(pad, cy - halfTrack, pad + trackW, cy + halfTrack, trackPaint)
            canvas.drawRect(pad, cy - halfTrack, cx, cy + halfTrack, fillPaint)

            val tw = dp(if (dragging) 10f else 8f) * 0.5f
            val th = dp(if (dragging) 22f else 18f) * 0.5f
            canvas.drawRect(cx - tw, cy - th, cx + tw, cy + th, thumbPaint)
            if (dragging) {
                canvas.drawRect(cx - tw, cy - th, cx + tw, cy + th, thumbStroke)
            }
        }

        override fun onTouchEvent(event: MotionEvent): Boolean {
            return when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    parent.requestDisallowInterceptTouchEvent(true)
                    dragging = true
                    updateFromX(event.x)
                    invalidate()
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    updateFromX(event.x)
                    true
                }
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                    dragging = false
                    parent.requestDisallowInterceptTouchEvent(false)
                    invalidate()
                    true
                }
                else -> super.onTouchEvent(event)
            }
        }

        private fun updateFromX(x: Float) {
            val pad = dp(8f).toFloat()
            val frac = ((x - pad) / max(1f, width - pad * 2f)).coerceIn(0f, 1f)
            val raw = minVal + (frac * (maxVal - minVal)).roundToInt()
            val snapped = (minVal + (((raw - minVal).toFloat() / stepSize).roundToInt() * stepSize)).coerceIn(minVal, maxVal)
            if (snapped != value) {
                value = snapped
                listener(snapped)
                invalidate()
            }
        }
    }

    private fun makeActionButton(label: String, primary: Boolean, onClick: OnClickListener): TextView {
        return makeText(label, 12f, TEXT_PRIMARY, true).apply {
            gravity = Gravity.CENTER
            background = StateListDrawable().apply {
                addState(intArrayOf(android.R.attr.state_pressed), box(BTN_PRESSED, BORDER))
                addState(intArrayOf(), box(if (primary) ACCENT else BTN_BG, if (primary) 0 else BORDER))
            }
            isClickable = true
            setOnClickListener(onClick)
        }
    }

    private fun makeText(text: String, sizeSp: Float, color: Int, bold: Boolean): TextView {
        return TextView(activity).apply {
            this.text = text
            setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp)
            setTextColor(color)
            if (bold) typeface = Typeface.DEFAULT_BOLD
        }
    }

    private fun box(fillColor: Int, strokeColor: Int): GradientDrawable {
        return GradientDrawable().apply {
            setColor(fillColor)
            if (strokeColor != 0) setStroke(dp(1f), strokeColor)
        }
    }

    private fun dp(value: Float): Int =
        (value * resources.displayMetrics.density + 0.5f).toInt()

    companion object {
        const val ACCENT = -7464156
        const val BG_PANEL = -300937196
        const val BG_SCRIM = -1207959552
        const val BORDER = -12961212
        const val BTN_BG = -14737626
        const val BTN_PRESSED = -13290176
        const val TEXT_MUTED = -5987152
        const val TEXT_PRIMARY = -855307

        private val AA_MODES = arrayOf("OFF", "FXAA", "SSAA")
        private val ASPECT_MODES = arrayOf("4:3", "16:9", "FULLSCREEN")
        private val CAMERA_MODES_FF1 = arrayOf("ORIGINAL", "TPS")
        private val CAMERA_MODES_FF2 = arrayOf("ORIGINAL", "TPS", "FPS")
        private val FRAMESKIP_MODES = arrayOf("OFF", "AUTO")
        private val ANISO_VALUES = intArrayOf(0, 2, 4, 8, 16)
        private val ANISO_NAMES = arrayOf("OFF", "2x", "4x", "8x", "16x")
        private val TOUCH_MODES = arrayOf("AUTO", "ALWAYS ON", "OFF")
        private val TOUCH_STYLES = arrayOf("RETROPAD", "ICONS")
        private val AUDIO_MODES = arrayOf("AUTO", "MONO", "STEREO")

        @JvmStatic
        private external fun nativeApplySettings(
            renderPercent: Int, antiAliasing: Int, aniso: Int, upscaler: Boolean, sharpness: Float,
            fps60: Boolean, frameskip: Int, cameraMode: Int, aspectMode: Int, vsync: Boolean,
            fpsCounter: Boolean, gamma: Float, touchMode: Int, touchOpacity: Float, touchStyle: Int,
            stickFloating: Boolean, toggleRun: Boolean, lookSens: Float, gyroEnabled: Boolean,
            gyroSens: Float, rumble: Boolean, volume: Float, audioOutput: Int, mute: Boolean
        )

        @JvmStatic
        private external fun nativeGetState(): FloatArray?

        @JvmStatic
        private external fun nativeResetSettings()

        @JvmStatic
        private external fun nativeSetOpen(open: Boolean)

        @JvmStatic
        private external fun nativeStartLayoutEdit()
    }
}