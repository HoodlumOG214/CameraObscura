.class final Lcom/datfooldive/ffcollection/LayoutBar;
.super Landroid/widget/LinearLayout;
.source "LayoutBar.java"


# static fields
.field private static final BIGGER:I = 0x2

.field private static final CANCEL:I = 0x4

.field private static final DONE:I = 0x5

.field private static final HIDE:I = 0x3

.field private static final REFRESH_MS:J = 0xa0L

.field private static final RESET:I = 0x0

.field private static final SMALLER:I = 0x1


# instance fields
.field private final bigger:Landroid/widget/TextView;

.field private final handler:Landroid/os/Handler;

.field private final hide:Landroid/widget/TextView;

.field private final picked:Landroid/widget/TextView;

.field private final refresher:Ljava/lang/Runnable;

.field private shown:Z

.field private final smaller:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$2Uf-v2xLVb93b4jzqvn3JtIs_xU(Lcom/datfooldive/ffcollection/LayoutBar;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/LayoutBar;->lambda$makeButton$0(ILandroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcom/datfooldive/ffcollection/LayoutBar;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lcom/datfooldive/ffcollection/LayoutBar;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcom/datfooldive/ffcollection/LayoutBar;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->refresh()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 45
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->handler:Landroid/os/Handler;

    .line 35
    new-instance v0, Lcom/datfooldive/ffcollection/LayoutBar$1;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/LayoutBar$1;-><init>(Lcom/datfooldive/ffcollection/LayoutBar;)V

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->refresher:Ljava/lang/Runnable;

    const/4 v0, 0x1

    .line 46
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->setOrientation(I)V

    .line 47
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->setGravity(I)V

    const/16 v1, 0x8

    .line 48
    invoke-virtual {p0, v1}, Lcom/datfooldive/ffcollection/LayoutBar;->setVisibility(I)V

    .line 50
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 51
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 52
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/16 v2, 0x10

    .line 53
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 54
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0x11efefec

    const v3, -0xc5c5bc

    .line 55
    invoke-direct {p0, v2, v3}, Lcom/datfooldive/ffcollection/LayoutBar;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 58
    const-string v2, "RESET"

    invoke-direct {p0, v2, p1, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x44

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LayoutBar;->btnParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    const-string v2, "\u2212"

    invoke-direct {p0, v2, v0, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/datfooldive/ffcollection/LayoutBar;->smaller:Landroid/widget/TextView;

    .line 60
    const-string v4, "+"

    const/4 v5, 0x2

    invoke-direct {p0, v4, v5, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/datfooldive/ffcollection/LayoutBar;->bigger:Landroid/widget/TextView;

    const/high16 v6, 0x41900000    # 18.0f

    .line 61
    invoke-virtual {v2, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 62
    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v5, 0x2a

    .line 63
    invoke-direct {p0, v5}, Lcom/datfooldive/ffcollection/LayoutBar;->btnParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-direct {p0, v5}, Lcom/datfooldive/ffcollection/LayoutBar;->btnParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    const-string v2, "HIDE"

    const/4 v4, 0x3

    invoke-direct {p0, v2, v4, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/datfooldive/ffcollection/LayoutBar;->hide:Landroid/widget/TextView;

    .line 66
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LayoutBar;->btnParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    const-string v2, "CANCEL"

    const/4 v4, 0x4

    invoke-direct {p0, v2, v4, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x48

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/LayoutBar;->btnParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    const-string v2, "DONE"

    const/4 v4, 0x5

    invoke-direct {p0, v2, v4, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LayoutBar;->btnParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0xd0d0b

    .line 71
    const-string v2, ""

    invoke-direct {p0, v2, v0, v1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeText(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->picked:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    const/high16 v3, 0x40800000    # 4.0f

    .line 72
    invoke-virtual {v0, v3, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 73
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result v1

    invoke-virtual {v0, p1, v1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 74
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->addView(Landroid/view/View;)V

    return-void
.end method

.method private box(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 139
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 140
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 141
    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private btnParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 125
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result p1

    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 126
    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/LayoutBar;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object v0
.end method

.method private dp(F)I
    .locals 0

    .line 146
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->getResources()Landroid/content/res/Resources;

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

.method private synthetic lambda$makeButton$0(ILandroid/view/View;)V
    .locals 0

    .line 118
    invoke-static {p1}, Lcom/datfooldive/ffcollection/LayoutBar;->nativeAction(I)V

    .line 119
    iget-boolean p1, p0, Lcom/datfooldive/ffcollection/LayoutBar;->shown:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->refresh()V

    :cond_0
    return-void
.end method

.method private makeButton(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 5

    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0xd0d0b

    .line 109
    invoke-direct {p0, p1, v0, v1}, Lcom/datfooldive/ffcollection/LayoutBar;->makeText(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 110
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x0

    .line 111
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 112
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v2, 0x10100a7

    .line 113
    filled-new-array {v2}, [I

    move-result-object v2

    const v3, -0xcacac0

    const v4, -0xc5c5bc

    invoke-direct {p0, v3, v4}, Lcom/datfooldive/ffcollection/LayoutBar;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 114
    new-array v2, v0, [I

    if-eqz p3, :cond_0

    const p3, -0x71e4dc

    goto :goto_0

    :cond_0
    const p3, -0xe0e0da

    :goto_0
    invoke-direct {p0, p3, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {v1, v2, p3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 115
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p3, 0x1

    .line 116
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 117
    new-instance p3, Lcom/datfooldive/ffcollection/LayoutBar$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/datfooldive/ffcollection/LayoutBar$$ExternalSyntheticLambda0;-><init>(Lcom/datfooldive/ffcollection/LayoutBar;I)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private makeText(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 131
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 133
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 134
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private static native nativeAction(I)V
.end method

.method private static native nativeState()[Ljava/lang/String;
.end method

.method private refresh()V
    .locals 7

    .line 92
    invoke-static {}, Lcom/datfooldive/ffcollection/LayoutBar;->nativeState()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 93
    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    goto/16 :goto_7

    :cond_0
    const/4 v1, 0x0

    .line 97
    aget-object v2, v0, v1

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v1

    .line 98
    :goto_0
    aget-object v3, v0, v3

    const-string v4, "1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x2

    .line 99
    aget-object v5, v0, v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 100
    iget-object v5, p0, Lcom/datfooldive/ffcollection/LayoutBar;->picked:Landroid/widget/TextView;

    if-eqz v2, :cond_2

    aget-object v0, v0, v1

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->picked:Landroid/widget/TextView;

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x4

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 102
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->smaller:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v5, 0x3eb33333    # 0.35f

    if-eqz v2, :cond_4

    move v6, v1

    goto :goto_3

    :cond_4
    move v6, v5

    :goto_3
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 103
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->bigger:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    move v2, v1

    goto :goto_4

    :cond_5
    move v2, v5

    :goto_4
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 104
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->hide:Landroid/widget/TextView;

    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    move v1, v5

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 105
    iget-object p0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->hide:Landroid/widget/TextView;

    if-eqz v4, :cond_7

    const-string v0, "SHOW"

    goto :goto_6

    :cond_7
    const-string v0, "HIDE"

    :goto_6
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 94
    :cond_8
    :goto_7
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->hideBar()V

    return-void
.end method


# virtual methods
.method hideBar()V
    .locals 2

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->shown:Z

    .line 87
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LayoutBar;->refresher:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/16 v0, 0x8

    .line 88
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->setVisibility(I)V

    return-void
.end method

.method showBar()V
    .locals 2

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->shown:Z

    const/4 v0, 0x0

    .line 79
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/LayoutBar;->setVisibility(I)V

    .line 80
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/LayoutBar;->bringToFront()V

    .line 81
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/LayoutBar;->refresher:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 82
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/LayoutBar;->refresher:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
