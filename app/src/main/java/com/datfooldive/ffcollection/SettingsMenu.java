package com.datfooldive.ffcollection;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class SettingsMenu extends FrameLayout {
    static final int ACCENT = -7464156;
    static final int BG_PANEL = -300937196;
    static final int BG_SCRIM = -1207959552;
    static final int BORDER = -12961212;
    static final int BTN_BG = -14737626;
    static final int BTN_PRESSED = -13290176;
    static final int TEXT_MUTED = -5987152;
    static final int TEXT_PRIMARY = -855307;
    private int activeTab;
    private final GameActivity activity;
    private int aniso;
    private int antiAliasing;
    private int aspectMode;
    private int audioOutput;
    private int cameraMode;
    private final LinearLayout contentBox;
    private boolean fps60;
    private boolean fpsCounter;
    private int frameskip;
    private float gamma;
    private boolean gyroEnabled;
    private float gyroSens;
    private boolean isFF2;
    private float lookSens;
    private boolean mute;
    private boolean open;
    private int renderPercent;
    private boolean rumble;
    private int screenHeight;
    private float sharpness;
    private boolean stickFloating;
    private final LinearLayout tabBar;
    private final TextView[] tabButtons;
    private final TextView titleView;
    private boolean toggleRun;
    private int touchMode;
    private float touchOpacity;
    private int touchStyle;
    private boolean upscaler;
    private float volume;
    private boolean vsync;
    private static final String[] AA_MODES = {"OFF", "FXAA", "SSAA"};
    private static final String[] ASPECT_MODES = {"4:3", "16:9", "FULLSCREEN"};
    private static final String[] CAMERA_MODES_FF1 = {"ORIGINAL", "TPS"};
    private static final String[] CAMERA_MODES_FF2 = {"ORIGINAL", "TPS", "FPS"};
    private static final String[] FRAMESKIP_MODES = {"OFF", "AUTO"};
    private static final int[] ANISO_VALUES = {0, 2, 4, 8, 16};
    private static final String[] ANISO_NAMES = {"OFF", "2x", "4x", "8x", "16x"};
    private static final String[] TOUCH_MODES = {"AUTO", "ALWAYS ON", "OFF"};
    private static final String[] TOUCH_STYLES = {"RETROPAD", "ICONS"};
    private static final String[] AUDIO_MODES = {"AUTO", "MONO", "STEREO"};

    /* JADX INFO: Access modifiers changed from: private */
    interface IntConsumer {
        void accept(int i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface IntFormatter {
        String format(int i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface StepConsumer {
        void step(int i);
    }

    public static native void nativeApplySettings(int i, int i2, int i3, boolean z, float f, boolean z2, int i4, int i5, int i6, boolean z3, boolean z4, float f2, int i7, float f3, int i8, boolean z5, boolean z6, float f4, boolean z7, float f5, boolean z8, float f6, int i9, boolean z9);

    public static native float[] nativeGetState();

    public static native void nativeResetSettings();

    public static native void nativeSetOpen(boolean z);

    public static native void nativeStartLayoutEdit();

    SettingsMenu(GameActivity gameActivity) {
        super(gameActivity);
        this.tabButtons = new TextView[4];
        this.activeTab = 0;
        this.renderPercent = 70;
        this.antiAliasing = 0;
        this.aniso = 0;
        this.upscaler = false;
        this.sharpness = 0.5f;
        this.fps60 = false;
        this.frameskip = 0;
        this.cameraMode = 0;
        this.aspectMode = 2;
        this.vsync = false;
        this.fpsCounter = false;
        this.gamma = 1.0f;
        this.touchMode = 0;
        this.touchOpacity = 0.65f;
        this.touchStyle = 0;
        this.stickFloating = false;
        this.toggleRun = false;
        this.lookSens = 1.3f;
        this.gyroEnabled = false;
        this.gyroSens = 1.2f;
        this.rumble = true;
        this.volume = 1.0f;
        this.audioOutput = 0;
        this.mute = false;
        this.screenHeight = 1080;
        this.isFF2 = false;
        this.activity = gameActivity;
        setVisibility(8);
        setBackgroundColor(BG_SCRIM);
        setClickable(true);
        setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$new$0(view);
            }
        });
        LinearLayout linearLayout = new LinearLayout(gameActivity);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(box(BG_PANEL, BORDER));
        linearLayout.setClickable(true);
        LinearLayout linearLayout2 = new LinearLayout(gameActivity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(16.0f), dp(12.0f), dp(12.0f), dp(12.0f));
        linearLayout2.setBackgroundColor(-15329764);
        TextView textViewMakeText = makeText("Settings", 17.0f, TEXT_PRIMARY, true);
        this.titleView = textViewMakeText;
        linearLayout2.addView(textViewMakeText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(makeActionButton("RESUME", true, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$new$1(view);
            }
        }), new LinearLayout.LayoutParams(dp(92.0f), dp(34.0f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = new LinearLayout(gameActivity);
        this.tabBar = linearLayout3;
        linearLayout3.setOrientation(0);
        linearLayout3.setBackgroundColor(-15461350);
        String[] strArr = {"Graphics", "Controls", "Audio", "System"};
        final int i = 0;
        for (int i2 = 4; i < i2; i2 = 4) {
            TextView textViewMakeText2 = makeText(strArr[i], 13.0f, TEXT_MUTED, true);
            textViewMakeText2.setGravity(17);
            textViewMakeText2.setPadding(dp(8.0f), dp(10.0f), dp(8.0f), dp(10.0f));
            textViewMakeText2.setClickable(true);
            textViewMakeText2.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda17
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$new$2(i, view);
                }
            });
            this.tabButtons[i] = textViewMakeText2;
            this.tabBar.addView(textViewMakeText2, new LinearLayout.LayoutParams(0, -2, 1.0f));
            i++;
        }
        linearLayout.addView(this.tabBar, new LinearLayout.LayoutParams(-1, -2));
        ScrollView scrollView = new ScrollView(gameActivity);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout4 = new LinearLayout(gameActivity);
        this.contentBox = linearLayout4;
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(dp(16.0f), dp(12.0f), dp(16.0f), dp(16.0f));
        scrollView.addView(linearLayout4, new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(dp(490.0f), -1);
        layoutParams.gravity = 17;
        layoutParams.topMargin = dp(16.0f);
        layoutParams.bottomMargin = dp(16.0f);
        addView(linearLayout, layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0(View view) {
        closeMenu();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$1(View view) {
        closeMenu();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$2(int i, View view) {
        this.activeTab = i;
        rebuildContent();
    }

    boolean isOpen() {
        return this.open;
    }

    void openMenu() {
        syncFromNative();
        this.open = true;
        nativeSetOpen(true);
        setVisibility(0);
        bringToFront();
        rebuildContent();
    }

    void closeMenu() {
        this.open = false;
        nativeSetOpen(false);
        setVisibility(8);
    }

    void toggleMenu() {
        if (this.open) {
            closeMenu();
        } else {
            openMenu();
        }
    }

    private void syncFromNative() {
        float[] fArrNativeGetState = nativeGetState();
        if (fArrNativeGetState == null || fArrNativeGetState.length < 25) {
            return;
        }
        this.renderPercent = Math.round(fArrNativeGetState[0]);
        this.antiAliasing = Math.round(fArrNativeGetState[1]);
        this.aniso = Math.round(fArrNativeGetState[2]);
        this.upscaler = fArrNativeGetState[3] > 0.5f;
        this.sharpness = fArrNativeGetState[4];
        this.fps60 = fArrNativeGetState[5] > 0.5f;
        this.aspectMode = Math.max(0, Math.min(2, Math.round(fArrNativeGetState[6])));
        this.vsync = fArrNativeGetState[7] > 0.5f;
        this.fpsCounter = fArrNativeGetState[8] > 0.5f;
        this.gamma = fArrNativeGetState[9];
        this.touchMode = Math.round(fArrNativeGetState[10]);
        this.touchOpacity = fArrNativeGetState[11];
        this.stickFloating = fArrNativeGetState[12] > 0.5f;
        this.lookSens = fArrNativeGetState[13];
        this.gyroEnabled = fArrNativeGetState[14] > 0.5f;
        this.gyroSens = fArrNativeGetState[15];
        this.rumble = fArrNativeGetState[16] > 0.5f;
        this.volume = fArrNativeGetState[17];
        this.audioOutput = Math.round(fArrNativeGetState[18]);
        this.mute = fArrNativeGetState[19] > 0.5f;
        this.screenHeight = Math.max(480, Math.round(fArrNativeGetState[20]));
        boolean z = fArrNativeGetState[21] > 0.5f;
        this.isFF2 = z;
        this.cameraMode = Math.max(0, Math.min(z ? 2 : 1, Math.round(fArrNativeGetState[22])));
        this.frameskip = Math.max(0, Math.min(1, Math.round(fArrNativeGetState[23])));
        this.toggleRun = fArrNativeGetState[24] > 0.5f;
        this.touchStyle = fArrNativeGetState.length > 25 ? Math.max(0, Math.min(1, Math.round(fArrNativeGetState[25]))) : 0;
        this.titleView.setText(this.isFF2 ? "Fatal Frame II" : "Fatal Frame");
    }

    private void pushToNative() {
        nativeApplySettings(this.renderPercent, this.antiAliasing, this.aniso, this.upscaler, this.sharpness, this.fps60, this.frameskip, this.cameraMode, this.aspectMode, this.vsync, this.fpsCounter, this.gamma, this.touchMode, this.touchOpacity, this.touchStyle, this.stickFloating, this.toggleRun, this.lookSens, this.gyroEnabled, this.gyroSens, this.rumble, this.volume, this.audioOutput, this.mute);
    }

    private void rebuildContent() {
        int i = 0;
        while (true) {
            TextView[] textViewArr = this.tabButtons;
            if (i >= textViewArr.length) {
                break;
            }
            boolean z = i == this.activeTab;
            textViewArr[i].setTextColor(z ? TEXT_PRIMARY : TEXT_MUTED);
            this.tabButtons[i].setBackgroundColor(z ? ACCENT : 0);
            i++;
        }
        this.contentBox.removeAllViews();
        int i2 = this.activeTab;
        if (i2 == 0) {
            buildGraphicsTab();
            return;
        }
        if (i2 == 1) {
            buildControlsTab();
        } else if (i2 == 2) {
            buildAudioTab();
        } else {
            buildSystemTab();
        }
    }

    private void buildGraphicsTab() {
        addSliderRow("Resolution", 25, 150, 5, this.renderPercent, new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda42
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i) {
                return SettingsMenu.lambda$buildGraphicsTab$3(i);
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda5
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i) {
                this.f$0.lambda$buildGraphicsTab$4(i);
            }
        });
        addStepperRow("Anti-Aliasing", AA_MODES[Math.max(0, Math.min(2, this.antiAliasing))], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda6
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i) {
                this.f$0.lambda$buildGraphicsTab$5(i);
            }
        });
        final int i = 0;
        while (true) {
            int[] iArr = ANISO_VALUES;
            if (i >= iArr.length) {
                i = 0;
                break;
            } else if (iArr[i] == this.aniso) {
                break;
            } else {
                i++;
            }
        }
        addStepperRow("Anisotropic", ANISO_NAMES[i], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda7
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i2) {
                this.f$0.lambda$buildGraphicsTab$6(i, i2);
            }
        });
        addToggleRow("Upscaler", this.upscaler, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildGraphicsTab$7();
            }
        });
        addSliderRow("Sharpness", 0, 100, 5, Math.round(this.sharpness * 100.0f), new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda9
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i2) {
                return SettingsMenu.lambda$buildGraphicsTab$8(i2);
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda10
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i2) {
                this.f$0.lambda$buildGraphicsTab$9(i2);
            }
        });
        final String[] strArr = this.isFF2 ? CAMERA_MODES_FF2 : CAMERA_MODES_FF1;
        final int iMax = Math.max(0, Math.min(strArr.length - 1, this.cameraMode));
        addStepperRow("Camera Mode", strArr[iMax], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda12
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i2) {
                this.f$0.lambda$buildGraphicsTab$10(iMax, strArr, i2);
            }
        });
        addStepperRow("Aspect Ratio", ASPECT_MODES[Math.max(0, Math.min(2, this.aspectMode))], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda13
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i2) {
                this.f$0.lambda$buildGraphicsTab$11(i2);
            }
        });
        if (this.isFF2) {
            addToggleRow("60 FPS", this.fps60, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$buildGraphicsTab$12();
                }
            });
        }
        addStepperRow("Frameskip", FRAMESKIP_MODES[Math.max(0, Math.min(1, this.frameskip))], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda43
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i2) {
                this.f$0.lambda$buildGraphicsTab$13(i2);
            }
        });
        addToggleRow("VSync", this.vsync, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildGraphicsTab$14();
            }
        });
        addToggleRow("FPS Counter", this.fpsCounter, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildGraphicsTab$15();
            }
        });
        addSliderRow("Brightness", 70, 150, 5, Math.round(this.gamma * 100.0f), new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda3
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i2) {
                return String.format(Locale.US, "%.2fx", Float.valueOf(i2 / 100.0f));
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda4
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i2) {
                this.f$0.lambda$buildGraphicsTab$17(i2);
            }
        });
    }

    static /* synthetic */ String lambda$buildGraphicsTab$3(int i) {
        return i + "%";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$4(int i) {
        this.renderPercent = i;
        pushToNative();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$5(int i) {
        int i2 = this.antiAliasing + i;
        String[] strArr = AA_MODES;
        this.antiAliasing = (i2 + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$6(int i, int i2) {
        int i3 = i + i2;
        int[] iArr = ANISO_VALUES;
        this.aniso = iArr[(i3 + iArr.length) % iArr.length];
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$7() {
        this.upscaler = !this.upscaler;
        pushToNative();
        rebuildContent();
    }

    static /* synthetic */ String lambda$buildGraphicsTab$8(int i) {
        return i + "%";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$9(int i) {
        this.sharpness = i / 100.0f;
        pushToNative();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$10(int i, String[] strArr, int i2) {
        this.cameraMode = ((i + i2) + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$11(int i) {
        int i2 = this.aspectMode + i;
        String[] strArr = ASPECT_MODES;
        this.aspectMode = (i2 + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$12() {
        this.fps60 = !this.fps60;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$13(int i) {
        int i2 = this.frameskip + i;
        String[] strArr = FRAMESKIP_MODES;
        this.frameskip = (i2 + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$14() {
        this.vsync = !this.vsync;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$15() {
        this.fpsCounter = !this.fpsCounter;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildGraphicsTab$17(int i) {
        this.gamma = i / 100.0f;
        pushToNative();
    }

    private void buildControlsTab() {
        TextView textViewMakeActionButton = makeActionButton("EDIT LAYOUT", true, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildControlsTab$18(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(40.0f));
        layoutParams.bottomMargin = dp(12.0f);
        this.contentBox.addView(textViewMakeActionButton, layoutParams);
        addStepperRow("Touch", TOUCH_MODES[Math.max(0, Math.min(2, this.touchMode))], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda24
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i) {
                this.f$0.lambda$buildControlsTab$19(i);
            }
        });
        addStepperRow("Button Style", TOUCH_STYLES[Math.max(0, Math.min(1, this.touchStyle))], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda25
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i) {
                this.f$0.lambda$buildControlsTab$20(i);
            }
        });
        addSliderRow("Opacity", 15, 100, 5, Math.round(this.touchOpacity * 100.0f), new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda26
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i) {
                return SettingsMenu.lambda$buildControlsTab$21(i);
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda27
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i) {
                this.f$0.lambda$buildControlsTab$22(i);
            }
        });
        addStepperRow("Left Stick", this.stickFloating ? "FLOATING" : "FIXED", new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda28
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i) {
                this.f$0.lambda$buildControlsTab$23(i);
            }
        });
        addToggleRow("Toggle Run", this.toggleRun, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildControlsTab$24();
            }
        });
        addSliderRow("Look Sensitivity", 50, 300, 5, Math.round(this.lookSens * 100.0f), new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda30
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i) {
                return String.format(Locale.US, "%.2fx", Float.valueOf(i / 100.0f));
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda31
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i) {
                this.f$0.lambda$buildControlsTab$26(i);
            }
        });
        addToggleRow("Gyro Aim", this.gyroEnabled, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildControlsTab$27();
            }
        });
        addSliderRow("Gyro Sensitivity", 50, 300, 5, Math.round(this.gyroSens * 100.0f), new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda20
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i) {
                return String.format(Locale.US, "%.2fx", Float.valueOf(i / 100.0f));
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda21
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i) {
                this.f$0.lambda$buildControlsTab$29(i);
            }
        });
        addToggleRow("Rumble", this.rumble, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildControlsTab$30();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$18(View view) {
        closeMenu();
        nativeStartLayoutEdit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$19(int i) {
        int i2 = this.touchMode + i;
        String[] strArr = TOUCH_MODES;
        this.touchMode = (i2 + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$20(int i) {
        int i2 = this.touchStyle + i;
        String[] strArr = TOUCH_STYLES;
        this.touchStyle = (i2 + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    static /* synthetic */ String lambda$buildControlsTab$21(int i) {
        return i + "%";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$22(int i) {
        this.touchOpacity = i / 100.0f;
        pushToNative();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$23(int i) {
        this.stickFloating = !this.stickFloating;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$24() {
        this.toggleRun = !this.toggleRun;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$26(int i) {
        this.lookSens = i / 100.0f;
        pushToNative();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$27() {
        this.gyroEnabled = !this.gyroEnabled;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$29(int i) {
        this.gyroSens = i / 100.0f;
        pushToNative();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlsTab$30() {
        this.rumble = !this.rumble;
        pushToNative();
        rebuildContent();
    }

    private void buildAudioTab() {
        addSliderRow("Volume", 0, 100, 5, Math.round(this.volume * 100.0f), new IntFormatter() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda33
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntFormatter
            public final String format(int i) {
                return SettingsMenu.lambda$buildAudioTab$31(i);
            }
        }, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda38
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i) {
                this.f$0.lambda$buildAudioTab$32(i);
            }
        });
        addStepperRow("Output", AUDIO_MODES[Math.max(0, Math.min(2, this.audioOutput))], new StepConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda39
            @Override // com.datfooldive.ffcollection.SettingsMenu.StepConsumer
            public final void step(int i) {
                this.f$0.lambda$buildAudioTab$33(i);
            }
        });
        addToggleRow("Mute", this.mute, new Runnable() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildAudioTab$34();
            }
        });
    }

    static /* synthetic */ String lambda$buildAudioTab$31(int i) {
        return i + "%";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildAudioTab$32(int i) {
        this.volume = i / 100.0f;
        pushToNative();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildAudioTab$33(int i) {
        int i2 = this.audioOutput + i;
        String[] strArr = AUDIO_MODES;
        this.audioOutput = (i2 + strArr.length) % strArr.length;
        pushToNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildAudioTab$34() {
        this.mute = !this.mute;
        pushToNative();
        rebuildContent();
    }

    private void buildSystemTab() {
        TextView textViewMakeActionButton = makeActionButton("BACK TO LAUNCHER", true, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildSystemTab$35(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(42.0f));
        layoutParams.bottomMargin = dp(10.0f);
        this.contentBox.addView(textViewMakeActionButton, layoutParams);
        TextView textViewMakeActionButton2 = makeActionButton("RESET SETTINGS", false, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildSystemTab$36(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(40.0f));
        layoutParams2.bottomMargin = dp(18.0f);
        this.contentBox.addView(textViewMakeActionButton2, layoutParams2);
        TextView textViewMakeText = makeText("Savedata", 13.0f, TEXT_MUTED, true);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.bottomMargin = dp(8.0f);
        this.contentBox.addView(textViewMakeText, layoutParams3);
        TextView textViewMakeActionButton3 = makeActionButton("EXPORT SAVEDATA", false, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildSystemTab$37(view);
            }
        });
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, dp(40.0f));
        layoutParams4.bottomMargin = dp(10.0f);
        this.contentBox.addView(textViewMakeActionButton3, layoutParams4);
        this.contentBox.addView(makeActionButton("IMPORT SAVEDATA", false, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildSystemTab$39(view);
            }
        }), new LinearLayout.LayoutParams(-1, dp(40.0f)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildSystemTab$35(View view) {
        closeMenu();
        this.activity.exitToLauncher();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildSystemTab$36(View view) {
        nativeResetSettings();
        syncFromNative();
        rebuildContent();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildSystemTab$37(View view) {
        this.activity.exportSaves();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildSystemTab$39(View view) {
        new AlertDialog.Builder(this.activity, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Import savedata?").setMessage("This replaces the current savedata of " + ((Object) this.titleView.getText()) + " (a backup is kept as backup_before_import.zip) and returns to the launcher.").setPositiveButton("IMPORT", new DialogInterface.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$buildSystemTab$38(dialogInterface, i);
            }
        }).setNegativeButton("CANCEL", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildSystemTab$38(DialogInterface dialogInterface, int i) {
        this.activity.importSaves();
    }

    private void addToggleRow(String str, boolean z, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(6.0f), 0, dp(6.0f));
        linearLayout.addView(makeText(str, 14.0f, TEXT_PRIMARY, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(makeActionButton(z ? "ON" : "OFF", z, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        }), new LinearLayout.LayoutParams(dp(104.0f), dp(34.0f)));
        this.contentBox.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
    }

    private void addStepperRow(String str, String str2, final StepConsumer stepConsumer) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(6.0f), 0, dp(6.0f));
        linearLayout.addView(makeText(str, 14.0f, TEXT_PRIMARY, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewMakeActionButton = makeActionButton("‹", false, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                stepConsumer.step(-1);
            }
        });
        textViewMakeActionButton.setTextSize(2, 16.0f);
        TextView textViewMakeText = makeText(str2, 12.0f, TEXT_PRIMARY, true);
        textViewMakeText.setGravity(17);
        textViewMakeText.setBackground(box(-15263970, BORDER));
        TextView textViewMakeActionButton2 = makeActionButton("›", false, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                stepConsumer.step(1);
            }
        });
        textViewMakeActionButton2.setTextSize(2, 16.0f);
        linearLayout.addView(textViewMakeActionButton, new LinearLayout.LayoutParams(dp(34.0f), dp(34.0f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(96.0f), dp(34.0f));
        layoutParams.leftMargin = dp(2.0f);
        layoutParams.rightMargin = dp(2.0f);
        linearLayout.addView(textViewMakeText, layoutParams);
        linearLayout.addView(textViewMakeActionButton2, new LinearLayout.LayoutParams(dp(34.0f), dp(34.0f)));
        this.contentBox.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
    }

    private void addSliderRow(String str, int i, int i2, int i3, int i4, final IntFormatter intFormatter, final IntConsumer intConsumer) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, dp(7.0f), 0, dp(7.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(0);
        linearLayout2.addView(makeText(str, 14.0f, TEXT_PRIMARY, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textViewMakeText = makeText(intFormatter.format(i4), 13.0f, TEXT_PRIMARY, true);
        linearLayout2.addView(textViewMakeText);
        linearLayout.addView(linearLayout2);
        FlatSlider flatSlider = new FlatSlider(this.activity, i, i2, i3, i4, new IntConsumer() { // from class: com.datfooldive.ffcollection.SettingsMenu$$ExternalSyntheticLambda41
            @Override // com.datfooldive.ffcollection.SettingsMenu.IntConsumer
            public final void accept(int i5) {
                SettingsMenu.lambda$addSliderRow$43(textViewMakeText, intFormatter, intConsumer, i5);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(34.0f));
        layoutParams.topMargin = dp(2.0f);
        linearLayout.addView(flatSlider, layoutParams);
        this.contentBox.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
    }

    static /* synthetic */ void lambda$addSliderRow$43(TextView textView, IntFormatter intFormatter, IntConsumer intConsumer, int i) {
        textView.setText(intFormatter.format(i));
        intConsumer.accept(i);
    }

    private final class FlatSlider extends View {
        private boolean dragging;
        private final Paint fillPaint;
        private final IntConsumer listener;
        private final int max;
        private final int min;
        private final int stepSize;
        private final Paint thumbPaint;
        private final Paint thumbStroke;
        private final Paint trackPaint;
        private int value;

        FlatSlider(Context context, int i, int i2, int i3, int i4, IntConsumer intConsumer) {
            super(context);
            Paint paint = new Paint(1);
            this.trackPaint = paint;
            Paint paint2 = new Paint(1);
            this.fillPaint = paint2;
            Paint paint3 = new Paint(1);
            this.thumbPaint = paint3;
            Paint paint4 = new Paint(1);
            this.thumbStroke = paint4;
            this.min = i;
            this.max = i2;
            this.stepSize = Math.max(1, i3);
            this.value = Math.max(i, Math.min(i2, i4));
            this.listener = intConsumer;
            paint.setColor(-13948107);
            paint2.setColor(-5038035);
            paint3.setColor(-657928);
            paint4.setStyle(Paint.Style.STROKE);
            paint4.setStrokeWidth(SettingsMenu.this.dp(1.5f));
            paint4.setColor(SettingsMenu.ACCENT);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            SettingsMenu settingsMenu;
            SettingsMenu settingsMenu2;
            float f;
            float width = getWidth();
            float height = getHeight();
            float f2 = 8.0f;
            float fDp = SettingsMenu.this.dp(8.0f);
            float fMax = Math.max(1.0f, width - (2.0f * fDp));
            float f3 = height * 0.5f;
            float fDp2 = SettingsMenu.this.dp(4.0f);
            int i = this.max;
            int i2 = this.min;
            float f4 = fDp + ((i > i2 ? (this.value - i2) / (i - i2) : 0.0f) * fMax);
            float f5 = fDp2 * 0.5f;
            float f6 = f3 - f5;
            float f7 = f3 + f5;
            canvas.drawRect(fDp, f6, fDp + fMax, f7, this.trackPaint);
            canvas.drawRect(fDp, f6, f4, f7, this.fillPaint);
            if (this.dragging) {
                settingsMenu = SettingsMenu.this;
                f2 = 10.0f;
            } else {
                settingsMenu = SettingsMenu.this;
            }
            float fDp3 = settingsMenu.dp(f2);
            if (this.dragging) {
                settingsMenu2 = SettingsMenu.this;
                f = 22.0f;
            } else {
                settingsMenu2 = SettingsMenu.this;
                f = 18.0f;
            }
            float f8 = fDp3 * 0.5f;
            float f9 = f4 - f8;
            float fDp4 = settingsMenu2.dp(f) * 0.5f;
            float f10 = f3 - fDp4;
            float f11 = f4 + f8;
            float f12 = f3 + fDp4;
            canvas.drawRect(f9, f10, f11, f12, this.thumbPaint);
            if (this.dragging) {
                canvas.drawRect(f9, f10, f11, f12, this.thumbStroke);
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                getParent().requestDisallowInterceptTouchEvent(true);
                this.dragging = true;
                updateFromX(motionEvent.getX());
                invalidate();
                return true;
            }
            if (actionMasked == 2) {
                updateFromX(motionEvent.getX());
                return true;
            }
            if (actionMasked == 1 || actionMasked == 3) {
                this.dragging = false;
                getParent().requestDisallowInterceptTouchEvent(false);
                invalidate();
                return true;
            }
            return super.onTouchEvent(motionEvent);
        }

        private void updateFromX(float f) {
            float fDp = SettingsMenu.this.dp(8.0f);
            float fMax = Math.max(0.0f, Math.min(1.0f, (f - fDp) / Math.max(1.0f, getWidth() - (2.0f * fDp))));
            int i = this.min;
            int iRound = i + Math.round(fMax * (this.max - i));
            int i2 = this.min;
            int iMax = Math.max(this.min, Math.min(this.max, i2 + (Math.round((iRound - i2) / this.stepSize) * this.stepSize)));
            if (iMax != this.value) {
                this.value = iMax;
                this.listener.accept(iMax);
                invalidate();
            }
        }
    }

    private TextView makeActionButton(String str, boolean z, View.OnClickListener onClickListener) {
        TextView textViewMakeText = makeText(str, 12.0f, TEXT_PRIMARY, true);
        textViewMakeText.setGravity(17);
        StateListDrawable stateListDrawable = new StateListDrawable();
        int[] iArr = {android.R.attr.state_pressed};
        int i = BORDER;
        stateListDrawable.addState(iArr, box(BTN_PRESSED, BORDER));
        int[] iArr2 = new int[0];
        int i2 = z ? ACCENT : BTN_BG;
        if (z) {
            i = 0;
        }
        stateListDrawable.addState(iArr2, box(i2, i));
        textViewMakeText.setBackground(stateListDrawable);
        textViewMakeText.setClickable(true);
        textViewMakeText.setOnClickListener(onClickListener);
        return textViewMakeText;
    }

    private TextView makeText(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return textView;
    }

    private GradientDrawable box(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        if (i2 != 0) {
            gradientDrawable.setStroke(dp(1.0f), i2);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return (int) ((f * getResources().getDisplayMetrics().density) + 0.5f);
    }
}
