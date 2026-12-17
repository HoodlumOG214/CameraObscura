.class public Lcom/datfooldive/ffcollection/GameActivity;
.super Lorg/libsdl/app/SDLActivity;
.source "GameActivity.java"


# static fields
.field static final EXTRA_GAME_DIR:Ljava/lang/String; = "game_dir"

.field static final EXTRA_GAME_ID:Ljava/lang/String; = "game_id"


# instance fields
.field private gameDir:Ljava/lang/String;

.field private gameId:Ljava/lang/String;

.field private iconsUploaded:Z

.field private layoutBar:Lcom/datfooldive/ffcollection/LayoutBar;

.field private final looseAnalog:[B

.field private looseButtons:I

.field private looseLx:I

.field private looseLy:I

.field private looseRx:I

.field private looseRy:I

.field private looseSeen:Z

.field private settingsMenu:Lcom/datfooldive/ffcollection/SettingsMenu;


# direct methods
.method public static synthetic $r8$lambda$1WxlQhQ5E4jvmdieu_h2DkBV-Ag(Lcom/datfooldive/ffcollection/GameActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/GameActivity;->lambda$setLayoutBarVisible$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$9vhXdST0kiW7eyawudkO4jq5qE4(Lcom/datfooldive/ffcollection/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/GameActivity;->lambda$toggleSettingsMenu$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$Kd7WofahbwvIgMuoamlVSU3byWU(Lcom/datfooldive/ffcollection/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/GameActivity;->lambda$exitToLauncher$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$VeUQkwbj16wGuyEaShBQv8vewKw(Lcom/datfooldive/ffcollection/GameActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/GameActivity;->lambda$openSettingsMenu$0()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Lorg/libsdl/app/SDLActivity;-><init>()V

    .line 28
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameDir:Ljava/lang/String;

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    .line 36
    iput v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    const/16 v1, 0x8

    .line 37
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseAnalog:[B

    .line 39
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseSeen:Z

    return-void
.end method

.method private static axisToShort(F)I
    .locals 2

    .line 280
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3da3d70a    # 0.08f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const v0, 0x46fffe00    # 32767.0f

    mul-float/2addr p0, v0

    .line 281
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 v0, 0x7fff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, -0x8000

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private dp(F)I
    .locals 0

    .line 305
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private hideSystemBars()V
    .locals 2

    .line 285
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 286
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 287
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 289
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 290
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void

    .line 294
    :cond_1
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private static isGamepadSource(I)Z
    .locals 2

    and-int/lit16 v0, p0, 0x401

    const/16 v1, 0x401

    if-eq v0, v1, :cond_1

    const v0, 0x1000010

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$exitToLauncher$3()V
    .locals 1

    .line 138
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/datfooldive/ffcollection/GameActivity;->nativeFlushPgo()V

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->finish()V

    .line 140
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method private synthetic lambda$openSettingsMenu$0()V
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->settingsMenu:Lcom/datfooldive/ffcollection/SettingsMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 107
    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->settingsMenu:Lcom/datfooldive/ffcollection/SettingsMenu;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->openMenu()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$setLayoutBarVisible$2(Z)V
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->layoutBar:Lcom/datfooldive/ffcollection/LayoutBar;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 123
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->showBar()V

    return-void

    .line 124
    :cond_0
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->hideBar()V

    :cond_1
    return-void
.end method

.method private synthetic lambda$toggleSettingsMenu$1()V
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->settingsMenu:Lcom/datfooldive/ffcollection/SettingsMenu;

    if-eqz p0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleMenu()V

    :cond_0
    return-void
.end method

.method private static native nativeFlushPgo()V
.end method

.method private static native nativeSetLoosePad(I[BIIIIZ)V
.end method

.method private setupOverlays()V
    .locals 3

    .line 85
    sget-object v0, Lcom/datfooldive/ffcollection/GameActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    new-instance v0, Lcom/datfooldive/ffcollection/LayoutBar;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/LayoutBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->layoutBar:Lcom/datfooldive/ffcollection/LayoutBar;

    .line 89
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 91
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xe

    .line 92
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 93
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/GameActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 94
    sget-object v1, Lcom/datfooldive/ffcollection/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/datfooldive/ffcollection/GameActivity;->layoutBar:Lcom/datfooldive/ffcollection/LayoutBar;

    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/SettingsMenu;-><init>(Lcom/datfooldive/ffcollection/GameActivity;)V

    iput-object v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->settingsMenu:Lcom/datfooldive/ffcollection/SettingsMenu;

    .line 98
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 100
    sget-object v1, Lcom/datfooldive/ffcollection/GameActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->settingsMenu:Lcom/datfooldive/ffcollection/SettingsMenu;

    invoke-virtual {v1, p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private updateLooseKey(IZ)Z
    .locals 5

    const/16 v0, 0x60

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq p1, v0, :cond_3

    const/16 v0, 0x61

    if-eq p1, v0, :cond_2

    const/16 v0, 0x63

    const/4 v4, 0x2

    if-eq p1, v0, :cond_1

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    return v2

    :pswitch_0
    const/16 v4, 0x20

    goto :goto_0

    :pswitch_1
    const/16 v4, 0x10

    goto :goto_0

    :pswitch_2
    const/16 v4, 0x80

    goto :goto_0

    :pswitch_3
    const/16 v4, 0x40

    goto :goto_0

    :pswitch_4
    const/4 v4, 0x7

    goto :goto_1

    :pswitch_5
    const/4 v4, 0x6

    goto :goto_1

    :pswitch_6
    const/4 v4, 0x5

    goto :goto_1

    :pswitch_7
    const/16 v4, 0x8

    goto :goto_0

    :pswitch_8
    move v4, v0

    goto :goto_0

    :pswitch_9
    move v4, v1

    :goto_0
    :pswitch_a
    move v0, v3

    goto :goto_3

    :cond_0
    const/4 v4, 0x3

    :cond_1
    :goto_1
    move v0, v4

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    :pswitch_b
    move v4, v2

    goto :goto_3

    :cond_3
    move v0, v2

    move v4, v0

    :goto_3
    if-eqz v4, :cond_5

    if-eqz p2, :cond_4

    .line 265
    iget p1, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    or-int/2addr p1, v4

    iput p1, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    goto :goto_4

    .line 266
    :cond_4
    iget p1, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    not-int v4, v4

    and-int/2addr p1, v4

    iput p1, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    :cond_5
    :goto_4
    if-ltz v0, :cond_7

    .line 269
    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseAnalog:[B

    if-eqz p2, :cond_6

    move v2, v3

    :cond_6
    aput-byte v2, p0, v0

    :cond_7
    return v1

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_9
        :pswitch_a
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x66
        :pswitch_6
        :pswitch_b
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 212
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    invoke-static {v0}, Lcom/datfooldive/ffcollection/GameActivity;->isGamepadSource(I)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    const/4 v0, 0x0

    .line 213
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-static {v2}, Lcom/datfooldive/ffcollection/GameActivity;->axisToShort(F)I

    move-result v2

    iput v2, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseLx:I

    const/4 v2, 0x1

    .line 214
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    neg-float v3, v3

    invoke-static {v3}, Lcom/datfooldive/ffcollection/GameActivity;->axisToShort(F)I

    move-result v3

    iput v3, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseLy:I

    const/16 v3, 0xb

    .line 215
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/16 v4, 0xe

    .line 216
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    .line 217
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x3c23d70a    # 0.01f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v6

    if-gez v5, :cond_0

    const/16 v3, 0xc

    .line 218
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/16 v4, 0xd

    .line 219
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    .line 221
    :cond_0
    invoke-static {v3}, Lcom/datfooldive/ffcollection/GameActivity;->axisToShort(F)I

    move-result v3

    iput v3, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseRx:I

    neg-float v3, v4

    .line 222
    invoke-static {v3}, Lcom/datfooldive/ffcollection/GameActivity;->axisToShort(F)I

    move-result v3

    iput v3, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseRy:I

    const/16 v3, 0x11

    .line 224
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/16 v4, 0x17

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/16 v4, 0x12

    .line 225
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    const/16 v5, 0x16

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 226
    iget-object v5, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseAnalog:[B

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v7, 0x0

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-byte v3, v3

    const/4 v9, 0x6

    aput-byte v3, v5, v9

    .line 227
    iget-object v3, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseAnalog:[B

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-byte v4, v4

    const/4 v5, 0x7

    aput-byte v4, v3, v5

    const/16 v3, 0xf

    .line 229
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/16 v4, 0x10

    .line 230
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    .line 231
    iget v5, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    and-int/lit8 v5, v5, -0x10

    const/high16 v6, -0x41000000    # -0.5f

    cmpg-float v7, v4, v6

    if-gez v7, :cond_1

    move v7, v2

    goto :goto_0

    :cond_1
    move v7, v0

    :goto_0
    or-int/2addr v5, v7

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v7

    if-lez v4, :cond_2

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    or-int/2addr v1, v5

    cmpg-float v4, v3, v6

    if-gez v4, :cond_3

    const/4 v4, 0x4

    goto :goto_2

    :cond_3
    move v4, v0

    :goto_2
    or-int/2addr v1, v4

    cmpl-float v3, v3, v7

    if-lez v3, :cond_4

    const/16 v0, 0x8

    :cond_4
    or-int v3, v1, v0

    .line 235
    iput v3, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    .line 236
    iput-boolean v2, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseSeen:Z

    .line 237
    iget-object v4, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseAnalog:[B

    iget v5, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseLx:I

    iget v6, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseLy:I

    iget v7, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseRx:I

    iget v8, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseRy:I

    const/4 v9, 0x1

    invoke-static/range {v3 .. v9}, Lcom/datfooldive/ffcollection/GameActivity;->nativeSetLoosePad(I[BIIIIZ)V

    .line 239
    :cond_5
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 9

    .line 200
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v0

    invoke-static {v0}, Lcom/datfooldive/ffcollection/GameActivity;->isGamepadSource(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 201
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 202
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-direct {p0, v2, v0}, Lcom/datfooldive/ffcollection/GameActivity;->updateLooseKey(IZ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 203
    iput-boolean v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseSeen:Z

    .line 204
    iget v2, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseButtons:I

    iget-object v3, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseAnalog:[B

    iget v4, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseLx:I

    iget v5, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseLy:I

    iget v6, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseRx:I

    iget v7, p0, Lcom/datfooldive/ffcollection/GameActivity;->looseRy:I

    const/4 v8, 0x1

    invoke-static/range {v2 .. v8}, Lcom/datfooldive/ffcollection/GameActivity;->nativeSetLoosePad(I[BIIIIZ)V

    .line 207
    :cond_1
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public exitToLauncher()V
    .locals 1

    .line 137
    new-instance v0, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda1;-><init>(Lcom/datfooldive/ffcollection/GameActivity;)V

    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method exportSaves()V
    .locals 1

    .line 150
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->gameFolder()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/datfooldive/ffcollection/SaveTransfer;->requestExport(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method gameFolder()Ljava/lang/String;
    .locals 1

    .line 145
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    :goto_0
    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    return-object p0

    :cond_0
    sget-object p0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    goto :goto_0
.end method

.method protected getArguments()[Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    .line 48
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "--game"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "--dir"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameDir:Ljava/lang/String;

    aput-object p0, v0, v1

    return-object v0
.end method

.method protected getLibraries()[Ljava/lang/String;
    .locals 2

    const/4 p0, 0x2

    .line 43
    new-array p0, p0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "SDL3"

    aput-object v1, p0, v0

    const/4 v0, 0x1

    const-string v1, "main"

    aput-object v1, p0, v0

    return-object p0
.end method

.method importSaves()V
    .locals 0

    .line 154
    invoke-static {p0}, Lcom/datfooldive/ffcollection/SaveTransfer;->requestImport(Landroid/app/Activity;)V

    return-void
.end method

.method public loadLibraries()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/UnsatisfiedLinkError;,
            Ljava/lang/SecurityException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 70
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->loadLibraries()V

    .line 71
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    if-nez v0, :cond_1

    .line 72
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    :goto_0
    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    .line 73
    invoke-static {p0, v0}, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->loadAll(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    :cond_1
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/16 v0, 0x5ae1

    if-eq p1, v0, :cond_1

    const/16 v1, 0x5ae2

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/libsdl/app/SDLActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void

    :cond_1
    :goto_0
    const/4 v1, -0x1

    if-ne p2, v1, :cond_4

    if-eqz p3, :cond_4

    .line 160
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    if-ne p1, v0, :cond_3

    .line 162
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->gameFolder()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/datfooldive/ffcollection/SaveTransfer;->export(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;)V

    return-void

    .line 165
    :cond_3
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->gameFolder()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    new-instance p3, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda0;-><init>(Lcom/datfooldive/ffcollection/GameActivity;)V

    invoke-static {p0, p1, p2, p3}, Lcom/datfooldive/ffcollection/SaveTransfer;->importFrom(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/Runnable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 53
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 55
    const-string v1, "game_id"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 56
    const-string v2, "game_dir"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_0

    .line 57
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    :cond_0
    if-eqz v0, :cond_1

    .line 58
    iput-object v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameDir:Ljava/lang/String;

    .line 60
    :cond_1
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    :goto_0
    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    .line 61
    invoke-static {p0, v0}, Lcom/datfooldive/ffcollection/CrashLogger;->install(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x6

    .line 62
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/GameActivity;->setRequestedOrientation(I)V

    .line 63
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onCreate(Landroid/os/Bundle;)V

    .line 64
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/GameActivity;->hideSystemBars()V

    .line 65
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/GameActivity;->setupOverlays()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 190
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/GameActivity;->iconsUploaded:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/datfooldive/ffcollection/GameActivity;->nativeFlushPgo()V

    .line 191
    :cond_0
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->isFinishing()Z

    move-result v0

    .line 192
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onDestroy()V

    if-eqz v0, :cond_1

    .line 194
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    :cond_1
    return-void
.end method

.method public onLowMemory()V
    .locals 2

    .line 174
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onLowMemory()V

    .line 175
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    :goto_0
    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    .line 176
    const-string v1, "onLowMemory() received from Android"

    invoke-static {p0, v0, v1}, Lcom/datfooldive/ffcollection/CrashLogger;->logEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 3

    .line 181
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onTrimMemory(I)V

    const/16 v0, 0xf

    if-lt p1, v0, :cond_1

    .line 183
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/GameActivity;->gameId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    :goto_0
    iget-object v0, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTrimMemory(level="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ") critical memory pressure"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/datfooldive/ffcollection/CrashLogger;->logEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 131
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 132
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/GameActivity;->hideSystemBars()V

    :cond_0
    return-void
.end method

.method public openSettingsMenu()V
    .locals 1

    .line 105
    new-instance v0, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda2;-><init>(Lcom/datfooldive/ffcollection/GameActivity;)V

    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setLayoutBarVisible(Z)V
    .locals 1

    .line 121
    new-instance v0, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda3;-><init>(Lcom/datfooldive/ffcollection/GameActivity;Z)V

    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setOrientationBis(IIZLjava/lang/String;)V
    .locals 0

    .line 81
    const-string p4, "LandscapeLeft LandscapeRight"

    invoke-super {p0, p1, p2, p3, p4}, Lorg/libsdl/app/SDLActivity;->setOrientationBis(IIZLjava/lang/String;)V

    return-void
.end method

.method public toggleSettingsMenu()V
    .locals 1

    .line 113
    new-instance v0, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/GameActivity$$ExternalSyntheticLambda4;-><init>(Lcom/datfooldive/ffcollection/GameActivity;)V

    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
