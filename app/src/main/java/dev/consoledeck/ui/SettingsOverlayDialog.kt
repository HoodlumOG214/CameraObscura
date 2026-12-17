package dev.consoledeck.ui

import android.app.Dialog
import android.content.Context
import android.graphics.Color
import android.os.Bundle
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.SeekBar
import android.widget.Switch
import android.widget.TextView
import dev.consoledeck.bridge.EngineSettingsSnapshot
import dev.consoledeck.bridge.RuntimeEngineBridge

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
    private lateinit var contentContainer: LinearLayout
    private val tabButtons = mutableListOf<Button>()
    private var activeTab = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        bridge.setMenuOpen(true)

        val root = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#CC121418"))
            setPadding(48, 32, 48, 32)
        }

        // Top tab bar
        val tabBar = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        val tabNames = listOf("Graphics", "Controls", "Audio", "System")
        tabNames.forEachIndexed { index, title ->
            val btn = Button(context).apply {
                text = title
                setOnClickListener { selectTab(index) }
            }
            tabButtons.add(btn)
            tabBar.addView(btn, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        }
        root.addView(tabBar)

        // Scrollable tab content
        val scroll = ScrollView(context)
        contentContainer = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(16, 24, 16, 24)
        }
        scroll.addView(contentContainer)
        root.addView(scroll, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))

        // Bottom actions
        val footer = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.END
        }
        footer.addView(Button(context).apply {
            text = "Reset Defaults"
            setOnClickListener {
                snapshot = bridge.resetSettings()
                onPersist(snapshot)
                selectTab(activeTab)
            }
        })
        footer.addView(Button(context).apply {
            text = "Close"
            setOnClickListener { dismiss() }
        })
        root.addView(footer)

        setContentView(root)
        selectTab(0)
    }

    override fun onStop() {
        bridge.setMenuOpen(false)
        super.onStop()
    }

    private fun selectTab(index: Int) {
        activeTab = index
        tabButtons.forEachIndexed { i, btn ->
            btn.alpha = if (i == index) 1.0f else 0.55f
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
        addSlider("Render Scale (%)", 25, 150, snapshot.renderPercent) { value ->
            update { copy(renderPercent = value) }
        }
        addSwitch("60 FPS Cap", snapshot.fpsCap60) { checked ->
            update { copy(fpsCap60 = checked) }
        }
        addSlider("Camera Mode (0-2)", 0, 2, snapshot.cameraMode) { value ->
            update { copy(cameraMode = value) }
        }
        addSwitch("Upscaler", snapshot.upscalerEnabled) { checked ->
            update { copy(upscalerEnabled = checked) }
        }
        addSwitch("VSync", snapshot.vsyncEnabled) { checked ->
            update { copy(vsyncEnabled = checked) }
        }
        addSwitch("FPS Counter", snapshot.fpsCounterEnabled) { checked ->
            update { copy(fpsCounterEnabled = checked) }
        }
        addSlider("Gamma (x10)", 7, 15, (snapshot.gamma * 10).toInt()) { value ->
            update { copy(gamma = value / 10f) }
        }
    }

    private fun buildControlsTab() {
        addSlider("Touch Opacity (%)", 15, 100, (snapshot.touchOpacity * 100).toInt()) { value ->
            update { copy(touchOpacity = value / 100f) }
        }
        addSwitch("Floating Stick", snapshot.stickFloating) { checked ->
            update { copy(stickFloating = checked) }
        }
        addSwitch("Toggle Run", snapshot.toggleRun) { checked ->
            update { copy(toggleRun = checked) }
        }
        addSlider("Look Sensitivity (x10)", 5, 30, (snapshot.lookSensitivity * 10).toInt()) { value ->
            update { copy(lookSensitivity = value / 10f) }
        }
        addSwitch("Gyroscope Aim", snapshot.gyroEnabled) { checked ->
            update { copy(gyroEnabled = checked) }
        }
        addSlider("Gyro Sensitivity (x10)", 5, 30, (snapshot.gyroSensitivity * 10).toInt()) { value ->
            update { copy(gyroSensitivity = value / 10f) }
        }
        addSwitch("Rumble", snapshot.rumbleEnabled) { checked ->
            update { copy(rumbleEnabled = checked) }
        }
        contentContainer.addView(Button(context).apply {
            text = "Edit Touch Layout"
            setOnClickListener {
                dismiss()
                onStartLayoutEdit()
            }
        })
    }

    private fun buildAudioTab() {
        addSlider("Volume (%)", 0, 100, (snapshot.volume * 100).toInt()) { value ->
            update { copy(volume = value / 100f) }
        }
        addSwitch("Mute Audio", snapshot.muted) { checked ->
            update { copy(muted = checked) }
        }
    }

    private fun buildSystemTab() {
        contentContainer.addView(Button(context).apply {
            text = "Export Saves (ZIP)"
            setOnClickListener { onExportSaves() }
        })
        contentContainer.addView(Button(context).apply {
            text = "Import Saves (ZIP)"
            setOnClickListener { onImportSaves() }
        })
        contentContainer.addView(Button(context).apply {
            text = "Exit Game"
            setOnClickListener {
                dismiss()
                onExitGame()
            }
        })
    }

    private fun update(transform: EngineSettingsSnapshot.() -> EngineSettingsSnapshot) {
        snapshot = snapshot.transform()
        bridge.applySettings(snapshot)
        onPersist(snapshot)
    }

    private fun addSwitch(label: String, initial: Boolean, onChange: (Boolean) -> Unit) {
        val sw = Switch(context).apply {
            text = label
            isChecked = initial
            setTextColor(Color.WHITE)
            setPadding(0, 16, 0, 16)
            setOnCheckedChangeListener { _, isChecked -> onChange(isChecked) }
        }
        contentContainer.addView(sw)
    }

    private fun addSlider(label: String, min: Int, max: Int, initial: Int, onChange: (Int) -> Unit) {
        val title = TextView(context).apply {
            text = "$label: $initial"
            setTextColor(Color.WHITE)
            setPadding(0, 16, 0, 4)
        }
        val seek = SeekBar(context).apply {
            this.max = (max - min).coerceAtLeast(1)
            progress = (initial - min).coerceIn(0, this.max)
            setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
                override fun onProgressChanged(seekBar: SeekBar?, p: Int, fromUser: Boolean) {
                    val value = min + p
                    title.text = "$label: $value"
                    if (fromUser) onChange(value)
                }
                override fun onStartTrackingTouch(seekBar: SeekBar?) {}
                override fun onStopTrackingTouch(seekBar: SeekBar?) {}
            })
        }
        contentContainer.addView(title)
        contentContainer.addView(seek)
    }
}
