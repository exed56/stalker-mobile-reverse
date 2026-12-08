.class final Lru/stalker/anomaly/ControlsPanel$SliderV;
.super Landroid/view/View;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ControlsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SliderV"
.end annotation


# instance fields
.field listener:Lru/stalker/anomaly/ControlsPanel$SlideCb;

.field private final max:I

.field private final min:I

.field private final p:Landroid/graphics/Paint;

.field private value:I


# direct methods
.method constructor <init>(Landroid/content/Context;III)V
    .locals 1

    .line 808
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 807
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    .line 808
    iput p2, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->min:I

    iput p3, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->max:I

    iput p4, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->value:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 810
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float v3, v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v4, v3, v2

    sub-float/2addr v1, v4

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v10, v4, v2

    .line 811
    iget v4, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->value:I

    iget v5, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->min:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget v6, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->max:I

    sub-int/2addr v6, v5

    int-to-float v5, v6

    div-float/2addr v4, v5

    mul-float/2addr v4, v1

    add-float v11, v3, v4

    .line 812
    iget-object v4, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 813
    iget-object v4, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    const v5, 0x29ece7da

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v7, v0, v2

    sub-float v4, v10, v7

    add-float v5, v3, v1

    add-float v6, v10, v7

    .line 814
    iget-object v9, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    move v8, v7

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 815
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    const v1, -0x267fc9

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 816
    iget-object v9, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    move v5, v11

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 817
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    const v3, -0x131826

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p1, v0

    .line 818
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v5, v10, p1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 819
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 820
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v0

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 821
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x40d00000    # 6.5f

    mul-float/2addr v0, p1

    .line 822
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v5, v10, v0, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 825
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    .line 826
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 827
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 828
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr p1, v0

    div-float/2addr p1, v1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 829
    iget v0, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->min:I

    int-to-float v1, v0

    iget v4, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->max:I

    sub-int/2addr v4, v0

    int-to-float v0, v4

    mul-float/2addr p1, v0

    add-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    if-eq v2, v3, :cond_2

    const/4 v0, 0x3

    if-ne v2, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v3

    .line 831
    :goto_1
    iget v1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->value:I

    if-ne p1, v1, :cond_3

    if-eqz v0, :cond_4

    .line 832
    :cond_3
    iput p1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->value:I

    .line 833
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SliderV;->invalidate()V

    .line 834
    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel$SliderV;->listener:Lru/stalker/anomaly/ControlsPanel$SlideCb;

    if-eqz v1, :cond_4

    invoke-interface {v1, p1, v0}, Lru/stalker/anomaly/ControlsPanel$SlideCb;->on(IZ)V

    :cond_4
    return v3
.end method
