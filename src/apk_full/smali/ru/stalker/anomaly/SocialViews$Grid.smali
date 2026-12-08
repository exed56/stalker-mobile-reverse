.class final Lru/stalker/anomaly/SocialViews$Grid;
.super Landroid/view/ViewGroup;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Grid"
.end annotation


# instance fields
.field cellH:I

.field fixedCols:I

.field gap:I

.field minCell:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 0

    .line 2745
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    int-to-float p2, p2

    .line 2746
    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p0, Lru/stalker/anomaly/SocialViews$Grid;->minCell:I

    .line 2747
    iput p3, p0, Lru/stalker/anomaly/SocialViews$Grid;->cellH:I

    const/high16 p2, 0x40e00000    # 7.0f

    .line 2748
    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SocialViews$Grid;->gap:I

    return-void
.end method


# virtual methods
.method cols(I)I
    .locals 2

    .line 2751
    iget v0, p0, Lru/stalker/anomaly/SocialViews$Grid;->fixedCols:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    iget v0, p0, Lru/stalker/anomaly/SocialViews$Grid;->gap:I

    add-int/2addr p1, v0

    iget v1, p0, Lru/stalker/anomaly/SocialViews$Grid;->minCell:I

    add-int/2addr v1, v0

    div-int/2addr p1, v1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 4

    sub-int/2addr p4, p2

    .line 2763
    invoke-virtual {p0, p4}, Lru/stalker/anomaly/SocialViews$Grid;->cols(I)I

    move-result p1

    iget p2, p0, Lru/stalker/anomaly/SocialViews$Grid;->gap:I

    add-int/lit8 p3, p1, -0x1

    mul-int/2addr p2, p3

    sub-int/2addr p4, p2

    div-int/2addr p4, p1

    iget p2, p0, Lru/stalker/anomaly/SocialViews$Grid;->cellH:I

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    move p2, p4

    :goto_0
    const/4 p3, 0x0

    .line 2764
    :goto_1
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Grid;->getChildCount()I

    move-result p5

    if-ge p3, p5, :cond_1

    .line 2765
    rem-int p5, p3, p1

    iget v0, p0, Lru/stalker/anomaly/SocialViews$Grid;->gap:I

    add-int v1, p4, v0

    mul-int/2addr p5, v1

    div-int v1, p3, p1

    add-int/2addr v0, p2

    mul-int/2addr v1, v0

    .line 2766
    invoke-virtual {p0, p3}, Lru/stalker/anomaly/SocialViews$Grid;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    add-int v2, p5, p4

    add-int v3, v1, p2

    invoke-virtual {v0, p5, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    .line 2754
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SocialViews$Grid;->cols(I)I

    move-result p2

    iget v0, p0, Lru/stalker/anomaly/SocialViews$Grid;->gap:I

    add-int/lit8 v1, p2, -0x1

    mul-int/2addr v0, v1

    sub-int v0, p1, v0

    div-int/2addr v0, p2

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Grid;->getChildCount()I

    move-result v1

    .line 2755
    iget v2, p0, Lru/stalker/anomaly/SocialViews$Grid;->cellH:I

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_1

    .line 2757
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/SocialViews$Grid;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v0, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-static {v2, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    invoke-virtual {v5, v7, v6}, Landroid/view/View;->measure(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/2addr v1, p2

    add-int/lit8 v1, v1, -0x1

    .line 2758
    div-int/2addr v1, p2

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    mul-int/2addr v2, v1

    add-int/lit8 v1, v1, -0x1

    .line 2759
    iget p2, p0, Lru/stalker/anomaly/SocialViews$Grid;->gap:I

    mul-int/2addr v1, p2

    add-int v3, v2, v1

    :goto_2
    invoke-virtual {p0, p1, v3}, Lru/stalker/anomaly/SocialViews$Grid;->setMeasuredDimension(II)V

    return-void
.end method
