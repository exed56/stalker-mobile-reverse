.class final Lru/stalker/anomaly/ModsPage$Stars;
.super Landroid/view/View;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stars"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModsPage$Stars$OnRate;
    }
.end annotation


# instance fields
.field private final input:Z

.field listener:Lru/stalker/anomaly/ModsPage$Stars$OnRate;

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private preview:F

.field private value:F


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 1620
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x40800000    # -1.0f

    .line 1614
    iput p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->preview:F

    .line 1616
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->p:Landroid/graphics/Paint;

    .line 1617
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->path:Landroid/graphics/Path;

    .line 1621
    iput-boolean p2, p0, Lru/stalker/anomaly/ModsPage$Stars;->input:Z

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1622
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModsPage$Stars;->setAlpha(F)V

    return-void
.end method

.method private star(FFF)V
    .locals 8

    .line 1650
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$Stars;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_2

    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    div-double/2addr v1, v3

    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double/2addr v1, v3

    .line 1653
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_0

    move v3, p3

    goto :goto_1

    :cond_0
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, p3

    .line 1654
    :goto_1
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    float-to-double v6, v3

    mul-double/2addr v4, v6

    double-to-float v3, v4

    add-float/2addr v3, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v1, v6

    double-to-float v1, v1

    sub-float v1, p2, v1

    .line 1655
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage$Stars;->path:Landroid/graphics/Path;

    if-nez v0, :cond_1

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    :cond_1
    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1657
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1631
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 1632
    iget v4, p0, Lru/stalker/anomaly/ModsPage$Stars;->preview:F

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-ltz v6, :cond_0

    goto :goto_0

    :cond_0
    iget v4, p0, Lru/stalker/anomaly/ModsPage$Stars;->value:F

    :goto_0
    const/4 v6, 0x0

    :goto_1
    const/4 v7, 0x5

    if-ge v6, v7, :cond_2

    int-to-float v7, v6

    mul-float v8, v0, v7

    div-float v9, v0, v3

    add-float/2addr v8, v9

    .line 1635
    invoke-direct {p0, v8, v2, v1}, Lru/stalker/anomaly/ModsPage$Stars;->star(FFF)V

    .line 1636
    iget-object v9, p0, Lru/stalker/anomaly/ModsPage$Stars;->p:Landroid/graphics/Paint;

    const v10, -0xc5c9d7

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1637
    iget-object v9, p0, Lru/stalker/anomaly/ModsPage$Stars;->path:Landroid/graphics/Path;

    iget-object v10, p0, Lru/stalker/anomaly/ModsPage$Stars;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v7, v4, v7

    .line 1638
    invoke-static {v9, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    cmpl-float v9, v7, v5

    if-lez v9, :cond_1

    .line 1640
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    sub-float/2addr v8, v1

    mul-float v9, v1, v3

    mul-float/2addr v9, v7

    add-float/2addr v9, v8

    .line 1641
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1, v8, v5, v9, v7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1642
    iget-object v7, p0, Lru/stalker/anomaly/ModsPage$Stars;->p:Landroid/graphics/Paint;

    const v8, -0xd4ac6

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1643
    iget-object v7, p0, Lru/stalker/anomaly/ModsPage$Stars;->path:Landroid/graphics/Path;

    iget-object v8, p0, Lru/stalker/anomaly/ModsPage$Stars;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1644
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 1661
    iget-boolean v0, p0, Lru/stalker/anomaly/ModsPage$Stars;->input:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1662
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr v1, v2

    div-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    const/4 v2, 0x5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1663
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_4

    const/high16 v2, -0x40800000    # -1.0f

    if-eq p1, v1, :cond_2

    const/4 v3, 0x2

    if-eq p1, v3, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    return v1

    .line 1677
    :cond_1
    iput v2, p0, Lru/stalker/anomaly/ModsPage$Stars;->preview:F

    .line 1678
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->invalidate()V

    return v1

    .line 1671
    :cond_2
    iput v2, p0, Lru/stalker/anomaly/ModsPage$Stars;->preview:F

    int-to-float p1, v0

    .line 1672
    iput p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->value:F

    .line 1673
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->invalidate()V

    .line 1674
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->listener:Lru/stalker/anomaly/ModsPage$Stars$OnRate;

    if-eqz p1, :cond_3

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModsPage$Stars$OnRate;->rated(I)V

    :cond_3
    return v1

    .line 1666
    :cond_4
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    int-to-float p1, v0

    .line 1667
    iput p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->preview:F

    .line 1668
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->invalidate()V

    return v1
.end method

.method set(F)V
    .locals 0

    .line 1626
    iput p1, p0, Lru/stalker/anomaly/ModsPage$Stars;->value:F

    .line 1627
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$Stars;->invalidate()V

    return-void
.end method
