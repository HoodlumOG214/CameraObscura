package dev.consoledeck.bridge

class JniRuntimeEngineBridge : RuntimeEngineBridge {
    private external fun nativeGetState(): FloatArray
    private external fun nativeApplySettings(
        renderPercent: Int, aaMode: Int, anisoLevel: Int, upscalerEnabled: Boolean, sharpness: Float,
        fpsCap60: Boolean, frameskipMode: Int, cameraMode: Int, aspectMode: Int,
        vsyncEnabled: Boolean, fpsCounterEnabled: Boolean, gamma: Float,
        touchMode: Int, touchOpacity: Float, touchStyle: Int, stickFloating: Boolean,
        toggleRun: Boolean, lookSensitivity: Float, gyroEnabled: Boolean, gyroSensitivity: Float,
        rumbleEnabled: Boolean, volume: Float, outputMode: Int, muted: Boolean
    )
    private external fun nativeResetSettings()
    private external fun nativeUploadControlIcon(slotId: Int, width: Int, height: Int, rgbaBytes: ByteArray)
    private external fun nativeSetMenuOpen(open: Boolean)
    private external fun nativeStartLayoutEdit()
    private external fun nativeLayoutAction(actionCode: Int)
    private external fun nativeLayoutState(): Array<String>
    private external fun nativeSubmitGamepad(
        buttonsMask: Int, analog: ByteArray, lx: Int, ly: Int, rx: Int, ry: Int, active: Boolean
    )
    private external fun nativeFlushRuntime()

    override fun syncSettings(gameId: String): EngineSettingsSnapshot {
        val s = nativeGetState()
        if (s.size < 24) return EngineSettingsSnapshot()
        return EngineSettingsSnapshot(
            renderPercent = s[0].toInt(),
            aaMode = s[1].toInt(),
            anisoLevel = s[2].toInt(),
            upscalerEnabled = s[3] > 0.5f,
            sharpness = s[4],
            fpsCap60 = s[5] > 0.5f,
            frameskipMode = s[6].toInt(),
            cameraMode = s[7].toInt(),
            aspectMode = s[8].toInt(),
            vsyncEnabled = s[9] > 0.5f,
            fpsCounterEnabled = s[10] > 0.5f,
            gamma = s[11],
            touchMode = s[12].toInt(),
            touchOpacity = s[13],
            touchStyle = s[14].toInt(),
            stickFloating = s[15] > 0.5f,
            toggleRun = s[16] > 0.5f,
            lookSensitivity = s[17],
            gyroEnabled = s[18] > 0.5f,
            gyroSensitivity = s[19],
            rumbleEnabled = s[20] > 0.5f,
            volume = s[21],
            outputMode = s[22].toInt(),
            muted = s[23] > 0.5f
        )
    }

    override fun applySettings(snapshot: EngineSettingsSnapshot) {
        nativeApplySettings(
            snapshot.renderPercent, snapshot.aaMode, snapshot.anisoLevel, snapshot.upscalerEnabled,
            snapshot.sharpness, snapshot.fpsCap60, snapshot.frameskipMode, snapshot.cameraMode,
            snapshot.aspectMode, snapshot.vsyncEnabled, snapshot.fpsCounterEnabled, snapshot.gamma,
            snapshot.touchMode, snapshot.touchOpacity, snapshot.touchStyle, snapshot.stickFloating,
            snapshot.toggleRun, snapshot.lookSensitivity, snapshot.gyroEnabled, snapshot.gyroSensitivity,
            snapshot.rumbleEnabled, snapshot.volume, snapshot.outputMode, snapshot.muted
        )
    }

    override fun resetSettings(): EngineSettingsSnapshot {
        nativeResetSettings()
        return syncSettings("")
    }

    override fun uploadControlAtlas(slots: List<ControlAtlasSlot>): Int {
        var count = 0
        for (slot in slots) {
            nativeUploadControlIcon(slot.slotId, slot.width, slot.height, slot.rgba8Bytes)
            count++
        }
        return count
    }

    override fun setMenuOpen(open: Boolean) = nativeSetMenuOpen(open)
    override fun beginLayoutEdit() = nativeStartLayoutEdit()

    override fun sendLayoutAction(action: LayoutAction): LayoutSelectionState {
        nativeLayoutAction(action.code)
        return pollLayoutState()
    }

    override fun pollLayoutState(): LayoutSelectionState {
        val raw = nativeLayoutState()
        if (raw.size < 3) return LayoutSelectionState()
        return LayoutSelectionState(
            label = raw[0],
            canHide = raw[1].toBoolean(),
            isHidden = raw[2].toBoolean()
        )
    }

    override fun submitGamepadState(pad: GamepadState) {
        nativeSubmitGamepad(pad.buttonsMask, pad.analog, pad.lx, pad.ly, pad.rx, pad.ry, pad.active)
    }

    override fun flushRuntimeState() = nativeFlushRuntime()

    companion object {
        init {
            System.loadLibrary("consoledeck_runtime")
        }
    }
}
