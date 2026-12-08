.class Lru/stalker/anomaly/LivePage$4;
.super Landroid/view/View;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LivePage;->buildGuide()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/LivePage;

.field final synthetic val$fp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/content/Context;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 2372
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$4;->this$0:Lru/stalker/anomaly/LivePage;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$4;->val$fp:Landroid/graphics/Bitmap;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2373
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$4;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 2379
    invoke-virtual {p0}, Lru/stalker/anomaly/LivePage$4;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LivePage$4;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$4;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v2}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v2

    .line 2380
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 2381
    new-instance v4, Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v2, v2, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2382
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 2383
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2384
    iget-object v3, p0, Lru/stalker/anomaly/LivePage$4;->val$fp:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v5, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lru/stalker/anomaly/LivePage$4;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {p1, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2385
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 2386
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 2387
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2388
    iget-object v4, p0, Lru/stalker/anomaly/LivePage$4;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v4}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v4, v5}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v4, -0x660065b9

    .line 2389
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2390
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v0, v5

    sub-float/2addr v1, v5

    invoke-direct {v4, v5, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1, v4, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 2375
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 2376
    iget-object p2, p0, Lru/stalker/anomaly/LivePage$4;->val$fp:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    mul-int/2addr p2, p1

    int-to-float p2, p2

    iget-object v0, p0, Lru/stalker/anomaly/LivePage$4;->val$fp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/LivePage$4;->setMeasuredDimension(II)V

    return-void
.end method
