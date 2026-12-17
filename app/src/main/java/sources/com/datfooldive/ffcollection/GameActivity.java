package com.datfooldive.ffcollection;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.Process;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.widget.RelativeLayout;
import org.libsdl.app.SDLActivity;

/* JADX INFO: loaded from: classes.dex */
public class GameActivity extends SDLActivity {
    static final String EXTRA_GAME_DIR = "game_dir";
    static final String EXTRA_GAME_ID = "game_id";
    private LayoutBar layoutBar;
    private int looseLx;
    private int looseLy;
    private int looseRx;
    private int looseRy;
    private SettingsMenu settingsMenu;
    private String gameId = GameCatalog.FF1.id;
    private String gameDir = "";
    private boolean iconsUploaded = false;
    private int looseButtons = 0;
    private final byte[] looseAnalog = new byte[8];
    private boolean looseSeen = false;

    private static boolean isGamepadSource(int i) {
        return (i & 1025) == 1025 || (i & 16777232) == 16777232;
    }

    private static native void nativeFlushPgo();

    private static native void nativeSetLoosePad(int i, byte[] bArr, int i2, int i3, int i4, int i5, boolean z);

    @Override // org.libsdl.app.SDLActivity
    protected String[] getLibraries() {
        return new String[]{"SDL3", "main"};
    }

    @Override // org.libsdl.app.SDLActivity
    protected String[] getArguments() {
        return new String[]{"--game", this.gameId, "--dir", this.gameDir};
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        Intent intent = getIntent();
        if (intent != null) {
            String stringExtra = intent.getStringExtra(EXTRA_GAME_ID);
            String stringExtra2 = intent.getStringExtra(EXTRA_GAME_DIR);
            if (stringExtra != null && !stringExtra.isEmpty()) {
                this.gameId = stringExtra;
            }
            if (stringExtra2 != null) {
                this.gameDir = stringExtra2;
            }
        }
        CrashLogger.install(this, (GameCatalog.FF2.id.equals(this.gameId) ? GameCatalog.FF2 : GameCatalog.FF1).folder);
        setRequestedOrientation(6);
        super.onCreate(bundle);
        hideSystemBars();
        setupOverlays();
    }

    @Override // org.libsdl.app.SDLActivity
    public void loadLibraries() throws SecurityException, UnsatisfiedLinkError, NullPointerException {
        super.loadLibraries();
        if (this.iconsUploaded) {
            return;
        }
        ControlAtlasLoader.loadAll(this, (GameCatalog.FF2.id.equals(this.gameId) ? GameCatalog.FF2 : GameCatalog.FF1).folder);
        this.iconsUploaded = true;
    }

    @Override // org.libsdl.app.SDLActivity
    public void setOrientationBis(int i, int i2, boolean z, String str) {
        super.setOrientationBis(i, i2, z, "LandscapeLeft LandscapeRight");
    }

    private void setupOverlays() {
        if (mLayout == null) {
            return;
        }
        this.layoutBar = new LayoutBar(this);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(10);
        layoutParams.addRule(14);
        layoutParams.topMargin = dp(8.0f);
        mLayout.addView(this.layoutBar, layoutParams);
        this.settingsMenu = new SettingsMenu(this);
        mLayout.addView(this.settingsMenu, new RelativeLayout.LayoutParams(-1, -1));
    }

