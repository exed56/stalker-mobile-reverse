.class final Lru/stalker/anomaly/SettingsWidgets$CostView;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CostView"
.end annotation


# instance fields
.field private cost:I

.field private level:F

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 377
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 375
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 386
    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->cost:I

    if-gtz v0, :cond_0

    goto/16 :goto_4

    .line 387
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$CostView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x404ccccd    # 3.2f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$CostView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x3fcccccd    # 1.6f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$CostView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 388
    iget v3, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->level:F

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v4, v3, v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-gtz v4, :cond_1

    move v3, v5

    goto :goto_0

    :cond_1
    iget v4, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->cost:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 389
    :goto_0
    iget v4, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->cost:I

    sub-int/2addr v4, v6

    int-to-float v4, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    invoke-static {v4}, Lru/stalker/anomaly/SettingsWidgets;->loadColor(F)I

    move-result v4

    move v7, v5

    :goto_1
    const/4 v8, 0x3

    if-ge v7, v8, :cond_5

    int-to-float v8, v7

    const v9, 0x3e8ccccd    # 0.275f

    mul-float/2addr v9, v8

    const v10, 0x3ee66666    # 0.45f

    add-float/2addr v9, v10

    mul-float/2addr v9, v2

    add-float v10, v0, v1

    mul-float/2addr v8, v10

    if-ge v7, v3, :cond_2

    move v10, v6

    goto :goto_2

    :cond_2
    move v10, v5

    .line 394
    :goto_2
    iget-object v11, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->p:Landroid/graphics/Paint;

    iget v12, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->cost:I

    if-lt v7, v12, :cond_3

    const v10, 0x1fffffff

    goto :goto_3

    :cond_3
    if-eqz v10, :cond_4

    move v10, v4

    goto :goto_3

    :cond_4
    const v10, 0x3e8f5c29    # 0.28f

    invoke-static {v4, v10}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v10

    :goto_3
    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 395
    new-instance v10, Landroid/graphics/RectF;

    sub-float v9, v2, v9

    add-float v11, v8, v0

    invoke-direct {v10, v8, v9, v11, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v8, 0x40400000    # 3.0f

    div-float v8, v0, v8

    iget-object v9, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v8, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    :goto_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 382
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$CostView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41800000    # 16.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$CostView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$CostView;->setMeasuredDimension(II)V

    return-void
.end method

.method set(IF)V
    .locals 0

    .line 379
    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->cost:I

    iput p2, p0, Lru/stalker/anomaly/SettingsWidgets$CostView;->level:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$CostView;->invalidate()V

    return-void
.end method
