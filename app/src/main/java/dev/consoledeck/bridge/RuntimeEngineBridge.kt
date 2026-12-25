package dev.consoledeck.bridge

enum class LayoutAction(val code: Int) {
    RESET(0),
    SMALLER(1),
    BIGGER(2),
    TOGGLE_HIDE(3),
    CANCEL(4),
    DONE(5)
}

data class EngineSettingsSnapshot(
    // Graphics
    val renderPercent: Int = 70,
    val aaMode: Int = 0,
    val anisoLevel: Int = 0,
    val upscalerEnabled: Boolean = false,
    val sharpness: Float = 0.5f,
    val fpsCap60: Boolean = false,
    val frameskipMode: Int = 0,
    val cameraMode: Int = 0,
    val aspectMode: Int = 2,
    val vsyncEnabled: Boolean = false,
    val fpsCounterEnabled: Boolean = false,
    val gamma: Float = 1.0f,
    // Controls
    val touchMode: Int = 0,
    val touchOpacity: Float = 0.65f,
    val touchStyle: Int = 0,
    val stickFloating: Boolean = false,
    val toggleRun: Boolean = false,
    val lookSensitivity: Float = 1.3f,
    val gyroEnabled: Boolean = false,
    val gyroSensitivity: Float = 1.2f,
    val rumbleEnabled: Boolean = true,
    // Audio
    val volume: Float = 1.0f,
    val outputMode: Int = 0,
    val muted: Boolean = false
)

data class ControlAtlasSlot(
    val slotId: Int,
    val width: Int,
    val height: Int,
    val rgba8Bytes: ByteArray
)

data class LayoutSelectionState(
    val label: String = "",
    val canHide: Boolean = false,
    val isHidden: Boolean = false
)

data class GamepadState(
    val buttonsMask: Int,
    val analog: ByteArray, // length 8
    val lx: Int,
    val ly: Int,
    val rx: Int,
    val ry: Int,
    val active: Boolean
)

/**
 * Clean-room abstraction over the isolated :game native runtime (SDL3/Vulkan).
 * Replaces scattered static native calls across UI classes.
 */
interface RuntimeEngineBridge {
    fun syncSettings(gameId: String): EngineSettingsSnapshot
    fun applySettings(snapshot: EngineSettingsSnapshot)
    fun resetSettings(): EngineSettingsSnapshot
    fun uploadControlAtlas(slots: List<ControlAtlasSlot>): Int
    fun setMenuOpen(open: Boolean)
    fun beginLayoutEdit()
    fun sendLayoutAction(action: LayoutAction): LayoutSelectionState
    fun pollLayoutState(): LayoutSelectionState
    fun submitGamepadState(pad: GamepadState)
    fun flushRuntimeState()
}
