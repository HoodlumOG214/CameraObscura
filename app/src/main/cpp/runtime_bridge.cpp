#include <jni.h>
#include <android/log.h>
#include <mutex>
#include <vector>
#include <string>

#define LOG_TAG "ConsoleDeckNative"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)

namespace {
struct EngineState {
    // Graphics
    int renderPercent = 70;
    int aaMode = 0;
    int anisoLevel = 0;
    bool upscalerEnabled = false;
    float sharpness = 0.5f;
    bool fpsCap60 = false;
    int frameskipMode = 0;
    int cameraMode = 0;
    int aspectMode = 2;
    bool vsyncEnabled = false;
    bool fpsCounterEnabled = false;
    float gamma = 1.0f;
    // Controls
    int touchMode = 0;
    float touchOpacity = 0.65f;
    int touchStyle = 0;
    bool stickFloating = false;
    bool toggleRun = false;
    float lookSensitivity = 1.3f;
    bool gyroEnabled = false;
    float gyroSensitivity = 1.2f;
    bool rumbleEnabled = true;
    // Audio
    float volume = 1.0f;
    int outputMode = 0;
    bool muted = false;
    // UI / Layout editor state
    bool menuOpen = false;
    bool layoutEditing = false;
    std::string selectedControl = "None";
    bool selectedCanHide = false;
    bool selectedHidden = false;
};

std::mutex g_mutex;
EngineState g_state;
} // namespace

