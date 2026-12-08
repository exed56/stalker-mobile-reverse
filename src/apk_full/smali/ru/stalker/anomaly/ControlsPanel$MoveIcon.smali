.class final Lru/stalker/anomaly/ControlsPanel$MoveIcon;
.super Landroid/graphics/drawable/Drawable;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ControlsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MoveIcon"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final s:I


# direct methods
.method constructor <init>(I)V
    .locals 2

    .line 748
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 746
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    .line 748
    iput p1, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1, p1, p1}, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->setBounds(IIII)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float p1, p1

    const v1, 0x3db851ec    # 0.09f

    mul-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p1, -0x267fc9

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 752
    iget v0, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    int-to-float v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v4, v1, v2

    int-to-float v1, v0

    const v2, 0x3d75c28f    # 0.06f

    mul-float v5, v1, v2

    int-to-float v1, v0

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v1, v2

    int-to-float v0, v0

    sub-float v7, v0, v5

    .line 753
    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v6, v4

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 754
    iget p1, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    int-to-float p1, p1

    sub-float v6, p1, v5

    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v7, v4

    move v10, v5

    move v5, v4

    move v4, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v10, v5

    move v5, v4

    move v4, v10

    sub-float v6, v4, v1

    add-float v7, v5, v1

    .line 755
    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move p1, v6

    move v6, v7

    add-float v7, v4, v1

    .line 756
    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v10, v7

    move v7, v6

    move v6, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v0, v5

    move v9, v6

    move v2, v7

    .line 757
    iget v5, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    int-to-float v6, v5

    sub-float/2addr v6, v0

    int-to-float v5, v5

    sub-float/2addr v5, v0

    sub-float v7, v5, v1

    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v5, v6

    move v6, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 758
    iget v5, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    int-to-float v6, v5

    sub-float/2addr v6, v0

    int-to-float v5, v5

    sub-float/2addr v5, v0

    sub-float v7, v5, v1

    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v5, v6

    move v6, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 759
    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v7, p1

    move v6, v2

    move v5, v4

    move v4, v0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move p1, v5

    move v5, v4

    move v4, p1

    move p1, v7

    .line 760
    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v7, v5

    move v5, v4

    move v4, v7

    move v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v0, v4

    move v4, v5

    .line 761
    iget v2, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    int-to-float v5, v2

    sub-float/2addr v5, v0

    int-to-float v2, v2

    sub-float/2addr v2, v0

    sub-float v6, v2, v1

    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v7, v5

    move v5, v4

    move v4, v7

    move v7, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v4, v5

    .line 762
    iget p1, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    int-to-float v2, p1

    sub-float/2addr v2, v0

    int-to-float p1, p1

    sub-float/2addr p1, v0

    sub-float v6, p1, v1

    iget-object v8, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->p:Landroid/graphics/Paint;

    move v7, v9

    move v4, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 750
    iget v0, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 749
    iget v0, p0, Lru/stalker/anomaly/ControlsPanel$MoveIcon;->s:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