    public void openSettingsMenu() {
        runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.GameActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$openSettingsMenu$0();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$openSettingsMenu$0() {
        SettingsMenu settingsMenu = this.settingsMenu;
        if (settingsMenu == null || settingsMenu.isOpen()) {
            return;
        }
        this.settingsMenu.openMenu();
    }

    public void toggleSettingsMenu() {
        runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.GameActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$toggleSettingsMenu$1();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$toggleSettingsMenu$1() {
        SettingsMenu settingsMenu = this.settingsMenu;
        if (settingsMenu != null) {
            settingsMenu.toggleMenu();
        }
    }

    public void setLayoutBarVisible(final boolean z) {
        runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.GameActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setLayoutBarVisible$2(z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setLayoutBarVisible$2(boolean z) {
        LayoutBar layoutBar = this.layoutBar;
        if (layoutBar != null) {
            if (z) {
                layoutBar.showBar();
            } else {
                layoutBar.hideBar();
            }
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemBars();
        }
    }

    public void exitToLauncher() {
        runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.GameActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$exitToLauncher$3();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$exitToLauncher$3() {
        if (this.iconsUploaded) {
            nativeFlushPgo();
        }
        finish();
        Process.killProcess(Process.myPid());
    }

    String gameFolder() {
        return (GameCatalog.FF2.id.equals(this.gameId) ? GameCatalog.FF2 : GameCatalog.FF1).folder;
    }

    void exportSaves() {
        SaveTransfer.requestExport(this, gameFolder());
    }

    void importSaves() {
        SaveTransfer.requestImport(this);
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i == 23265 || i == 23266) {
            if (i2 != -1 || intent == null || intent.getData() == null) {
                return;
            }
            if (i == 23265) {
                SaveTransfer.export(this, gameFolder(), intent.getData());
                return;
            } else {
                SaveTransfer.importFrom(this, gameFolder(), intent.getData(), new Runnable() { // from class: com.datfooldive.ffcollection.GameActivity$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.exitToLauncher();
                    }
                });
                return;
            }
        }
        super.onActivityResult(i, i2, intent);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        CrashLogger.logEvent(this, (GameCatalog.FF2.id.equals(this.gameId) ? GameCatalog.FF2 : GameCatalog.FF1).folder, "onLowMemory() received from Android");
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        super.onTrimMemory(i);
        if (i >= 15) {
            CrashLogger.logEvent(this, (GameCatalog.FF2.id.equals(this.gameId) ? GameCatalog.FF2 : GameCatalog.FF1).folder, "onTrimMemory(level=" + i + ") critical memory pressure");
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onDestroy() {
        if (this.iconsUploaded) {
            nativeFlushPgo();
        }
        boolean zIsFinishing = isFinishing();
        super.onDestroy();
        if (zIsFinishing) {
            Process.killProcess(Process.myPid());
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (this.iconsUploaded && isGamepadSource(keyEvent.getSource())) {
            if (updateLooseKey(keyEvent.getKeyCode(), keyEvent.getAction() == 0)) {
                this.looseSeen = true;
                nativeSetLoosePad(this.looseButtons, this.looseAnalog, this.looseLx, this.looseLy, this.looseRx, this.looseRy, true);
            }
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        if (this.iconsUploaded && isGamepadSource(motionEvent.getSource())) {
            if (motionEvent.getAction() == 2) {
                this.looseLx = axisToShort(motionEvent.getAxisValue(0));
                this.looseLy = axisToShort(-motionEvent.getAxisValue(1));
                float axisValue = motionEvent.getAxisValue(11);
                float axisValue2 = motionEvent.getAxisValue(14);
                if (Math.abs(axisValue) < 0.01f && Math.abs(axisValue2) < 0.01f) {
                    axisValue = motionEvent.getAxisValue(12);
                    axisValue2 = motionEvent.getAxisValue(13);
                }
                this.looseRx = axisToShort(axisValue);
                this.looseRy = axisToShort(-axisValue2);
                float fMax = Math.max(motionEvent.getAxisValue(17), motionEvent.getAxisValue(23));
                float fMax2 = Math.max(motionEvent.getAxisValue(18), motionEvent.getAxisValue(22));
                this.looseAnalog[6] = (byte) Math.round(Math.max(0.0f, Math.min(1.0f, fMax)) * 255.0f);
                this.looseAnalog[7] = (byte) Math.round(Math.max(0.0f, Math.min(1.0f, fMax2)) * 255.0f);
                float axisValue3 = motionEvent.getAxisValue(15);
                float axisValue4 = motionEvent.getAxisValue(16);
                int i = (axisValue4 <= 0.5f ? 0 : 2) | (this.looseButtons & (-16)) | (axisValue4 < -0.5f ? 1 : 0) | (axisValue3 < -0.5f ? 4 : 0) | (axisValue3 > 0.5f ? 8 : 0);
                this.looseButtons = i;
                this.looseSeen = true;
                nativeSetLoosePad(i, this.looseAnalog, this.looseLx, this.looseLy, this.looseRx, this.looseRy, true);
            }
        }
        return super.dispatchGenericMotionEvent(motionEvent);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private boolean updateLooseKey(int i, boolean z) {
        int i2;
        int i3;
        if (i != 96) {
            if (i != 97) {
                i3 = 2;
                if (i == 99) {
                    i2 = i3;
                } else {
                    if (i != 100) {
                        i2 = 4;
                        switch (i) {
                            case 19:
                                i3 = 1;
                                i2 = -1;
                                break;
                            case 20:
                                i2 = -1;
                                break;
                            case 21:
                                i3 = 4;
                                i2 = -1;
                                break;
                            case 22:
                                i3 = 8;
                                i2 = -1;
                                break;
                            default:
                                switch (i) {
                                    case 102:
                                        i3 = 5;
                                        break;
                                    case 103:
                                        break;
                                    case 104:
                                        i3 = 6;
                                        break;
                                    case 105:
                                        i3 = 7;
                                        break;
                                    case 106:
                                        i3 = 64;
                                        i2 = -1;
                                        break;
                                    case 107:
                                        i3 = 128;
                                        i2 = -1;
                                        break;
                                    case 108:
                                        i3 = 16;
                                        i2 = -1;
                                        break;
                                    case 109:
                                        i3 = 32;
                                        i2 = -1;
                                        break;
                                    default:
                                        return false;
                                }
                                break;
                        }
                    } else {
                        i3 = 3;
                    }
                    i2 = i3;
                }
            } else {
                i2 = 1;
            }
            i3 = 0;
        } else {
            i2 = 0;
            i3 = 0;
        }
        if (i3 != 0) {
            if (z) {
                this.looseButtons |= i3;
            } else {
                this.looseButtons &= ~i3;
            }
        }
        if (i2 >= 0) {
            this.looseAnalog[i2] = z ? (byte) -1 : (byte) 0;
        }
        return true;
    }

    private static int axisToShort(float f) {
        if (Math.abs(f) < 0.08f) {
            return 0;
        }
        return Math.max(-32768, Math.min(32767, Math.round(f * 32767.0f)));
    }

    private void hideSystemBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                insetsController.setSystemBarsBehavior(2);
                return;
            }
            return;
        }
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    private int dp(float f) {
        return (int) ((f * getResources().getDisplayMetrics().density) + 0.5f);
    }
}