extern "C" {

JNIEXPORT jfloatArray JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeGetState(JNIEnv* env, jobject /* thiz */) {
    std::lock_guard<std::mutex> lock(g_mutex);
    const jfloat values[24] = {
        static_cast<jfloat>(g_state.renderPercent),
        static_cast<jfloat>(g_state.aaMode),
        static_cast<jfloat>(g_state.anisoLevel),
        g_state.upscalerEnabled ? 1.0f : 0.0f,
        g_state.sharpness,
        g_state.fpsCap60 ? 1.0f : 0.0f,
        static_cast<jfloat>(g_state.frameskipMode),
        static_cast<jfloat>(g_state.cameraMode),
        static_cast<jfloat>(g_state.aspectMode),
        g_state.vsyncEnabled ? 1.0f : 0.0f,
        g_state.fpsCounterEnabled ? 1.0f : 0.0f,
        g_state.gamma,
        static_cast<jfloat>(g_state.touchMode),
        g_state.touchOpacity,
        static_cast<jfloat>(g_state.touchStyle),
        g_state.stickFloating ? 1.0f : 0.0f,
        g_state.toggleRun ? 1.0f : 0.0f,
        g_state.lookSensitivity,
        g_state.gyroEnabled ? 1.0f : 0.0f,
        g_state.gyroSensitivity,
        g_state.rumbleEnabled ? 1.0f : 0.0f,
        g_state.volume,
        static_cast<jfloat>(g_state.outputMode),
        g_state.muted ? 1.0f : 0.0f
    };

    jfloatArray out = env->NewFloatArray(24);
    if (out != nullptr) {
        env->SetFloatArrayRegion(out, 0, 24, values);
    }
    return out;
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeApplySettings(
    JNIEnv* /* env */, jobject /* thiz */,
    jint renderPercent, jint aaMode, jint anisoLevel, jboolean upscalerEnabled, jfloat sharpness,
    jboolean fpsCap60, jint frameskipMode, jint cameraMode, jint aspectMode,
    jboolean vsyncEnabled, jboolean fpsCounterEnabled, jfloat gamma,
    jint touchMode, jfloat touchOpacity, jint touchStyle, jboolean stickFloating,
    jboolean toggleRun, jfloat lookSensitivity, jboolean gyroEnabled, jfloat gyroSensitivity,
    jboolean rumbleEnabled, jfloat volume, jint outputMode, jboolean muted
) {
    std::lock_guard<std::mutex> lock(g_mutex);
    g_state.renderPercent = renderPercent;
    g_state.aaMode = aaMode;
    g_state.anisoLevel = anisoLevel;
    g_state.upscalerEnabled = upscalerEnabled;
    g_state.sharpness = sharpness;
    g_state.fpsCap60 = fpsCap60;
    g_state.frameskipMode = frameskipMode;
    g_state.cameraMode = cameraMode;
    g_state.aspectMode = aspectMode;
    g_state.vsyncEnabled = vsyncEnabled;
    g_state.fpsCounterEnabled = fpsCounterEnabled;
    g_state.gamma = gamma;
    g_state.touchMode = touchMode;
    g_state.touchOpacity = touchOpacity;
    g_state.touchStyle = touchStyle;
    g_state.stickFloating = stickFloating;
    g_state.toggleRun = toggleRun;
    g_state.lookSensitivity = lookSensitivity;
    g_state.gyroEnabled = gyroEnabled;
    g_state.gyroSensitivity = gyroSensitivity;
    g_state.rumbleEnabled = rumbleEnabled;
    g_state.volume = volume;
    g_state.outputMode = outputMode;
    g_state.muted = muted;
    LOGI("Applied settings: render=%d%% fps60=%d vol=%.2f", renderPercent, fpsCap60, volume);
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeResetSettings(JNIEnv* /* env */, jobject /* thiz */) {
    std::lock_guard<std::mutex> lock(g_mutex);
    g_state = EngineState{};
    LOGI("Settings reset to defaults");
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeUploadControlIcon(
    JNIEnv* env, jobject /* thiz */,
    jint slotId, jint width, jint height, jbyteArray rgbaBytes
) {
    const jsize len = rgbaBytes ? env->GetArrayLength(rgbaBytes) : 0;
    LOGI("Uploaded control icon slot=%d (%dx%d, %d bytes)", slotId, width, height, len);
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeSetMenuOpen(JNIEnv* /* env */, jobject /* thiz */, jboolean open) {
    std::lock_guard<std::mutex> lock(g_mutex);
    g_state.menuOpen = open;
    LOGI("Menu open=%d", open);
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeStartLayoutEdit(JNIEnv* /* env */, jobject /* thiz */) {
    std::lock_guard<std::mutex> lock(g_mutex);
    g_state.layoutEditing = true;
    LOGI("Entered layout edit mode");
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeLayoutAction(JNIEnv* /* env */, jobject /* thiz */, jint actionCode) {
    std::lock_guard<std::mutex> lock(g_mutex);
    if (actionCode == 4 || actionCode == 5) { // CANCEL or DONE
        g_state.layoutEditing = false;
    }
    LOGI("Layout action=%d", actionCode);
}

JNIEXPORT jobjectArray JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeLayoutState(JNIEnv* env, jobject /* thiz */) {
    std::lock_guard<std::mutex> lock(g_mutex);
    jclass strClass = env->FindClass("java/lang/String");
    jobjectArray arr = env->NewObjectArray(3, strClass, nullptr);
    env->SetObjectArrayElement(arr, 0, env->NewStringUTF(g_state.selectedControl.c_str()));
    env->SetObjectArrayElement(arr, 1, env->NewStringUTF(g_state.selectedCanHide ? "true" : "false"));
    env->SetObjectArrayElement(arr, 2, env->NewStringUTF(g_state.selectedHidden ? "true" : "false"));
    return arr;
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeSubmitGamepad(
    JNIEnv* /* env */, jobject /* thiz */,
    jint buttonsMask, jbyteArray /* analog */, jint lx, jint ly, jint rx, jint ry, jboolean active
) {
    if (active) {
        LOGI("Gamepad mask=0x%x L=(%d,%d) R=(%d,%d)", buttonsMask, lx, ly, rx, ry);
    }
}

JNIEXPORT void JNICALL
Java_dev_consoledeck_bridge_JniRuntimeEngineBridge_nativeFlushRuntime(JNIEnv* /* env */, jobject /* thiz */) {
    LOGI("Flushed native runtime state");
}

} // extern "C"
