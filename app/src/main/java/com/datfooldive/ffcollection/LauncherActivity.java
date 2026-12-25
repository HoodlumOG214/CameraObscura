package com.datfooldive.ffcollection;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.RenderEffect;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class LauncherActivity extends Activity implements SensorEventListener {
    private static final DecelerateInterpolator EASE = new DecelerateInterpolator(2.0f);
    private static final String KEY_SEEN_GUIDE = "seen_install_guide";
    private static final String PREFS_NAME = "ff_launcher_prefs";
    private static final int REQ_STORAGE = 1001;
    private Sensor accelSensor;
    private LauncherModals modals;
    private Button playButton;
    private SensorManager sensorManager;
    private boolean storageRequested;
    private TextView titleView;
    private final ImageView[] bgLayers = new ImageView[GameCatalog.ALL.length];
    private final FrameLayout[] coverFrames = new FrameLayout[GameCatalog.ALL.length];
    private final View[] coverBorders = new View[GameCatalog.ALL.length];
    private int selectedIndex = 0;
    private String lastLaunchedFolder = GameCatalog.FF1.folder;
    private float tiltX = 0.0f;
    private float tiltY = 0.0f;
    private float baseShiftX = 0.0f;

    private static float clamp(float f, float f2, float f3) {
        if (f < f2) {
            return f2;
        }
        return f > f3 ? f3 : f;
    }

    private static int clampInt(int i, int i2, int i3) {
        if (i < i2) {
            return i2;
        }
        return i > i3 ? i3 : i;
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        CrashLogger.install(this, "Launcher");
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
        }
        getWindow().addFlags(512);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.layoutInDisplayCutoutMode = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
        getWindow().setAttributes(attributes);
        SensorManager sensorManager = (SensorManager) getSystemService("sensor");
        this.sensorManager = sensorManager;
        if (sensorManager != null) {
            this.accelSensor = sensorManager.getDefaultSensor(1);
        }
        setContentView(buildLauncherUi());
        hideSystemBars();
        applySelection(0, false);
        SharedPreferences sharedPreferences = getSharedPreferences(PREFS_NAME, 0);
        if (!sharedPreferences.getBoolean(KEY_SEEN_GUIDE, false)) {
            sharedPreferences.edit().putBoolean(KEY_SEEN_GUIDE, true).apply();
            this.modals.showGuide();
        } else {
            requestStorageIfNeeded();
        }
        UpdateChecker.checkOnce(this, new UpdateChecker.Callback() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda6
            @Override // com.datfooldive.ffcollection.UpdateChecker.Callback
            public final void onUpdateAvailable(UpdateChecker.Info info) {
                this.f$0.lambda$onCreate$0(info);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(UpdateChecker.Info info) {
        this.modals.showUpdate(info);
    }

    @Override // android.app.Activity
    protected void onResume() {
        Sensor sensor;
        super.onResume();
        hideSystemBars();
        CrashLogger.recordLastGameExit(this, this.lastLaunchedFolder);
        GameCatalog.ensureFoldersExist(this);
        refreshPlayButton();
        SensorManager sensorManager = this.sensorManager;
        if (sensorManager == null || (sensor = this.accelSensor) == null) {
            return;
        }
        sensorManager.registerListener(this, sensor, 1);
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        SensorManager sensorManager = this.sensorManager;
        if (sensorManager != null) {
            sensorManager.unregisterListener(this);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemBars();
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == REQ_STORAGE) {
            GameCatalog.ensureFoldersExist(this);
            refreshPlayButton();
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        int i2;
        LauncherModals launcherModals = this.modals;
        if (launcherModals != null && launcherModals.isOpen()) {
            if (i == 4 || i == 111 || i == 97) {
                this.modals.dismiss();
            }
            return true;
        }
        if (i == 21 && (i2 = this.selectedIndex) > 0) {
            applySelection(i2 - 1, true);
            return true;
        }
        if (i == 22 && this.selectedIndex < GameCatalog.ALL.length - 1) {
            applySelection(this.selectedIndex + 1, true);
            return true;
        }
        if (i == 96 || i == 66 || i == 23) {
            launchSelected();
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        LauncherModals launcherModals = this.modals;
        if (launcherModals != null && launcherModals.isOpen()) {
            this.modals.dismiss();
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() != 1) {
            return;
        }
        float fClamp = clamp(sensorEvent.values[1] / 9.8f, -1.0f, 1.0f) * dp(18);
        float fClamp2 = clamp((sensorEvent.values[0] - 5.0f) / 9.8f, -1.0f, 1.0f) * dp(12);
        float f = this.tiltX;
        this.tiltX = f + ((fClamp - f) * 0.08f);
        float f2 = this.tiltY;
        this.tiltY = f2 + ((fClamp2 - f2) * 0.08f);
        updateParallaxTransform();
    }

    private View buildLauncherUi() {
        float f;
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        int iRound = Math.round(Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels) * 0.68f);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(Color.parseColor("#08070B"));
        int i = 0;
        while (true) {
            f = 0.0f;
            if (i >= GameCatalog.ALL.length) {
                break;
            }
            ImageView imageView = new ImageView(this);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            if (Build.VERSION.SDK_INT >= 31) {
                imageView.setImageResource(GameCatalog.ALL[i].coverResId);
                imageView.setRenderEffect(RenderEffect.createBlurEffect(18.0f, 18.0f, Shader.TileMode.CLAMP));
            } else {
                imageView.setImageBitmap(createBlurredCover(GameCatalog.ALL[i].coverResId));
            }
            imageView.setScaleX(1.16f);
            imageView.setScaleY(1.16f);
            if (i == 0) {
                f = 1.0f;
            }
            imageView.setAlpha(f);
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            this.bgLayers[i] = imageView;
            i++;
        }
        View view = new View(this);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{1711670537, 939918601, -2012871415, -301595383}));
        frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(36), dp(20), dp(36), dp(20));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(17);
        linearLayout2.setClipChildren(false);
        linearLayout2.setClipToPadding(false);
        final int i2 = 0;
        while (i2 < GameCatalog.ALL.length) {
            int iRound2 = Math.round(iRound * measureCoverAspect(GameCatalog.ALL[i2].coverResId));
            FrameLayout frameLayout2 = new FrameLayout(this);
            frameLayout2.setBackgroundColor(Color.parseColor("#0B0A0E"));
            frameLayout2.setElevation(dp(8));
            ImageView imageView2 = new ImageView(this);
            imageView2.setImageResource(GameCatalog.ALL[i2].coverResId);
            imageView2.setScaleType(ImageView.ScaleType.FIT_XY);
            frameLayout2.addView(imageView2, new FrameLayout.LayoutParams(iRound2, iRound));
            View view2 = new View(this);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(0);
            gradientDrawable.setCornerRadius(f);
            gradientDrawable.setStroke(dp(2), Color.parseColor("#F0ECE6"));
            view2.setBackground(gradientDrawable);
            frameLayout2.addView(view2, new FrameLayout.LayoutParams(iRound2, iRound));
            frameLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    this.f$0.lambda$buildLauncherUi$1(i2, view3);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iRound2, iRound);
            if (i2 > 0) {
                layoutParams.leftMargin = dp(28);
            }
            linearLayout2.addView(frameLayout2, layoutParams);
            this.coverFrames[i2] = frameLayout2;
            this.coverBorders[i2] = view2;
            i2++;
            f = 0.0f;
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(12);
        TextView textView = new TextView(this);
        this.titleView = textView;
        textView.setTextColor(Color.parseColor("#F4F4F6"));
        this.titleView.setTextSize(2, 20.0f);
        this.titleView.setTypeface(Typeface.DEFAULT_BOLD);
        this.titleView.setSingleLine(true);
        this.titleView.setShadowLayer(8.0f, 0.0f, 2.0f, -16777216);
        linearLayout3.addView(this.titleView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Button button = new Button(this);
        this.playButton = button;
        button.setText("Play");
        this.playButton.setAllCaps(false);
        this.playButton.setTypeface(Typeface.DEFAULT_BOLD);
        this.playButton.setTextSize(2, 15.0f);
        this.playButton.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                this.f$0.lambda$buildLauncherUi$2(view3);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(dp(156), dp(44));
        layoutParams3.leftMargin = dp(16);
        linearLayout3.addView(this.playButton, layoutParams3);
        linearLayout.addView(linearLayout3, layoutParams2);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.addView(makeCornerIconButton(R.drawable.ic_help, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                this.f$0.lambda$buildLauncherUi$3(view3);
            }
        }));
        linearLayout4.addView(new View(this), new LinearLayout.LayoutParams(dp(10), 1));
        linearLayout4.addView(makeCornerIconButton(R.drawable.ic_info, new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                this.f$0.lambda$buildLauncherUi$4(view3);
            }
        }));
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-2, -2);
        layoutParams4.gravity = 8388661;
        layoutParams4.topMargin = dp(18);
        layoutParams4.rightMargin = dp(24);
        frameLayout.addView(linearLayout4, layoutParams4);
        this.modals = new LauncherModals(this, frameLayout, new Runnable() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildLauncherUi$5();
            }
        });
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildLauncherUi$1(int i, View view) {
        applySelection(i, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildLauncherUi$2(View view) {
        launchSelected();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildLauncherUi$3(View view) {
        this.modals.showGuide();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildLauncherUi$4(View view) {
        this.modals.showInfo();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildLauncherUi$5() {
        hideSystemBars();
        requestStorageIfNeeded();
        refreshPlayButton();
    }

    private ImageView makeCornerIconButton(int i, View.OnClickListener onClickListener) {
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(i);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        imageView.setPadding(dp(2), dp(2), dp(2), dp(2));
        imageView.setOnClickListener(onClickListener);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(dp(36), dp(36)));
        return imageView;
    }

    private float measureCoverAspect(int i) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeResource(getResources(), i, options);
        if (options.outWidth <= 0 || options.outHeight <= 0) {
            return 0.6666667f;
        }
        return options.outWidth / options.outHeight;
    }

    private void applySelection(int i, boolean z) {
        this.selectedIndex = i;
        this.titleView.setText(GameCatalog.ALL[this.selectedIndex].title);
        refreshPlayButton();
        final float fDp = (i == 0 ? 1.0f : -1.0f) * dp(18);
        if (!z) {
            this.baseShiftX = fDp;
            updateParallaxTransform();
        } else {
            final float f = this.baseShiftX;
            this.bgLayers[0].animate().setDuration(380L).setInterpolator(EASE).setUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.datfooldive.ffcollection.LauncherActivity$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    this.f$0.lambda$applySelection$6(f, fDp, valueAnimator);
                }
            }).start();
        }
        int i2 = 0;
        while (i2 < GameCatalog.ALL.length) {
            boolean z2 = i2 == this.selectedIndex;
            float f2 = z2 ? 1.0f : 0.0f;
            float f3 = z2 ? 1.05f : 0.91f;
            float f4 = z2 ? 1.0f : 0.5f;
            float f5 = z2 ? 1.0f : 0.0f;
            if (z) {
                ViewPropertyAnimator duration = this.bgLayers[i2].animate().alpha(f2).setDuration(380L);
                DecelerateInterpolator decelerateInterpolator = EASE;
                duration.setInterpolator(decelerateInterpolator).start();
                this.coverFrames[i2].animate().scaleX(f3).scaleY(f3).alpha(f4).setDuration(220L).setInterpolator(decelerateInterpolator).start();
                this.coverBorders[i2].animate().alpha(f5).setDuration(200L).start();
            } else {
                this.bgLayers[i2].setAlpha(f2);
                this.coverFrames[i2].setScaleX(f3);
                this.coverFrames[i2].setScaleY(f3);
                this.coverFrames[i2].setAlpha(f4);
                this.coverBorders[i2].setAlpha(f5);
            }
            this.coverFrames[i2].setElevation(dp(z2 ? 14 : 3));
            i2++;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$applySelection$6(float f, float f2, ValueAnimator valueAnimator) {
        this.baseShiftX = f + ((f2 - f) * valueAnimator.getAnimatedFraction());
        updateParallaxTransform();
    }

    private void updateParallaxTransform() {
        float f = this.baseShiftX + this.tiltX;
        float f2 = this.tiltY;
        for (ImageView imageView : this.bgLayers) {
            if (imageView != null) {
                imageView.setTranslationX(f);
                imageView.setTranslationY(f2);
            }
        }
    }

    private void refreshPlayButton() {
        GameCatalog.Status statusInspect = GameCatalog.inspect(this, GameCatalog.ALL[this.selectedIndex]);
        this.playButton.setEnabled(statusInspect.ready);
        this.playButton.setClickable(statusInspect.ready);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(0.0f);
        if (statusInspect.ready) {
            gradientDrawable.setColor(Color.parseColor("#9E1B24"));
            gradientDrawable.setStroke(dp(1), Color.parseColor("#D64B55"));
            this.playButton.setTextColor(-1);
        } else {
            gradientDrawable.setColor(Color.parseColor("#2A2830"));
            gradientDrawable.setStroke(dp(1), Color.parseColor("#3E3C47"));
            this.playButton.setTextColor(Color.parseColor("#6E6C78"));
        }
        this.playButton.setBackground(gradientDrawable);
    }

    private void launchSelected() {
        GameCatalog.Entry entry = GameCatalog.ALL[this.selectedIndex];
        GameCatalog.Status statusInspect = GameCatalog.inspect(this, entry);
        if (statusInspect.ready) {
            this.lastLaunchedFolder = entry.folder;
            Intent intent = new Intent(this, (Class<?>) GameActivity.class);
            intent.putExtra("game_id", entry.id);
            intent.putExtra("game_dir", statusInspect.directory.getAbsolutePath());
            startActivity(intent);
        }
    }

    private Bitmap createBlurredCover(int i) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = 4;
        options.inPreferredConfig = Bitmap.Config.ARGB_8888;
        Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(getResources(), i, options);
        if (bitmapDecodeResource == null) {
            return null;
        }
        int width = bitmapDecodeResource.getWidth();
        int height = bitmapDecodeResource.getHeight();
        int i2 = width * height;
        int[] iArr = new int[i2];
        int[] iArr2 = new int[i2];
        bitmapDecodeResource.getPixels(iArr, 0, width, 0, 0, width, height);
        bitmapDecodeResource.recycle();
        for (int i3 = 0; i3 < 2; i3++) {
            boxBlurH(iArr, iArr2, width, height, 3);
            boxBlurV(iArr2, iArr, width, height, 3);
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        bitmapCreateBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return bitmapCreateBitmap;
    }

    private static void boxBlurH(int[] iArr, int[] iArr2, int i, int i2, int i3) {
        int i4 = (i3 * 2) + 1;
        for (int i5 = 0; i5 < i2; i5++) {
            int i6 = i5 * i;
            int i7 = 0;
            int i8 = 0;
            int i9 = 0;
            for (int i10 = -i3; i10 <= i3; i10++) {
                int i11 = iArr[clampInt(i10, 0, i - 1) + i6];
                i7 += (i11 >> 16) & 255;
                i8 += (i11 >> 8) & 255;
                i9 += i11 & 255;
            }
            for (int i12 = 0; i12 < i; i12++) {
                iArr2[i6 + i12] = ((i7 / i4) << 16) | (-16777216) | ((i8 / i4) << 8) | (i9 / i4);
                int i13 = i - 1;
                int i14 = iArr[clampInt(i12 + i3 + 1, 0, i13) + i6];
                int i15 = iArr[clampInt(i12 - i3, 0, i13) + i6];
                i7 += ((i14 >> 16) & 255) - ((i15 >> 16) & 255);
                i8 += ((i14 >> 8) & 255) - ((i15 >> 8) & 255);
                i9 += (i14 & 255) - (i15 & 255);
            }
        }
    }

    private static void boxBlurV(int[] iArr, int[] iArr2, int i, int i2, int i3) {
        int i4 = (i3 * 2) + 1;
        for (int i5 = 0; i5 < i; i5++) {
            int i6 = 0;
            int i7 = 0;
            int i8 = 0;
            for (int i9 = -i3; i9 <= i3; i9++) {
                int i10 = iArr[(clampInt(i9, 0, i2 - 1) * i) + i5];
                i6 += (i10 >> 16) & 255;
                i7 += (i10 >> 8) & 255;
                i8 += i10 & 255;
            }
            for (int i11 = 0; i11 < i2; i11++) {
                iArr2[(i11 * i) + i5] = ((i6 / i4) << 16) | (-16777216) | ((i7 / i4) << 8) | (i8 / i4);
                int i12 = i2 - 1;
                int i13 = iArr[(clampInt(i11 + i3 + 1, 0, i12) * i) + i5];
                int i14 = iArr[(clampInt(i11 - i3, 0, i12) * i) + i5];
                i6 += ((i13 >> 16) & 255) - ((i14 >> 16) & 255);
                i7 += ((i13 >> 8) & 255) - ((i14 >> 8) & 255);
                i8 += (i13 & 255) - (i14 & 255);
            }
        }
    }

    private void requestStorageIfNeeded() {
        if (this.storageRequested) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 30) {
            if (Environment.isExternalStorageManager()) {
                return;
            }
            this.storageRequested = true;
            startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse("package:" + getPackageName())));
            return;
        }
        if (checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") == 0 && checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            return;
        }
        this.storageRequested = true;
        requestPermissions(new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE"}, REQ_STORAGE);
    }

    private void hideSystemBars() {
        if (Build.VERSION.SDK_INT >= 30) {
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

    private int dp(int i) {
        return Math.round(TypedValue.applyDimension(1, i, getResources().getDisplayMetrics()));
    }
}
