.class final Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;
.super Landroid/view/View;
.source "SettingsMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/datfooldive/ffcollection/SettingsMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "FlatSlider"
.end annotation


# instance fields
.field private dragging:Z

.field private final fillPaint:Landroid/graphics/Paint;

.field private final listener:Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;

.field private final max:I

.field private final min:I

.field private final stepSize:I

.field final synthetic this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

.field private final thumbPaint:Landroid/graphics/Paint;

.field private final thumbStroke:Landroid/graphics/Paint;

.field private final trackPaint:Landroid/graphics/Paint;

.field private value:I


# direct methods
.method constructor <init>(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/content/Context;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 551
    iput-object p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    .line 552
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 546
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->trackPaint:Landroid/graphics/Paint;

    .line 547
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->fillPaint:Landroid/graphics/Paint;

    .line 548
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->thumbPaint:Landroid/graphics/Paint;

    .line 549
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->thumbStroke:Landroid/graphics/Paint;

    .line 553
    iput p3, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->min:I

    .line 554
    iput p4, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->max:I

    .line 555
    invoke-static {v0, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->stepSize:I

    .line 556
    invoke-static {p4, p6}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {p3, p4}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->value:I

    .line 557
    iput-object p7, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->listener:Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;

    const p0, -0xd4d4cb

    .line 558
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, -0x4cdfd3

    .line 559
    invoke-virtual {v1, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, -0xa0a08

    .line 560
    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 561
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p0, 0x3fc00000    # 1.5f

    .line 562
    invoke-static {p1, p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->-$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v3, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p0, -0x71e4dc

    .line 563
    invoke-virtual {v3, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private updateFromX(F)V
    .locals 3

    .line 609
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->-$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I

    move-result v0

    int-to-float v0, v0

    .line 610
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr p1, v0

    div-float/2addr p1, v1

    .line 611
    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 612
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->min:I

    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->max:I

    sub-int/2addr v1, v0

    int-to-float v1, v1

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v0, p1

    .line 613
    iget p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->min:I

    sub-int/2addr v0, p1

    int-to-float v0, v0

    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->stepSize:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->stepSize:I

    mul-int/2addr v0, v1

    add-int/2addr p1, v0

    .line 614
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->min:I

    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->max:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 615
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->value:I

    if-eq p1, v0, :cond_0

    .line 616
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->value:I

    .line 617
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->listener:Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;

    invoke-interface {v0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;->accept(I)V

    .line 618
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->invalidate()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    .line 568
    invoke-virtual {v0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 569
    invoke-virtual {v0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 570
    iget-object v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/datfooldive/ffcollection/SettingsMenu;->-$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I

    move-result v3

    int-to-float v6, v3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v6

    sub-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    .line 571
    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 573
    iget-object v5, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v5, v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->-$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I

    move-result v5

    int-to-float v5, v5

    .line 574
    iget v7, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->max:I

    iget v8, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->min:I

    if-le v7, v8, :cond_0

    iget v9, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->value:I

    sub-int/2addr v9, v8

    int-to-float v9, v9

    sub-int/2addr v7, v8

    int-to-float v7, v7

    div-float/2addr v9, v7

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_0
    mul-float/2addr v9, v1

    add-float v11, v6, v9

    mul-float/2addr v5, v3

    sub-float v7, v2, v5

    add-float v8, v6, v1

    add-float v9, v2, v5

    .line 577
    iget-object v10, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->trackPaint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 578
    iget-object v10, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->fillPaint:Landroid/graphics/Paint;

    move v8, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 579
    iget-boolean v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->dragging:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_1

    :cond_1
    iget-object v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    :goto_1
    invoke-static {v1, v4}, Lcom/datfooldive/ffcollection/SettingsMenu;->-$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I

    move-result v1

    int-to-float v1, v1

    .line 580
    iget-boolean v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->dragging:Z

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    const/high16 v5, 0x41b00000    # 22.0f

    goto :goto_2

    :cond_2
    iget-object v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->this$0:Lcom/datfooldive/ffcollection/SettingsMenu;

    const/high16 v5, 0x41900000    # 18.0f

    :goto_2
    invoke-static {v4, v5}, Lcom/datfooldive/ffcollection/SettingsMenu;->-$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v1, v3

    sub-float v13, v8, v1

    mul-float/2addr v4, v3

    sub-float v14, v2, v4

    add-float v15, v8, v1

    add-float v16, v2, v4

    .line 581
    iget-object v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->thumbPaint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v17, v1

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 582
    iget-boolean v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->dragging:Z

    if-eqz v1, :cond_3

    .line 583
    iget-object v0, v0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->thumbStroke:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v17, v0

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 589
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 591
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 592
    iput-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->dragging:Z

    .line 593
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->updateFromX(F)V

    .line 594
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->invalidate()V

    return v1

    :cond_0
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 597
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->updateFromX(F)V

    return v1

    :cond_1
    if-eq v0, v1, :cond_3

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    goto :goto_0

    .line 605
    :cond_2
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    const/4 p1, 0x0

    .line 600
    iput-boolean p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->dragging:Z

    .line 601
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 602
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;->invalidate()V

    return v1
.end method
