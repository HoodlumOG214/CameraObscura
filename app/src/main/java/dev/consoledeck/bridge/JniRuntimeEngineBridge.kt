package dev.consoledeck.bridge

import com.datfooldive.ffcollection.ControlAtlasLoader
import com.datfooldive.ffcollection.GameActivity as NativeGameActivity
import com.datfooldive.ffcollection.LayoutBar
import com.datfooldive.ffcollection.SettingsMenu

class JniRuntimeEngineBridge : RuntimeEngineBridge {

    override fun syncSettings(gameId: String): EngineSettingsSnapshot {
        val s = SettingsMenu.nativeGetState()
        if (s == null || s.size < 25) return EngineSettingsSnapshot()
        val isFF2 = s[21] > 0.5f
        val maxCameraMode = if (isFF2) 2 else 1
        return EngineSettingsSnapshot(
            renderPercent = Math.round(s[0]),
            aaMode = Math.round(s[1]),
            anisoLevel = Math.round(s[2]),
            upscalerEnabled = s[3] > 0.5f,
            sharpness = s[4],
            fpsCap60 = s[5] > 0.5f,
            aspectMode = Math.round(s[6]).coerceIn(0, 2),
            vsyncEnabled = s[7] > 0.5f,
            fpsCounterEnabled = s[8] > 0.5f,
            gamma = s[9],
            touchMode = Math.round(s[10]),
            touchOpacity = s[11],
            stickFloating = s[12] > 0.5f,
            lookSensitivity = s[13],
            gyroEnabled = s[14] > 0.5f,
            gyroSensitivity = s[15],
            rumbleEnabled = s[16] > 0.5f,
            volume = s[17],
            outputMode = Math.round(s[18]),
            muted = s[19] > 0.5f,
            // s[20] is screenHeight, s[21] is isFF2
            cameraMode = Math.round(s[22]).coerceIn(0, maxCameraMode),
            frameskipMode = Math.round(s[23]).coerceIn(0, 1),
            toggleRun = s[24] > 0.5f,
            touchStyle = if (s.size > 25) Math.round(s[25]).coerceIn(0, 1) else 0
        )
    }

    override fun applySettings(snapshot: EngineSettingsSnapshot) {
        SettingsMenu.nativeApplySettings(
            snapshot.renderPercent, snapshot.aaMode, snapshot.anisoLevel, snapshot.upscalerEnabled,
            snapshot.sharpness, snapshot.fpsCap60, snapshot.frameskipMode, snapshot.cameraMode,
            snapshot.aspectMode, snapshot.vsyncEnabled, snapshot.fpsCounterEnabled, snapshot.gamma,
            snapshot.touchMode, snapshot.touchOpacity, snapshot.touchStyle, snapshot.stickFloating,
            snapshot.toggleRun, snapshot.lookSensitivity, snapshot.gyroEnabled, snapshot.gyroSensitivity,
            snapshot.rumbleEnabled, snapshot.volume, snapshot.outputMode, snapshot.muted
        )
    }

    override fun resetSettings(): EngineSettingsSnapshot {
        SettingsMenu.nativeResetSettings()
        return syncSettings("")
    }

    override fun uploadControlAtlas(slots: List<ControlAtlasSlot>): Int {
        var count = 0
        for (slot in slots) {
            ControlAtlasLoader.nativeUploadControlIcon(slot.slotId, slot.width, slot.height, slot.rgba8Bytes)
            count++
        }
        return count
    }

    override fun setMenuOpen(open: Boolean) = SettingsMenu.nativeSetOpen(open)
    override fun beginLayoutEdit() = SettingsMenu.nativeStartLayoutEdit()

    override fun sendLayoutAction(action: LayoutAction): LayoutSelectionState {
        LayoutBar.nativeAction(action.code)
        return pollLayoutState()
    }

    override fun pollLayoutState(): LayoutSelectionState {
        val raw = LayoutBar.nativeState()
        if (raw == null || raw.size < 3) return LayoutSelectionState()
        return LayoutSelectionState(
            label = raw[0],
            canHide = raw[1] == "1" || raw[1].equals("true", ignoreCase = true),
            isHidden = raw[2] == "1" || raw[2].equals("true", ignoreCase = true)
        )
    }

    override fun submitGamepadState(pad: GamepadState) {
        NativeGameActivity.nativeSetLoosePad(
            pad.buttonsMask, pad.analog, pad.lx, pad.ly, pad.rx, pad.ry, pad.active
        )
    }

    override fun flushRuntimeState() = NativeGameActivity.nativeFlushPgo()

    companion object {
        init {
            System.loadLibrary("c++_shared")
            System.loadLibrary("SDL3")
            System.loadLibrary("main")
        }
    }
}
