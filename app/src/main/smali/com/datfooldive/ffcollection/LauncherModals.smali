.class final Lcom/datfooldive/ffcollection/LauncherModals;
.super Ljava/lang/Object;
.source "LauncherModals.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/datfooldive/ffcollection/LauncherModals$Mode;
    }
.end annotation


# static fields
.field private static final COL_ACCENT:I = -0x61e4dc

.field private static final COL_BACKDROP:I = -0x33fafbf8

.field private static final COL_CARD:I = -0xbeff1eb

.field private static final COL_DIM:I = -0x828776

.field private static final COL_DIVIDER:I = 0x1fffffff

.field private static final COL_LINK:I = -0x17958d

.field private static final COL_MUTED:I = -0x474c3c

.field private static final COL_TEXT:I = -0xb0b0a


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final card:Landroid/widget/LinearLayout;

.field private indonesian:Z

.field private mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

.field private final onDismiss:Ljava/lang/Runnable;

.field private final overlay:Landroid/widget/FrameLayout;

.field private pendingUpdate:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

.field private update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;


# direct methods
.method public static synthetic $r8$lambda$0_X4REeVMMXIqM6EGMm-9xEW78E(Lcom/datfooldive/ffcollection/LauncherModals;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$makeFooter$8(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8WeXKn8352ybF-YWcNoC4Vt_GE0(Lcom/datfooldive/ffcollection/LauncherModals;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$makeHeader$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$8lG5ooKZj9otbHMEK-HK2FyPGGU(Lcom/datfooldive/ffcollection/LauncherModals;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$new$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DnU9Agqtqixdm019dDlQUouN7-g(Lcom/datfooldive/ffcollection/LauncherModals;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$makeHeader$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$Iie2tUEUGCUnWNKyMKxbP2r_rxc(Lcom/datfooldive/ffcollection/LauncherModals;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$makeHeader$5(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y573Gsn-msk3bqghf79v4dOpGhA(Lcom/datfooldive/ffcollection/LauncherModals;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$dismiss$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$ivE5lREoPDUs-1gfXaWcP97l6bk(Lcom/datfooldive/ffcollection/LauncherModals;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$buildUpdateContent$2(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yvHSeNBp3TZZEtYXF0so6VEuylA(Lcom/datfooldive/ffcollection/LauncherModals;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/LauncherModals;->lambda$makeCreditRow$7(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V
    .locals 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    .line 45
    iput-object p1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    .line 46
    iput-object p3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->onDismiss:Ljava/lang/Runnable;

    .line 47
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p3

    .line 48
    const-string v0, "id"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string v0, "in"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p3, v1

    :goto_1
    iput-boolean p3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    .line 50
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    const v0, -0x33fafbf8    # -3.486928E7f

    .line 51
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/16 v0, 0x8

    .line 52
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 53
    invoke-virtual {p3, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 54
    invoke-virtual {p3, v1}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 55
    new-instance v0, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda5;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;)V

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    .line 58
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 59
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const v1, -0xbeff1eb

    .line 60
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v1, 0x12

    .line 61
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 63
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 64
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v2, 0x21c

    .line 65
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    int-to-float v1, v1

    const v3, 0x3f570a3d    # 0.84f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x154

    .line 66
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p0

    int-to-float p1, p1

    mul-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 68
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v1, p0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p0, 0x11

    .line 69
    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 70
    invoke-virtual {p3, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildGuideContent()V
    .locals 6

    .line 197
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_0

    const-string v1, "PANDUAN INSTALL"

    goto :goto_0

    :cond_0
    const-string v1, "INSTALL GUIDE"

    :goto_0
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeDivider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 201
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 202
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 203
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x16

    .line 204
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v5

    invoke-virtual {v2, v3, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 206
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    const-string v3, "Fatal Frame: /FF-Collection/FatalFrame/\nFatal Frame II: /FF-Collection/FatalFrame2/"

    if-eqz v1, :cond_1

    .line 207
    const-string v1, "1. Izinkan Akses Penyimpanan"

    const-string v4, "Aktifkan izin Akses Semua File agar folder game bisa terbaca."

    invoke-direct {p0, v1, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    const-string v1, "2. Siapkan File Game"

    const-string v4, "Siapkan file ISO atau hasil ekstrak game Xbox Original. File game tidak termasuk dalam aplikasi ini."

    invoke-direct {p0, v1, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    const-string v1, "3. Salin ke Folder"

    invoke-direct {p0, v1, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    const-string v1, "4. Mainkan"

    const-string v3, "Pilih game lalu tekan Play."

    invoke-direct {p0, v1, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 217
    :cond_1
    const-string v1, "1. Grant Storage Permission"

    const-string v4, "Allow All Files Access so the app can read your game folders."

    invoke-direct {p0, v1, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    const-string v1, "2. Prepare Game Files"

    const-string v4, "Use your own Original Xbox ISO or extracted game files. No game files are included."

    invoke-direct {p0, v1, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    const-string v1, "3. Copy to Folder"

    invoke-direct {p0, v1, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    const-string v1, "4. Play"

    const-string v3, "Select a game and tap Play."

    invoke-direct {p0, v1, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 229
    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeDivider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_2

    const-string v1, "MENGERTI"

    goto :goto_2

    :cond_2
    const-string v1, "GOT IT"

    :goto_2
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeFooter(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildInfoContent()V
    .locals 6

    .line 237
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_0

    const-string v1, "TENTANG & KREDIT"

    goto :goto_0

    :cond_0
    const-string v1, "ABOUT & CREDITS"

    :goto_0
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeDivider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 241
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 242
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 243
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x16

    .line 244
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v5

    invoke-virtual {v2, v3, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 247
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_1

    .line 248
    const-string v1, "Port native Android untuk Fatal Frame dan Fatal Frame II versi Original Xbox."

    goto :goto_1

    .line 249
    :cond_1
    const-string v1, "Native Android port of Original Xbox Fatal Frame and Fatal Frame II."

    .line 246
    :goto_1
    const-string v3, "Fatal Frame"

    invoke-direct {p0, v3, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_2

    const-string v1, "Game"

    goto :goto_2

    :cond_2
    const-string v1, "Games"

    :goto_2
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x4

    .line 252
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    invoke-direct {p0, v3, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeGameRow(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0xc

    .line 253
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    const-string v3, "Fatal Frame II: Crimson Butterfly"

    invoke-direct {p0, v3, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeGameRow(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_3

    const-string v1, "Kredit"

    goto :goto_3

    :cond_3
    const-string v1, "Credits"

    :goto_3
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    const-string v1, "github.com/datfooldive"

    const-string v3, "https://github.com/datfooldive"

    const-string v4, "datfooldive"

    invoke-direct {p0, v4, v1, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->makeCreditRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    const-string v1, "github.com/PotatoRecomp"

    const-string v3, "https://github.com/PotatoRecomp"

    const-string v4, "PotatoRecomp"

    invoke-direct {p0, v4, v1, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->makeCreditRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 266
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 267
    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeDivider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v1, :cond_4

    const-string v1, "TUTUP"

    goto :goto_4

    :cond_4
    const-string v1, "CLOSE"

    :goto_4
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->makeFooter(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildUpdateContent()V
    .locals 8

    .line 137
    const-string v0, ""

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v2, :cond_0

    const-string v2, "UPDATE TERSEDIA"

    goto :goto_0

    :cond_0
    const-string v2, "UPDATE AVAILABLE"

    :goto_0
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->makeHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeDivider()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 141
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 142
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x16

    .line 144
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-direct {p0, v5}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v6

    const/16 v7, 0xe

    invoke-direct {p0, v7}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v4, 0x0

    .line 148
    :try_start_0
    iget-object v5, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-object v5, v0

    .line 151
    :goto_1
    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    iget-object v6, v6, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    iget-object v6, v6, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 153
    iget-boolean v7, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v7, :cond_2

    const-string v7, "Versi baru"

    goto :goto_3

    :cond_2
    const-string v7, "New version"

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    iget-boolean v6, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v6, :cond_3

    .line 155
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Versi terpasang: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ". Update bersifat opsional, kamu bisa tetap bermain."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    .line 156
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Installed: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ". Updating is optional, you can keep playing."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 152
    :goto_4
    invoke-direct {p0, v0, v5}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->notesId:Ljava/lang/String;

    goto :goto_5

    :cond_4
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    iget-object v0, v0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->notesEn:Ljava/lang/String;

    :goto_5
    if-eqz v0, :cond_6

    .line 158
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    .line 159
    iget-boolean v5, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v5, :cond_5

    const-string v5, "Yang baru"

    goto :goto_6

    :cond_5
    const-string v5, "What\'s new"

    :goto_6
    invoke-direct {p0, v5, v0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    :cond_6
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 163
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeDivider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v0, :cond_7

    const-string v0, "NANTI"

    goto :goto_7

    :cond_7
    const-string v0, "LATER"

    :goto_7
    invoke-direct {p0, v0}, Lcom/datfooldive/ffcollection/LauncherModals;->makeFooter(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 168
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v3, -0xd5d7d0

    .line 169
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const v3, -0x474c3c

    .line 170
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 173
    const-string v3, "DOWNLOAD"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 174
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x2

    const/high16 v4, 0x41400000    # 12.0f

    .line 175
    invoke-virtual {v1, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 176
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v3, 0x3da3d70a    # 0.08f

    .line 177
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v3, 0x11

    .line 178
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    const/16 v4, 0x9

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const v2, -0x61e4dc

    .line 180
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 181
    iget-object v2, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    iget-object v2, v2, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->url:Ljava/lang/String;

    .line 182
    new-instance v3, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda7;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    .line 191
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 192
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 452
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    .line 453
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    .line 452
    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private synthetic lambda$buildUpdateContent$2(Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 184
    :try_start_0
    iget-object p2, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p2, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    :catch_0
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->dismiss()V

    return-void
.end method

.method private synthetic lambda$dismiss$1()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 109
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->onDismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->pendingUpdate:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 112
    iput-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->pendingUpdate:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    .line 113
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LauncherModals;->showUpdate(Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V

    :cond_1
    return-void
.end method

.method private synthetic lambda$makeCreditRow$7(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 415
    :try_start_0
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private synthetic lambda$makeFooter$8(Landroid/view/View;)V
    .locals 0

    .line 439
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->dismiss()V

    return-void
.end method

.method private synthetic lambda$makeHeader$3()V
    .locals 1

    .line 295
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 296
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    .line 297
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->rebuild()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$makeHeader$4()V
    .locals 1

    .line 301
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 302
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    .line 303
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->rebuild()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$makeHeader$5(Landroid/view/View;)V
    .locals 0

    .line 317
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->dismiss()V

    return-void
.end method

.method static synthetic lambda$makeLangButton$6(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 333
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$new$0(Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->dismiss()V

    return-void
.end method

.method private makeCreditRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 7

    .line 392
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 393
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 394
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 395
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x6

    .line 397
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 398
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 400
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 401
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x474c3c

    .line 402
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v3, 0x41380000    # 11.5f

    .line 403
    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 404
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 407
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x17958d

    .line 408
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 409
    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 410
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 411
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaintFlags()I

    move-result p2

    const/16 v3, 0x8

    or-int/2addr p2, v3

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 412
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p1

    invoke-virtual {v2, p2, v3, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 413
    new-instance p1, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, p3}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda4;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 419
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private makeDivider()Landroid/view/View;
    .locals 3

    .line 445
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x1fffffff

    .line 446
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 447
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeFooter(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 425
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 426
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800015

    .line 427
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x14

    .line 428
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 430
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 431
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 432
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    .line 433
    invoke-virtual {v1, p1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 434
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, 0x3da3d70a    # 0.08f

    .line 435
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 p1, 0x11

    .line 436
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0x16

    .line 437
    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p1

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v4, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const p1, -0x61e4dc

    .line 438
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 439
    new-instance p1, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda8;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 440
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private makeGameRow(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 2

    .line 380
    new-instance v0, Landroid/widget/TextView;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 381
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x474c3c

    .line 382
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x2

    const/high16 p1, 0x41380000    # 11.5f

    .line 383
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 384
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, p1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 386
    iput p2, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 387
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeHeader(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 7

    .line 275
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 276
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 277
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x16

    .line 278
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 280
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 281
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xb0b0a

    .line 282
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41580000    # 13.5f

    const/4 v4, 0x2

    .line 283
    invoke-virtual {v3, v4, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 284
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, 0x3dcccccd    # 0.1f

    .line 285
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 286
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {p1, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {p1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 289
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 290
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 291
    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v5

    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0xe4e7dc

    .line 292
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 294
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    xor-int/lit8 v1, v1, 0x1

    new-instance v2, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda1;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;)V

    const-string v3, "EN"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->makeLangButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 300
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->indonesian:Z

    new-instance v2, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda2;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;)V

    const-string v3, "ID"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->makeLangButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 308
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 309
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    new-instance p1, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {p1, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 312
    const-string v1, "\u2715"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x474c3c

    .line 313
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41700000    # 15.0f

    .line 314
    invoke-virtual {p1, v4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v1, 0x11

    .line 315
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x6

    .line 316
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 317
    new-instance v1, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda3;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 318
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private makeLangButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 4

    .line 324
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 325
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41300000    # 11.0f

    .line 326
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 327
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, 0x3d75c28f    # 0.06f

    .line 328
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 p1, 0x11

    .line 329
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p2, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, -0x696f5c

    .line 330
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0xb

    .line 331
    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p0

    invoke-virtual {v0, v1, v3, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p2, :cond_1

    const p0, -0x61e4dc

    .line 332
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 333
    :cond_1
    new-instance p0, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda0;

    invoke-direct {p0, p3}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 366
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 367
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xb0b0a

    .line 368
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    const/4 v1, 0x2

    .line 369
    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 370
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 371
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 373
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/4 v1, 0x6

    .line 374
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 375
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeStep(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 4

    .line 338
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 339
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 341
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 342
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xb0b0a

    .line 343
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    const/4 v2, 0x2

    .line 344
    invoke-virtual {v1, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 345
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 346
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    new-instance p1, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->activity:Landroid/app/Activity;

    invoke-direct {p1, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 349
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x474c3c

    .line 350
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41380000    # 11.5f

    .line 351
    invoke-virtual {p1, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 352
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 353
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x3

    .line 355
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result v3

    iput v3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 356
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0xc

    .line 360
    invoke-direct {p0, p2}, Lcom/datfooldive/ffcollection/LauncherModals;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 361
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private openOverlay()V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 120
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 121
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 122
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xa0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private rebuild()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 127
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->GUIDE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    if-ne v0, v1, :cond_0

    .line 128
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->buildGuideContent()V

    return-void

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->INFO:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    if-ne v0, v1, :cond_1

    .line 130
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->buildInfoContent()V

    return-void

    .line 131
    :cond_1
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->UPDATE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    if-eqz v0, :cond_2

    .line 132
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->buildUpdateContent()V

    :cond_2
    return-void
.end method


# virtual methods
.method dismiss()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    if-ne v0, v1, :cond_0

    return-void

    .line 106
    :cond_0
    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    .line 107
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x8c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/datfooldive/ffcollection/LauncherModals$$ExternalSyntheticLambda6;-><init>(Lcom/datfooldive/ffcollection/LauncherModals;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 115
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method isOpen()Z
    .locals 1

    .line 77
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method showGuide()V
    .locals 1

    .line 81
    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->GUIDE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    .line 82
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->rebuild()V

    .line 83
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->openOverlay()V

    return-void
.end method

.method showInfo()V
    .locals 1

    .line 87
    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->INFO:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    .line 88
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->rebuild()V

    .line 89
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->openOverlay()V

    return-void
.end method

.method showUpdate(Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    if-eq v0, v1, :cond_0

    .line 95
    iput-object p1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->pendingUpdate:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    return-void

    .line 98
    :cond_0
    iput-object p1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->update:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    .line 99
    sget-object p1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->UPDATE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    iput-object p1, p0, Lcom/datfooldive/ffcollection/LauncherModals;->mode:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    .line 100
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->rebuild()V

    .line 101
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LauncherModals;->openOverlay()V

    return-void
.end method
