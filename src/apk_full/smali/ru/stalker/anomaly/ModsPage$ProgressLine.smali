.class final Lru/stalker/anomaly/ModsPage$ProgressLine;
.super Landroid/view/View;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ProgressLine"
.end annotation


# instance fields
.field color:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private value:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1692
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p1, -0x267fc9

    .line 1688
    iput p1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->color:I

    .line 1689
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    .line 1690
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 1701
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$ProgressLine;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$ProgressLine;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v0, v2

    .line 1702
    iget-object v3, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1703
    iget-object v3, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    const v5, -0xeaebf1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1704
    iget-object v3, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1705
    iget v3, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->value:F

    cmpg-float v5, v3, v4

    if-gez v5, :cond_0

    .line 1706
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x578

    rem-long/2addr v5, v7

    long-to-float v3, v5

    const/high16 v5, 0x44af0000    # 1400.0f

    div-float/2addr v3, v5

    .line 1707
    iget-object v5, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    mul-float/2addr v3, v1

    const v6, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v6

    sub-float v1, v3, v1

    invoke-virtual {v5, v1, v4, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1708
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    iget v1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1709
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const-wide/16 v0, 0x1e

    .line 1710
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ModsPage$ProgressLine;->postInvalidateDelayed(J)V

    return-void

    :cond_0
    cmpl-float v5, v3, v4

    if-lez v5, :cond_1

    .line 1712
    iget-object v5, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v5, v4, v4, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1713
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    iget v1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1714
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method set(F)V
    .locals 1

    .line 1695
    iget v0, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->value:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 1696
    :cond_0
    iput p1, p0, Lru/stalker/anomaly/ModsPage$ProgressLine;->value:F

    .line 1697
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage$ProgressLine;->invalidate()V

    return-void
.end method
