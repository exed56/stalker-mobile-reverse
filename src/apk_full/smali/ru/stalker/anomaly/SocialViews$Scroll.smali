.class final Lru/stalker/anomaly/SocialViews$Scroll;
.super Landroid/widget/ScrollView;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scroll"
.end annotation


# instance fields
.field private final arrow:Landroid/graphics/Path;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private t0:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 2341
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2335
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->p:Landroid/graphics/Paint;

    .line 2336
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->r:Landroid/graphics/RectF;

    .line 2337
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->arrow:Landroid/graphics/Path;

    .line 2338
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SocialViews$Scroll;->t0:J

    const/4 p1, 0x0

    .line 2342
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SocialViews$Scroll;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 2351
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 2352
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Scroll;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SocialViews$Scroll;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 2354
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Scroll;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/lit8 v2, v1, 0x2

    if-gt v0, v2, :cond_2

    :goto_1
    return-void

    .line 2356
    :cond_2
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Scroll;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2357
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Scroll;->getScrollY()I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    .line 2358
    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    int-to-float v5, v1

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v7, v4, v6

    sub-float v7, v5, v7

    const/high16 v8, 0x41c00000    # 24.0f

    .line 2359
    invoke-static {v2, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    mul-float/2addr v5, v7

    int-to-float v9, v0

    div-float/2addr v5, v9

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    int-to-float v3, v3

    add-float/2addr v4, v3

    sub-float v8, v7, v5

    mul-float/2addr v8, v3

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr v8, v0

    add-float/2addr v8, v4

    .line 2361
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Scroll;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v2, v1}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v1

    sub-float/2addr v0, v1

    .line 2362
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2363
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->p:Landroid/graphics/Paint;

    const v3, 0x26e8893c

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2364
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    sub-float v9, v0, v9

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v10

    add-float/2addr v10, v0

    add-float/2addr v7, v4

    invoke-virtual {v1, v9, v4, v10, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2365
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->r:Landroid/graphics/RectF;

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    iget-object v9, p0, Lru/stalker/anomaly/SocialViews$Scroll;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2366
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->p:Landroid/graphics/Paint;

    const v4, -0x261776c4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2367
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->r:Landroid/graphics/RectF;

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    sub-float v4, v0, v4

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v0, v3

    add-float/2addr v5, v8

    invoke-virtual {v1, v4, v8, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2368
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Scroll;->r:Landroid/graphics/RectF;

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Scroll;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 2346
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onScrollChanged(IIII)V

    .line 2347
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/SocialViews$Scroll;->t0:J

    return-void
.end method
