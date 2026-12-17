.class public Lcom/datfooldive/ffcollection/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field private static final EASE:Landroid/view/animation/DecelerateInterpolator;

.field private static final KEY_SEEN_GUIDE:Ljava/lang/String; = "seen_install_guide"

.field private static final PREFS_NAME:Ljava/lang/String; = "ff_launcher_prefs"

.field private static final REQ_STORAGE:I = 0x3e9


# instance fields
.field private accelSensor:Landroid/hardware/Sensor;

.field private baseShiftX:F

.field private final bgLayers:[Landroid/widget/ImageView;

.field private final coverBorders:[Landroid/view/View;

.field private final coverFrames:[Landroid/widget/FrameLayout;

.field private lastLaunchedFolder:Ljava/lang/String;

.field private modals:Lcom/datfooldive/ffcollection/LauncherModals;

.field private playButton:Landroid/widget/Button;

.field private selectedIndex:I

.field private sensorManager:Landroid/hardware/SensorManager;

.field private storageRequested:Z

.field private tiltX:F

.field private tiltY:F

.field private titleView:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-9PkU15sfJoh5PvZ-SQ9GPRbiUI(Lcom/datfooldive/ffcollection/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$buildLauncherUi$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$1Y46pJX5gORzf87IRf0KJdz-KA8(Lcom/datfooldive/ffcollection/LauncherActivity;FFLandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$applySelection$6(FFLandroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5_BRHwIiBjPrY2L6vSkiZQIXQiA(Lcom/datfooldive/ffcollection/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$buildLauncherUi$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Re5pZg10Ky0KyYMLGuFocwnQFrU(Lcom/datfooldive/ffcollection/LauncherActivity;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$buildLauncherUi$1(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XbDQFyUZsnMW9TFsjY65jV12S_w(Lcom/datfooldive/ffcollection/LauncherActivity;Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$onCreate$0(Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dz_tCjwXJGrgrtgvo4SuKX2iRKA(Lcom/datfooldive/ffcollection/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$buildLauncherUi$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yqZq33bECmQEWiONiGR59I1HPxs(Lcom/datfooldive/ffcollection/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->lambda$buildLauncherUi$4(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 46
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lcom/datfooldive/ffcollection/LauncherActivity;->EASE:Landroid/view/animation/DecelerateInterpolator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->bgLayers:[Landroid/widget/ImageView;

    .line 49
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    .line 50
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v0, v0

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverBorders:[Landroid/view/View;

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    .line 58
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->lastLaunchedFolder:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltX:F

    .line 63
    iput v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltY:F

    .line 64
    iput v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->baseShiftX:F

    return-void
.end method

.method private applySelection(IZ)V
    .locals 10

    .line 344
    iput p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    .line 345
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    aget-object v0, v0, v1

    .line 346
    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->title:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->refreshPlayButton()V

    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/high16 p1, -0x40800000    # -1.0f

    :goto_0
    const/16 v1, 0x12

    .line 349
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    const-wide/16 v1, 0x17c

    const/4 v3, 0x0

    if-nez p2, :cond_1

    .line 351
    iput p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->baseShiftX:F

    .line 352
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->updateParallaxTransform()V

    goto :goto_1

    .line 354
    :cond_1
    iget v4, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->baseShiftX:F

    .line 355
    iget-object v5, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->bgLayers:[Landroid/widget/ImageView;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    sget-object v6, Lcom/datfooldive/ffcollection/LauncherActivity;->EASE:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    new-instance v6, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v4, p1}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;FF)V

    .line 356
    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 360
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_1
    move p1, v3

    .line 363
    :goto_2
    sget-object v4, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v4, v4

    if-ge p1, v4, :cond_9

    .line 364
    iget v4, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    if-ne p1, v4, :cond_2

    const/4 v4, 0x1

    goto :goto_3

    :cond_2
    move v4, v3

    :goto_3
    const/4 v5, 0x0

    if-eqz v4, :cond_3

    move v6, v0

    goto :goto_4

    :cond_3
    move v6, v5

    :goto_4
    if-eqz v4, :cond_4

    const v7, 0x3f866666    # 1.05f

    goto :goto_5

    :cond_4
    const v7, 0x3f68f5c3    # 0.91f

    :goto_5
    if-eqz v4, :cond_5

    move v8, v0

    goto :goto_6

    :cond_5
    const/high16 v8, 0x3f000000    # 0.5f

    :goto_6
    if-eqz v4, :cond_6

    move v5, v0

    :cond_6
    if-eqz p2, :cond_7

    .line 371
    iget-object v9, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->bgLayers:[Landroid/widget/ImageView;

    aget-object v9, v9, p1

    invoke-virtual {v9}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    sget-object v9, Lcom/datfooldive/ffcollection/LauncherActivity;->EASE:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {v6, v9}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 372
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    aget-object v6, v6, p1

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    const-wide/16 v7, 0xdc

    .line 373
    invoke-virtual {v6, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 374
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverBorders:[Landroid/view/View;

    aget-object v6, v6, p1

    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    const-wide/16 v6, 0xc8

    invoke-virtual {v5, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_7

    .line 376
    :cond_7
    iget-object v9, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->bgLayers:[Landroid/widget/ImageView;

    aget-object v9, v9, p1

    invoke-virtual {v9, v6}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 377
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    aget-object v6, v6, p1

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 378
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    aget-object v6, v6, p1

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setScaleY(F)V

    .line 379
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    aget-object v6, v6, p1

    invoke-virtual {v6, v8}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 380
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverBorders:[Landroid/view/View;

    aget-object v6, v6, p1

    invoke-virtual {v6, v5}, Landroid/view/View;->setAlpha(F)V

    .line 382
    :goto_7
    iget-object v5, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    aget-object v5, v5, p1

    if-eqz v4, :cond_8

    const/16 v4, 0xe

    goto :goto_8

    :cond_8
    const/4 v4, 0x3

    :goto_8
    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setElevation(F)V

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_2

    :cond_9
    return-void
.end method

.method private static boxBlurH([I[IIII)V
    .locals 15

    move/from16 v0, p2

    move/from16 v1, p4

    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x0

    move/from16 v4, p3

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_2

    mul-int v6, v5, v0

    neg-int v7, v1

    move v8, v3

    move v9, v8

    move v10, v9

    :goto_1
    if-gt v7, v1, :cond_0

    add-int/lit8 v11, v0, -0x1

    .line 457
    invoke-static {v7, v3, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->clampInt(III)I

    move-result v11

    add-int/2addr v11, v6

    aget v11, p0, v11

    shr-int/lit8 v12, v11, 0x10

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v8, v12

    shr-int/lit8 v12, v11, 0x8

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v9, v12

    and-int/lit16 v11, v11, 0xff

    add-int/2addr v10, v11

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_0
    move v7, v3

    :goto_2
    if-ge v7, v0, :cond_1

    add-int v11, v6, v7

    .line 463
    div-int v12, v8, v2

    shl-int/lit8 v12, v12, 0x10

    const/high16 v13, -0x1000000

    or-int/2addr v12, v13

    div-int v13, v9, v2

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v12, v13

    div-int v13, v10, v2

    or-int/2addr v12, v13

    aput v12, p1, v11

    add-int v11, v7, v1

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v12, v0, -0x1

    .line 464
    invoke-static {v11, v3, v12}, Lcom/datfooldive/ffcollection/LauncherActivity;->clampInt(III)I

    move-result v11

    add-int/2addr v11, v6

    aget v11, p0, v11

    sub-int v13, v7, v1

    .line 465
    invoke-static {v13, v3, v12}, Lcom/datfooldive/ffcollection/LauncherActivity;->clampInt(III)I

    move-result v12

    add-int/2addr v12, v6

    aget v12, p0, v12

    shr-int/lit8 v13, v11, 0x10

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v14, v12, 0x10

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    add-int/2addr v8, v13

    shr-int/lit8 v13, v11, 0x8

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v14, v12, 0x8

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    add-int/2addr v9, v13

    and-int/lit16 v11, v11, 0xff

    and-int/lit16 v12, v12, 0xff

    sub-int/2addr v11, v12

    add-int/2addr v10, v11

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static boxBlurV([I[IIII)V
    .locals 11

    mul-int/lit8 v0, p4, 0x2

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_2

    neg-int v3, p4

    move v4, v1

    move v5, v4

    move v6, v5

    :goto_1
    if-gt v3, p4, :cond_0

    add-int/lit8 v7, p3, -0x1

    .line 478
    invoke-static {v3, v1, v7}, Lcom/datfooldive/ffcollection/LauncherActivity;->clampInt(III)I

    move-result v7

    mul-int/2addr v7, p2

    add-int/2addr v7, v2

    aget v7, p0, v7

    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v4, v8

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v5, v8

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v1

    :goto_2
    if-ge v3, p3, :cond_1

    mul-int v7, v3, p2

    add-int/2addr v7, v2

    .line 484
    div-int v8, v4, v0

    shl-int/lit8 v8, v8, 0x10

    const/high16 v9, -0x1000000

    or-int/2addr v8, v9

    div-int v9, v5, v0

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    div-int v9, v6, v0

    or-int/2addr v8, v9

    aput v8, p1, v7

    add-int v7, v3, p4

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, p3, -0x1

    .line 485
    invoke-static {v7, v1, v8}, Lcom/datfooldive/ffcollection/LauncherActivity;->clampInt(III)I

    move-result v7

    mul-int/2addr v7, p2

    add-int/2addr v7, v2

    aget v7, p0, v7

    sub-int v9, v3, p4

    .line 486
    invoke-static {v9, v1, v8}, Lcom/datfooldive/ffcollection/LauncherActivity;->clampInt(III)I

    move-result v8

    mul-int/2addr v8, p2

    add-int/2addr v8, v2

    aget v8, p0, v8

    shr-int/lit8 v9, v7, 0x10

    and-int/lit16 v9, v9, 0xff

    shr-int/lit8 v10, v8, 0x10

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v9, v10

    add-int/2addr v4, v9

    shr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    shr-int/lit8 v10, v8, 0x8

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v9, v10

    add-int/2addr v5, v9

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v8, v8, 0xff

    sub-int/2addr v7, v8

    add-int/2addr v6, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private buildLauncherUi()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 184
    invoke-virtual {v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 185
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f2e147b    # 0.68f

    mul-float/2addr v1, v2

    .line 186
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 188
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 189
    const-string v3, "#08070B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v3, 0x0

    move v4, v3

    .line 192
    :goto_0
    sget-object v5, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v5, v5

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x1

    if-ge v4, v5, :cond_2

    .line 193
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 194
    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 195
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1f

    if-lt v9, v10, :cond_0

    .line 196
    sget-object v9, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    aget-object v9, v9, v4

    iget v9, v9, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->coverResId:I

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 197
    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v10, v10, v9}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    goto :goto_1

    .line 199
    :cond_0
    sget-object v9, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    aget-object v9, v9, v4

    iget v9, v9, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->coverResId:I

    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/LauncherActivity;->createBlurredCover(I)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_1
    const v9, 0x3f947ae1    # 1.16f

    .line 201
    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 202
    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setScaleY(F)V

    if-nez v4, :cond_1

    move v6, v7

    .line 203
    :cond_1
    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 204
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    iget-object v6, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->bgLayers:[Landroid/widget/ImageView;

    aput-object v5, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 210
    :cond_2
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 211
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x77f9faf7

    const v11, -0x11f9faf7

    const v12, 0x66060509

    const v13, 0x38060509

    filled-new-array {v12, v13, v10, v11}, [I

    move-result-object v10

    invoke-direct {v5, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 214
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 220
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x24

    .line 221
    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v10

    const/16 v11, 0x14

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v11

    invoke-virtual {v4, v10, v12, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 223
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x11

    .line 225
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 226
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 227
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    move v10, v3

    .line 229
    :goto_2
    sget-object v11, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v11, v11

    const/4 v12, 0x2

    if-ge v10, v11, :cond_4

    .line 231
    sget-object v11, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    aget-object v11, v11, v10

    iget v11, v11, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->coverResId:I

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->measureCoverAspect(I)F

    move-result v11

    int-to-float v13, v1

    mul-float/2addr v13, v11

    .line 232
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 234
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 235
    const-string v14, "#0B0A0E"

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/16 v14, 0x8

    .line 236
    invoke-direct {v0, v14}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 239
    new-instance v14, Landroid/widget/ImageView;

    invoke-direct {v14, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 240
    sget-object v15, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    aget-object v15, v15, v10

    iget v15, v15, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->coverResId:I

    invoke-virtual {v14, v15}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 241
    sget-object v15, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v14, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 242
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v11, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v14, Landroid/view/View;

    invoke-direct {v14, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 246
    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 247
    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 248
    invoke-virtual {v15, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 249
    invoke-direct {v0, v12}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v12

    const-string v16, "#F0ECE6"

    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v15, v12, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 250
    invoke-virtual {v14, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 251
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v11, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v6, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6, v0, v10}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;I)V

    invoke-virtual {v13, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v10, :cond_3

    const/16 v11, 0x1c

    .line 256
    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v11

    iput v11, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 257
    :cond_3
    invoke-virtual {v9, v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    iget-object v6, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverFrames:[Landroid/widget/FrameLayout;

    aput-object v13, v6, v10

    .line 260
    iget-object v6, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->coverBorders:[Landroid/view/View;

    aput-object v14, v6, v10

    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x0

    goto/16 :goto_2

    .line 263
    :cond_4
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 268
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 269
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 270
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0xc

    .line 272
    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v11

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 274
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    .line 275
    const-string v13, "#F4F4F6"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 276
    iget-object v11, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    const/high16 v13, 0x41a00000    # 20.0f

    invoke-virtual {v11, v12, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 277
    iget-object v11, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 278
    iget-object v11, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 279
    iget-object v11, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v14, -0x1000000

    const/high16 v15, 0x41000000    # 8.0f

    const/4 v5, 0x0

    invoke-virtual {v11, v15, v5, v13, v14}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 280
    iget-object v5, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->titleView:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v3, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    .line 284
    const-string v7, "Play"

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 285
    iget-object v5, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    invoke-virtual {v5, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 286
    iget-object v5, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 287
    iget-object v5, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v5, v12, v7}, Landroid/widget/Button;->setTextSize(IF)V

    .line 288
    iget-object v5, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    new-instance v7, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v7, v0}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda2;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 289
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x9c

    invoke-direct {v0, v7}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v7

    const/16 v11, 0x2c

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v11

    invoke-direct {v5, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 290
    invoke-direct {v0, v6}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 291
    iget-object v7, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    invoke-virtual {v1, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    invoke-virtual {v4, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 301
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 302
    sget v3, Lcom/datfooldive/ffcollection/R$drawable;->ic_help:I

    new-instance v4, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;)V

    invoke-direct {v0, v3, v4}, Lcom/datfooldive/ffcollection/LauncherActivity;->makeCornerIconButton(ILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 304
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    sget v3, Lcom/datfooldive/ffcollection/R$drawable;->ic_info:I

    new-instance v4, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;)V

    invoke-direct {v0, v3, v4}, Lcom/datfooldive/ffcollection/LauncherActivity;->makeCornerIconButton(ILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v4, 0x800035

    .line 309
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v4, 0x12

    .line 310
    invoke-direct {v0, v4}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v4, 0x18

    .line 311
    invoke-direct {v0, v4}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 312
    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    new-instance v1, Lcom/datfooldive/ffcollection/LauncherModals;

    new-instance v3, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;)V

    invoke-direct {v1, v0, v2, v3}, Lcom/datfooldive/ffcollection/LauncherModals;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V

    iput-object v1, v0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    return-object v2
.end method

.method private static clamp(FFF)F
    .locals 1

    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    return p1

    :cond_0
    cmpl-float p1, p0, p2

    if-lez p1, :cond_1

    return p2

    :cond_1
    return p0
.end method

.method private static clampInt(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    return p1

    :cond_0
    if-le p0, p2, :cond_1

    return p2

    :cond_1
    return p0
.end method

.method private createBlurredCover(I)Landroid/graphics/Bitmap;
    .locals 9

    .line 428
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x4

    .line 429
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 430
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 431
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 434
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 435
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int p0, v3, v7

    .line 436
    new-array v2, p0, [I

    .line 437
    new-array p0, p0, [I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v4, v3

    const/4 v3, 0x0

    move v8, v7

    move v7, v4

    .line 438
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 439
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x2

    if-ge p1, v0, :cond_1

    const/4 v0, 0x3

    .line 443
    invoke-static {v2, p0, v4, v8, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->boxBlurH([I[IIII)V

    .line 444
    invoke-static {p0, v2, v4, v8, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->boxBlurV([I[IIII)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 446
    :cond_1
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v8, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v3, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v2

    const/4 v2, 0x0

    move v6, v3

    move v7, v8

    .line 447
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 543
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private hideSystemBars()V
    .locals 2

    .line 524
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 525
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 527
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 528
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void

    .line 532
    :cond_1
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private synthetic lambda$applySelection$6(FFLandroid/animation/ValueAnimator;)V
    .locals 0

    .line 357
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p3

    sub-float/2addr p2, p1

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    .line 358
    iput p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->baseShiftX:F

    .line 359
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->updateParallaxTransform()V

    return-void
.end method

.method private synthetic lambda$buildLauncherUi$1(ILandroid/view/View;)V
    .locals 0

    const/4 p2, 0x1

    .line 253
    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/LauncherActivity;->applySelection(IZ)V

    return-void
.end method

.method private synthetic lambda$buildLauncherUi$2(Landroid/view/View;)V
    .locals 0

    .line 288
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->launchSelected()V

    return-void
.end method

.method private synthetic lambda$buildLauncherUi$3(Landroid/view/View;)V
    .locals 0

    .line 302
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->showGuide()V

    return-void
.end method

.method private synthetic lambda$buildLauncherUi$4(Landroid/view/View;)V
    .locals 0

    .line 305
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->showInfo()V

    return-void
.end method

.method private synthetic lambda$buildLauncherUi$5()V
    .locals 0

    .line 316
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->hideSystemBars()V

    .line 317
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->requestStorageIfNeeded()V

    .line 318
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->refreshPlayButton()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    invoke-virtual {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->showUpdate(Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V

    return-void
.end method

.method private launchSelected()V
    .locals 4

    .line 417
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    aget-object v0, v0, v1

    .line 418
    invoke-static {p0, v0}, Lcom/datfooldive/ffcollection/GameCatalog;->inspect(Landroid/content/Context;Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Lcom/datfooldive/ffcollection/GameCatalog$Status;

    move-result-object v1

    .line 419
    iget-boolean v2, v1, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    if-nez v2, :cond_0

    return-void

    .line 420
    :cond_0
    iget-object v2, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    iput-object v2, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->lastLaunchedFolder:Ljava/lang/String;

    .line 421
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/datfooldive/ffcollection/GameActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 422
    const-string v3, "game_id"

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 423
    iget-object v0, v1, Lcom/datfooldive/ffcollection/GameCatalog$Status;->directory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "game_dir"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 424
    invoke-virtual {p0, v2}, Lcom/datfooldive/ffcollection/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private makeCornerIconButton(ILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4

    .line 324
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 325
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 326
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 p1, 0x2

    .line 327
    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 328
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 329
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x24

    invoke-direct {p0, p2}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result p0

    invoke-direct {p1, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private measureCoverAspect(I)F
    .locals 2

    .line 334
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 335
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 336
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 337
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez p0, :cond_0

    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez p0, :cond_0

    .line 338
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float p0, p0

    iget p1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float p1, p1

    div-float/2addr p0, p1

    return p0

    :cond_0
    const p0, 0x3f2aaaab

    return p0
.end method

.method private refreshPlayButton()V
    .locals 3

    .line 398
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    aget-object v0, v0, v1

    invoke-static {p0, v0}, Lcom/datfooldive/ffcollection/GameCatalog;->inspect(Landroid/content/Context;Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Lcom/datfooldive/ffcollection/GameCatalog$Status;

    move-result-object v0

    .line 399
    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    iget-boolean v2, v0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 400
    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    iget-boolean v2, v0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setClickable(Z)V

    .line 402
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x0

    .line 403
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 404
    iget-boolean v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 405
    const-string v0, "#9E1B24"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 406
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v0

    const-string v2, "#D64B55"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 407
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_0

    .line 409
    :cond_0
    const-string v0, "#2A2830"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 410
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v0

    const-string v2, "#3E3C47"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 411
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    const-string v2, "#6E6C78"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 413
    :goto_0
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->playButton:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private requestStorageIfNeeded()V
    .locals 5

    .line 503
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->storageRequested:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 504
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    .line 505
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v0, :cond_2

    .line 506
    iput-boolean v2, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->storageRequested:Z

    .line 507
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 508
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 509
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 512
    :cond_1
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-nez v1, :cond_3

    .line 513
    invoke-virtual {p0, v3}, Lcom/datfooldive/ffcollection/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    .line 514
    :cond_3
    :goto_1
    iput-boolean v2, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->storageRequested:Z

    const/4 v1, 0x2

    .line 515
    new-array v1, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v1, v4

    aput-object v3, v1, v2

    const/16 v0, 0x3e9

    invoke-virtual {p0, v1, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private updateParallaxTransform()V
    .locals 5

    .line 387
    iget v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->baseShiftX:F

    iget v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltX:F

    add-float/2addr v0, v1

    .line 388
    iget v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltY:F

    .line 389
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->bgLayers:[Landroid/widget/ImageView;

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    if-eqz v4, :cond_0

    .line 391
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setTranslationX(F)V

    .line 392
    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setTranslationY(F)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/datfooldive/ffcollection/LauncherModals;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->dismiss()V

    return-void

    .line 167
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 68
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 69
    const-string p1, "Launcher"

    invoke-static {p0, p1}, Lcom/datfooldive/ffcollection/CrashLogger;->install(Landroid/content/Context;Ljava/lang/String;)V

    .line 71
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x0

    const/16 v1, 0x1e

    if-lt p1, v1, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v2, 0x200

    invoke-virtual {p1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 76
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 77
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, 0x1

    if-lt v2, v1, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :cond_1
    move v1, v3

    .line 79
    :goto_0
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 80
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 82
    const-string p1, "sensor"

    invoke-virtual {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz p1, :cond_2

    .line 84
    invoke-virtual {p1, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->accelSensor:Landroid/hardware/Sensor;

    .line 86
    :cond_2
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->buildLauncherUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/datfooldive/ffcollection/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 87
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->hideSystemBars()V

    .line 88
    invoke-direct {p0, v0, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->applySelection(IZ)V

    .line 90
    const-string p1, "ff_launcher_prefs"

    invoke-virtual {p0, p1, v0}, Lcom/datfooldive/ffcollection/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 91
    const-string v1, "seen_install_guide"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 92
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 93
    iget-object p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    invoke-virtual {p1}, Lcom/datfooldive/ffcollection/LauncherModals;->showGuide()V

    goto :goto_1

    .line 95
    :cond_3
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->requestStorageIfNeeded()V

    .line 99
    :goto_1
    new-instance p1, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/datfooldive/ffcollection/LauncherActivity$$ExternalSyntheticLambda6;-><init>(Lcom/datfooldive/ffcollection/LauncherActivity;)V

    invoke-static {p0, p1}, Lcom/datfooldive/ffcollection/UpdateChecker;->checkOnce(Landroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 137
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/datfooldive/ffcollection/LauncherModals;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p2, 0x4

    if-eq p1, p2, :cond_0

    const/16 p2, 0x6f

    if-eq p1, p2, :cond_0

    const/16 p2, 0x61

    if-ne p1, p2, :cond_1

    .line 140
    :cond_0
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->modals:Lcom/datfooldive/ffcollection/LauncherModals;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->dismiss()V

    :cond_1
    return v1

    :cond_2
    const/16 v0, 0x15

    if-ne p1, v0, :cond_3

    .line 144
    iget v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    if-lez v0, :cond_3

    sub-int/2addr v0, v1

    .line 145
    invoke-direct {p0, v0, v1}, Lcom/datfooldive/ffcollection/LauncherActivity;->applySelection(IZ)V

    return v1

    :cond_3
    const/16 v0, 0x16

    if-ne p1, v0, :cond_4

    .line 148
    iget v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    sget-object v2, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v2, v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_4

    .line 149
    iget p1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->selectedIndex:I

    add-int/2addr p1, v1

    invoke-direct {p0, p1, v1}, Lcom/datfooldive/ffcollection/LauncherActivity;->applySelection(IZ)V

    return v1

    :cond_4
    const/16 v0, 0x60

    if-eq p1, v0, :cond_6

    const/16 v0, 0x42

    if-eq p1, v0, :cond_6

    const/16 v0, 0x17

    if-ne p1, v0, :cond_5

    goto :goto_0

    .line 157
    :cond_5
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 154
    :cond_6
    :goto_0
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->launchSelected()V

    return v1
.end method

.method protected onPause()V
    .locals 1

    .line 116
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 117
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 128
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_0

    .line 130
    invoke-static {p0}, Lcom/datfooldive/ffcollection/GameCatalog;->ensureFoldersExist(Landroid/content/Context;)V

    .line 131
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->refreshPlayButton()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 104
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 105
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->hideSystemBars()V

    .line 106
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->lastLaunchedFolder:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/datfooldive/ffcollection/CrashLogger;->recordLastGameExit(Landroid/content/Context;Ljava/lang/String;)V

    .line 107
    invoke-static {p0}, Lcom/datfooldive/ffcollection/GameCatalog;->ensureFoldersExist(Landroid/content/Context;)V

    .line 108
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->refreshPlayButton()V

    .line 109
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->accelSensor:Landroid/hardware/Sensor;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    .line 110
    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 5

    .line 172
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    .line 173
    :cond_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v1

    const v1, 0x411ccccd    # 9.8f

    div-float/2addr v0, v1

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v2, v3}, Lcom/datfooldive/ffcollection/LauncherActivity;->clamp(FFF)F

    move-result v0

    const/16 v4, 0x12

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v0, v4

    .line 174
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v4, 0x0

    aget p1, p1, v4

    const/high16 v4, 0x40a00000    # 5.0f

    sub-float/2addr p1, v4

    div-float/2addr p1, v1

    invoke-static {p1, v2, v3}, Lcom/datfooldive/ffcollection/LauncherActivity;->clamp(FFF)F

    move-result p1

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    .line 175
    iget v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltX:F

    sub-float/2addr v0, v1

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltX:F

    .line 176
    iget v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltY:F

    sub-float/2addr p1, v0

    mul-float/2addr p1, v2

    add-float/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/LauncherActivity;->tiltY:F

    .line 177
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->updateParallaxTransform()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 122
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherActivity;->hideSystemBars()V

    :cond_0
    return-void
.end method
