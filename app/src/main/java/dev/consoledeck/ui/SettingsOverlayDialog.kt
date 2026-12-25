package dev.consoledeck.ui

import android.app.AlertDialog
import android.app.Dialog
import android.content.Context
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.os.Bundle
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.view.Window
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.SeekBar
import android.widget.TextView
import android.widget.Toast
import dev.consoledeck.bridge.EngineSettingsSnapshot
import dev.consoledeck.bridge.RuntimeEngineBridge
import java.util.Locale
import kotlin.math.roundToInt

class SettingsOverlayDialog(
    context: Context,
    private val gameId: String,
    private val bridge: RuntimeEngineBridge,
    private val onPersist: (EngineSettingsSnapshot) -> Unit,
    private val onStartLayoutEdit: () -> Unit,
    private val onExportSaves: () -> Unit,
    private val onImportSaves: () -> Unit,
    private val onExitGame: () -> Unit
) : Dialog(context, android.R.style.Theme_Translucent_NoTitleBar_Fullscreen) {

    private var snapshot: EngineSettingsSnapshot = bridge.syncSettings(gameId)
    private val isFF2: Boolean = gameId == LauncherActivity.ID_FF2

    private lateinit var contentContainer: LinearLayout
    private val tabButtons = mutableListOf<TextView>()
    private var activeTab = 0
    private var menuOpenReported = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        requestWindowFeature(Window.FEATURE_NO_TITLE)
        window?.setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))

        setMenuOpenState(true)

        // Fullscreen scrim; tapping outside the panel dismisses the overlay
        val scrim = FrameLayout(context).apply {
            setBackgroundColor(Color.parseColor("#B008070B"))
            setOnClickListener { dismiss() }
        }

        val dm = context.resources.displayMetrics
        val panelWidth = (dm.widthPixels * 0.72f).toInt().coerceIn(dp(420), dp(760))
        val panelHeight = (dm.heightPixels * 0.88f).toInt().coerceIn(dp(300), dm.heightPixels - dp(24))

        val panel = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            background = box(COLOR_PANEL, COLOR_BORDER, strokeDp = 1, radiusDp = 8)
            isClickable = true // consume taps inside panel so scrim doesn't dismiss
        }

        // Header
        val header = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(20), dp(14), dp(20), dp(12))
            setBackgroundColor(COLOR_HEADER)
        }
        header.addView(
            TextView(context).apply {
                text = if (isFF2) "Fatal Frame II" else "Fatal Frame"
                textSize = 18f
                typeface = Typeface.DEFAULT_BOLD
                setTextColor(COLOR_TEXT)
            },
            LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        )
        header.addView(
            makeActionButton("RESUME", accent = true) { dismiss() },
            LinearLayout.LayoutParams(dp(110), dp(36))
        )
        panel.addView(header)

        // Divider
        panel.addView(View(context).apply { setBackgroundColor(COLOR_BORDER) }, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1)))

        // 4-tab bar
        val tabBar = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            setBackgroundColor(COLOR_TAB_BAR)
        }
        TAB_NAMES.forEachIndexed { index, title ->
            val btn = TextView(context).apply {
                text = title
                textSize = 13f
                typeface = Typeface.DEFAULT_BOLD
                gravity = Gravity.CENTER
                isFocusable = true
                isClickable = true
                setPadding(dp(8), dp(11), dp(8), dp(11))
                setOnClickListener { selectTab(index) }
            }
            tabButtons.add(btn)
            tabBar.addView(btn, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        }
        panel.addView(tabBar)

        panel.addView(View(context).apply { setBackgroundColor(COLOR_BORDER) }, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1)))

        // Scrollable tab content
        val scroll = ScrollView(context).apply {
            isVerticalScrollBarEnabled = true
        }
        contentContainer = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(20), dp(14), dp(20), dp(18))
        }
        scroll.addView(contentContainer)
        panel.addView(scroll, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))

        val panelParams = FrameLayout.LayoutParams(panelWidth, panelHeight, Gravity.CENTER)
        scrim.addView(panel, panelParams)
        setContentView(scrim)

        selectTab(0)
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        when (keyCode) {
            KeyEvent.KEYCODE_BACK, KeyEvent.KEYCODE_MENU, KeyEvent.KEYCODE_BUTTON_B -> {
                dismiss()
                return true
            }
            KeyEvent.KEYCODE_BUTTON_L1 -> {
                selectTab((activeTab - 1 + TAB_NAMES.size) % TAB_NAMES.size)
                return true
            }
            KeyEvent.KEYCODE_BUTTON_R1 -> {
                selectTab((activeTab + 1) % TAB_NAMES.size)
                return true
            }
        }
        return super.onKeyDown(keyCode, event)
    }

    override fun onStop() {
        setMenuOpenState(false)
        super.onStop()
    }

    private fun setMenuOpenState(open: Boolean) {
        if (menuOpenReported == open) return
        menuOpenReported = open
        bridge.setMenuOpen(open)
    }

    private fun selectTab(index: Int) {
        activeTab = index
        tabButtons.forEachIndexed { i, btn ->
            val selected = i == index
            btn.setTextColor(if (selected) COLOR_TEXT else COLOR_MUTED)
            btn.setBackgroundColor(if (selected) COLOR_ACCENT else Color.TRANSPARENT)
        }
        contentContainer.removeAllViews()
        when (index) {
            0 -> buildGraphicsTab()
            1 -> buildControlsTab()
            2 -> buildAudioTab()
            3 -> buildSystemTab()
        }
    }

    private fun buildGraphicsTab() {
        addSliderRow(
            label = "Resolution",
            min = 25,
            max = 150,
            step = 5,
            initial = snapshot.renderPercent,
            formatter = { "$it%" }
        ) { value ->
            update(rebuild = false) { copy(renderPercent = value) }
        }

        val aaIdx = snapshot.aaMode.coerceIn(0, AA_MODES.lastIndex)
        addStepperRow("Anti-Aliasing", AA_MODES[aaIdx]) { dir ->
            val next = (aaIdx + dir + AA_MODES.size) % AA_MODES.size
            update { copy(aaMode = next) }
        }

        val anisoIdx = ANISO_VALUES.indexOf(snapshot.anisoLevel).coerceAtLeast(0)
        addStepperRow("Anisotropic", ANISO_NAMES[anisoIdx]) { dir ->
            val next = ANISO_VALUES[(anisoIdx + dir + ANISO_VALUES.size) % ANISO_VALUES.size]
            update { copy(anisoLevel = next) }
        }

        addToggleRow("Upscaler", snapshot.upscalerEnabled) {
            update { copy(upscalerEnabled = !upscalerEnabled) }
        }

        addSliderRow(
            label = "Sharpness",
            min = 0,
            max = 100,
            step = 5,
            initial = (snapshot.sharpness * 100f).roundToInt(),
            formatter = { "$it%" }
        ) { value ->
            update(rebuild = false) { copy(sharpness = value / 100f) }
        }

        val cameraModes = if (isFF2) CAMERA_MODES_FF2 else CAMERA_MODES_FF1
        val camIdx = snapshot.cameraMode.coerceIn(0, cameraModes.lastIndex)
        addStepperRow("Camera Mode", cameraModes[camIdx]) { dir ->
            val next = (camIdx + dir + cameraModes.size) % cameraModes.size
            update { copy(cameraMode = next) }
        }

        val aspectIdx = snapshot.aspectMode.coerceIn(0, ASPECT_MODES.lastIndex)
        addStepperRow("Aspect Ratio", ASPECT_MODES[aspectIdx]) { dir ->
            val next = (aspectIdx + dir + ASPECT_MODES.size) % ASPECT_MODES.size
            update { copy(aspectMode = next) }
        }

        if (isFF2) {
            addToggleRow("60 FPS", snapshot.fpsCap60) {
                update { copy(fpsCap60 = !fpsCap60) }
            }
        }

        val fsIdx = snapshot.frameskipMode.coerceIn(0, FRAMESKIP_MODES.lastIndex)
        addStepperRow("Frameskip", FRAMESKIP_MODES[fsIdx]) { dir ->
            val next = (fsIdx + dir + FRAMESKIP_MODES.size) % FRAMESKIP_MODES.size
            update { copy(frameskipMode = next) }
        }

        addToggleRow("VSync", snapshot.vsyncEnabled) {
            update { copy(vsyncEnabled = !vsyncEnabled) }
        }

        addToggleRow("FPS Counter", snapshot.fpsCounterEnabled) {
            update { copy(fpsCounterEnabled = !fpsCounterEnabled) }
        }

        addSliderRow(
            label = "Brightness",
            min = 70,
            max = 150,
            step = 5,
            initial = (snapshot.gamma * 100f).roundToInt(),
            formatter = { String.format(Locale.US, "%.2fx", it / 100f) }
        ) { value ->
            update(rebuild = false) { copy(gamma = value / 100f) }
        }
    }

    private fun buildControlsTab() {
        val editBtn = makeActionButton("EDIT LAYOUT", accent = true) {
            // Ensure nativeSetOpen(false) runs strictly BEFORE nativeStartLayoutEdit()
            setMenuOpenState(false)
            dismiss()
            onStartLayoutEdit()
        }
        contentContainer.addView(
            editBtn,
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(42)).apply {
                bottomMargin = dp(12)
            }
        )

        val touchModeIdx = snapshot.touchMode.coerceIn(0, TOUCH_MODES.lastIndex)
        addStepperRow("Touch Controls", TOUCH_MODES[touchModeIdx]) { dir ->
            val next = (touchModeIdx + dir + TOUCH_MODES.size) % TOUCH_MODES.size
            update { copy(touchMode = next) }
        }

        val touchStyleIdx = snapshot.touchStyle.coerceIn(0, TOUCH_STYLES.lastIndex)
        addStepperRow("Button Style", TOUCH_STYLES[touchStyleIdx]) { dir ->
            val next = (touchStyleIdx + dir + TOUCH_STYLES.size) % TOUCH_STYLES.size
            update { copy(touchStyle = next) }
        }

        addSliderRow(
            label = "Opacity",
            min = 15,
            max = 100,
            step = 5,
            initial = (snapshot.touchOpacity * 100f).roundToInt(),
            formatter = { "$it%" }
        ) { value ->
            update(rebuild = false) { copy(touchOpacity = value / 100f) }
        }

        addStepperRow("Left Stick", if (snapshot.stickFloating) "FLOATING" else "FIXED") {
            update { copy(stickFloating = !stickFloating) }
        }

        addToggleRow("Toggle Run", snapshot.toggleRun) {
            update { copy(toggleRun = !toggleRun) }
        }

        addSliderRow(
            label = "Look Sensitivity",
            min = 50,
            max = 300,
            step = 5,
            initial = (snapshot.lookSensitivity * 100f).roundToInt(),
            formatter = { String.format(Locale.US, "%.2fx", it / 100f) }
        ) { value ->
            update(rebuild = false) { copy(lookSensitivity = value / 100f) }
        }

        addToggleRow("Gyro Aim", snapshot.gyroEnabled) {
            update { copy(gyroEnabled = !gyroEnabled) }
        }

        addSliderRow(
            label = "Gyro Sensitivity",
            min = 50,
            max = 300,
            step = 5,
            initial = (snapshot.gyroSensitivity * 100f).roundToInt(),
            formatter = { String.format(Locale.US, "%.2fx", it / 100f) }
        ) { value ->
            update(rebuild = false) { copy(gyroSensitivity = value / 100f) }
        }

        addToggleRow("Rumble", snapshot.rumbleEnabled) {
            update { copy(rumbleEnabled = !rumbleEnabled) }
        }
    }

    private fun buildAudioTab() {
        addSliderRow(
            label = "Volume",
            min = 0,
            max = 100,
            step = 5,
            initial = (snapshot.volume * 100f).roundToInt(),
            formatter = { "$it%" }
        ) { value ->
            update(rebuild = false) { copy(volume = value / 100f) }
        }

        val outIdx = snapshot.outputMode.coerceIn(0, AUDIO_MODES.lastIndex)
        addStepperRow("Output Mode", AUDIO_MODES[outIdx]) { dir ->
            val next = (outIdx + dir + AUDIO_MODES.size) % AUDIO_MODES.size
            update { copy(outputMode = next) }
        }

        addToggleRow("Mute", snapshot.muted) {
            update { copy(muted = !muted) }
        }
    }

    private fun buildSystemTab() {
        contentContainer.addView(
            makeActionButton("BACK TO LAUNCHER", accent = true) {
                setMenuOpenState(false)
                dismiss()
                onExitGame()
            },
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(44)).apply {
                bottomMargin = dp(10)
            }
        )

        contentContainer.addView(
            makeActionButton("RESET SETTINGS", accent = false) {
                snapshot = bridge.resetSettings()
                onPersist(snapshot)
                Toast.makeText(context, "Settings reset to defaults", Toast.LENGTH_SHORT).show()
                selectTab(activeTab)
            },
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(42)).apply {
                bottomMargin = dp(20)
            }
        )

        contentContainer.addView(
            TextView(context).apply {
                text = "SAVEDATA"
                textSize = 11f
                typeface = Typeface.DEFAULT_BOLD
                setTextColor(COLOR_MUTED)
                setPadding(dp(2), 0, 0, dp(8))
            }
        )

        contentContainer.addView(
            makeActionButton("EXPORT SAVEDATA", accent = false) { onExportSaves() },
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(42)).apply {
                bottomMargin = dp(10)
            }
        )

        contentContainer.addView(
            makeActionButton("IMPORT SAVEDATA", accent = false) { confirmImportSaves() },
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(42))
        )
    }

    private fun confirmImportSaves() {
        AlertDialog.Builder(context)
            .setTitle("Import Savedata")
            .setMessage(
                "Importing a ZIP archive replaces the current savedata for this title. " +
                    "A backup will be written to backup_before_import.zip first, and the game will return to the launcher."
            )
            .setNegativeButton("Cancel", null)
            .setPositiveButton("Continue") { _, _ -> onImportSaves() }
            .show()
    }

    private fun update(
        rebuild: Boolean = true,
        transform: EngineSettingsSnapshot.() -> EngineSettingsSnapshot
    ) {
        snapshot = snapshot.transform()
        bridge.applySettings(snapshot)
        onPersist(snapshot)
        if (rebuild) selectTab(activeTab)
    }

    private fun makeRowContainer(): LinearLayout =
        LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(7), 0, dp(7))
            minimumHeight = dp(44)
        }

    private fun addRowDivider() {
        contentContainer.addView(
            View(context).apply { setBackgroundColor(COLOR_ROW_DIVIDER) },
            LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
        )
    }

    private fun addRowLabel(row: LinearLayout, label: String) {
        row.addView(
            TextView(context).apply {
                text = label
                textSize = 14f
                setTextColor(COLOR_TEXT)
            },
            LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        )
    }

    private fun addToggleRow(label: String, checked: Boolean, onToggle: () -> Unit) {
        val row = makeRowContainer()
        addRowLabel(row, label)

        val pill = TextView(context).apply {
            text = if (checked) "ON" else "OFF"
            textSize = 12f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setTextColor(if (checked) COLOR_TEXT else COLOR_MUTED)
            background = buttonBg(if (checked) COLOR_ACCENT else COLOR_CONTROL_BG, strokeDp = 1)
            isClickable = true
            isFocusable = true
            setOnClickListener { onToggle() }
        }
        row.addView(pill, LinearLayout.LayoutParams(dp(84), dp(34)))
        contentContainer.addView(row)
        addRowDivider()
    }

    private fun addStepperRow(label: String, valueText: String, onStep: (Int) -> Unit) {
        val row = makeRowContainer()
        addRowLabel(row, label)

        val controls = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }

        val prev = makeMiniStepButton("‹") { onStep(-1) }
        val valueView = TextView(context).apply {
            text = valueText
            textSize = 12f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setTextColor(COLOR_TEXT)
            background = box(COLOR_CONTROL_BG, COLOR_BORDER, strokeDp = 1, radiusDp = 4)
        }
        val next = makeMiniStepButton("›") { onStep(1) }

        controls.addView(prev, LinearLayout.LayoutParams(dp(36), dp(34)))
        controls.addView(
            valueView,
            LinearLayout.LayoutParams(dp(116), dp(34)).apply {
                leftMargin = dp(4)
                rightMargin = dp(4)
            }
        )
        controls.addView(next, LinearLayout.LayoutParams(dp(36), dp(34)))
        row.addView(controls)
        contentContainer.addView(row)
        addRowDivider()
    }

    private fun addSliderRow(
        label: String,
        min: Int,
        max: Int,
        step: Int,
        initial: Int,
        formatter: (Int) -> String,
        onChange: (Int) -> Unit
    ) {
        val snappedInit = snap(initial.coerceIn(min, max), min, step)
        val row = makeRowContainer()

        val labelView = TextView(context).apply {
            text = label
            textSize = 14f
            setTextColor(COLOR_TEXT)
        }
        row.addView(labelView, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.42f))

        val valueView = TextView(context).apply {
            text = formatter(snappedInit)
            textSize = 12f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.END or Gravity.CENTER_VERTICAL
            setTextColor(COLOR_TEXT)
            setPadding(dp(8), 0, 0, 0)
        }

        val steps = ((max - min) / step).coerceAtLeast(1)
        var lastValue = snappedInit
        val seek = SeekBar(context).apply {
            this.max = steps
            progress = ((snappedInit - min) / step).coerceIn(0, steps)
            isFocusable = true
            progressDrawable.setTint(COLOR_ACCENT)
            thumb?.setTint(COLOR_TEXT)
            setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
                override fun onProgressChanged(seekBar: SeekBar?, progress: Int, fromUser: Boolean) {
                    val value = (min + progress * step).coerceIn(min, max)
                    valueView.text = formatter(value)
                    if (fromUser && value != lastValue) {
                        lastValue = value
                        onChange(value)
                    }
                }
                override fun onStartTrackingTouch(seekBar: SeekBar?) = Unit
                override fun onStopTrackingTouch(seekBar: SeekBar?) = Unit
            })
        }

        row.addView(seek, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.44f))
        row.addView(valueView, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.14f))
        contentContainer.addView(row)
        addRowDivider()
    }

    private fun makeMiniStepButton(symbol: String, onClick: () -> Unit): TextView =
        TextView(context).apply {
            text = symbol
            textSize = 18f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            includeFontPadding = false
            setTextColor(COLOR_TEXT)
            background = buttonBg(COLOR_CONTROL_BG, strokeDp = 1)
            isClickable = true
            isFocusable = true
            setOnClickListener { onClick() }
        }

    private fun makeActionButton(label: String, accent: Boolean, onClick: () -> Unit): TextView =
        TextView(context).apply {
            text = label
            textSize = 13f
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setTextColor(COLOR_TEXT)
            background = buttonBg(if (accent) COLOR_ACCENT else COLOR_CONTROL_BG, strokeDp = 1)
            isClickable = true
            isFocusable = true
            setOnClickListener { onClick() }
        }

    private fun buttonBg(baseColor: Int, strokeDp: Int): StateListDrawable =
        StateListDrawable().apply {
            addState(
                intArrayOf(android.R.attr.state_pressed),
                box(COLOR_PRESSED, COLOR_ACCENT_BRIGHT, strokeDp = strokeDp, radiusDp = 4)
            )
            addState(
                intArrayOf(android.R.attr.state_focused),
                box(baseColor, COLOR_ACCENT_BRIGHT, strokeDp = 2, radiusDp = 4)
            )
            addState(
                intArrayOf(),
                box(baseColor, COLOR_BORDER, strokeDp = strokeDp, radiusDp = 4)
            )
        }

    private fun box(fill: Int, stroke: Int, strokeDp: Int, radiusDp: Int): GradientDrawable =
        GradientDrawable().apply {
            setColor(fill)
            cornerRadius = dp(radiusDp).toFloat()
            if (strokeDp > 0) setStroke(dp(strokeDp), stroke)
        }

    private fun snap(value: Int, min: Int, step: Int): Int {
        val offset = ((value - min).toFloat() / step).roundToInt()
        return min + offset * step
    }

    private fun dp(value: Int): Int =
        (value * context.resources.displayMetrics.density + 0.5f).toInt()

    private companion object {
        val TAB_NAMES = listOf("Graphics", "Controls", "Audio", "System")
        val AA_MODES = listOf("OFF", "FXAA", "SSAA")
        val ASPECT_MODES = listOf("4:3", "16:9", "FULLSCREEN")
        val CAMERA_MODES_FF1 = listOf("ORIGINAL", "TPS")
        val CAMERA_MODES_FF2 = listOf("ORIGINAL", "TPS", "FPS")
        val FRAMESKIP_MODES = listOf("OFF", "AUTO")
        val ANISO_VALUES = listOf(0, 2, 4, 8, 16)
        val ANISO_NAMES = listOf("OFF", "2x", "4x", "8x", "16x")
        val TOUCH_MODES = listOf("AUTO", "ALWAYS ON", "OFF")
        val TOUCH_STYLES = listOf("RETROPAD", "ICONS")
        val AUDIO_MODES = listOf("AUTO", "MONO", "STEREO")

        val COLOR_PANEL = Color.parseColor("#EE121319")
        val COLOR_HEADER = Color.parseColor("#FF181A22")
        val COLOR_TAB_BAR = Color.parseColor("#FF15171F")
        val COLOR_CONTROL_BG = Color.parseColor("#FF20232E")
        val COLOR_PRESSED = Color.parseColor("#FF2C3040")
        val COLOR_BORDER = Color.parseColor("#FF343848")
        val COLOR_ROW_DIVIDER = Color.parseColor("#1FFFFFFF")
        val COLOR_ACCENT = Color.parseColor("#FF9E1B24")
        val COLOR_ACCENT_BRIGHT = Color.parseColor("#FFD64B55")
        val COLOR_TEXT = Color.parseColor("#FFF2F4F8")
        val COLOR_MUTED = Color.parseColor("#FF9BA3B5")
    }
}
