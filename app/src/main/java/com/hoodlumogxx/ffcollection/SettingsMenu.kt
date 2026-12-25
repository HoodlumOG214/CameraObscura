package com.hoodlumogxx.ffcollection

object SettingsMenu {
    @JvmStatic
    external fun nativeApplySettings(
        renderPercent: Int, aaMode: Int, anisoLevel: Int, upscalerEnabled: Boolean, sharpness: Float,
        fpsCap60: Boolean, frameskipMode: Int, cameraMode: Int, aspectMode: Int,
        vsyncEnabled: Boolean, fpsCounterEnabled: Boolean, gamma: Float,
        touchMode: Int, touchOpacity: Float, touchStyle: Int, stickFloating: Boolean,
        toggleRun: Boolean, lookSensitivity: Float, gyroEnabled: Boolean, gyroSensitivity: Float,
        rumbleEnabled: Boolean, volume: Float, outputMode: Int, muted: Boolean
    )

    @JvmStatic
    external fun nativeGetState(): FloatArray

    @JvmStatic
    external fun nativeResetSettings()

    @JvmStatic
    external fun nativeSetOpen(open: Boolean)

    @JvmStatic
    external fun nativeStartLayoutEdit()
}
