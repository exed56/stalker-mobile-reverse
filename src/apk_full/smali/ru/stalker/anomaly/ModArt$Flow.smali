.class final Lru/stalker/anomaly/ModArt$Flow;
.super Landroid/view/ViewGroup;
.source "ModArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Flow"
.end annotation


# instance fields
.field hGap:I

.field vGap:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 0

    .line 265
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 266
    iput p2, p0, Lru/stalker/anomaly/ModArt$Flow;->hGap:I

    .line 267
    iput p3, p0, Lru/stalker/anomaly/ModArt$Flow;->vGap:I

    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 8

    sub-int/2addr p4, p2

    .line 292
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingLeft()I

    move-result p1

    sub-int/2addr p4, p1

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingRight()I

    move-result p1

    sub-int/2addr p4, p1

    const/4 p1, 0x0

    move p2, p1

    move p3, p2

    move p5, p3

    move v0, p5

    .line 294
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getChildCount()I

    move-result v1

    if-ge p2, v1, :cond_2

    .line 295
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModArt$Flow;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 296
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 297
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    if-lez p3, :cond_1

    add-int v4, p3, v2

    if-le v4, p4, :cond_1

    .line 300
    iget p3, p0, Lru/stalker/anomaly/ModArt$Flow;->vGap:I

    add-int/2addr v0, p3

    add-int/2addr p5, v0

    move p3, p1

    move v0, p3

    .line 303
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, p3

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingTop()I

    move-result v5

    add-int/2addr v5, p5

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingLeft()I

    move-result v6

    add-int/2addr v6, p3

    add-int/2addr v6, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingTop()I

    move-result v7

    add-int/2addr v7, p5

    add-int/2addr v7, v3

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 304
    iget v1, p0, Lru/stalker/anomaly/ModArt$Flow;->hGap:I

    add-int/2addr v2, v1

    add-int/2addr p3, v2

    .line 305
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 9

    .line 271
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingRight()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    .line 273
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getChildCount()I

    move-result v6

    if-ge v1, v6, :cond_2

    .line 274
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModArt$Flow;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 275
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_0

    goto :goto_1

    :cond_0
    const/high16 v7, -0x80000000

    .line 276
    invoke-static {p2, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-virtual {v6, v7, v8}, Landroid/view/View;->measure(II)V

    .line 277
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    if-lez v3, :cond_1

    add-int v8, v3, v7

    if-le v8, p2, :cond_1

    .line 280
    iget v3, p0, Lru/stalker/anomaly/ModArt$Flow;->vGap:I

    add-int/2addr v5, v3

    add-int/2addr v4, v5

    move v3, v0

    move v5, v3

    .line 283
    :cond_1
    iget v8, p0, Lru/stalker/anomaly/ModArt$Flow;->hGap:I

    add-int/2addr v7, v8

    add-int/2addr v3, v7

    sub-int v7, v3, v8

    .line 284
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 285
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 287
    :cond_2
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    if-ne p2, v0, :cond_3

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingLeft()I

    move-result p1

    add-int/2addr v2, p1

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingRight()I

    move-result p1

    add-int/2addr p1, v2

    :goto_2
    add-int/2addr v4, v5

    .line 288
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingTop()I

    move-result p2

    add-int/2addr v4, p2

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Flow;->getPaddingBottom()I

    move-result p2

    add-int/2addr v4, p2

    invoke-virtual {p0, p1, v4}, Lru/stalker/anomaly/ModArt$Flow;->setMeasuredDimension(II)V

    return-void
.end method
