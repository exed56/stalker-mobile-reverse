.class Lru/stalker/anomaly/WarPage$9;
.super Landroid/view/View;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->itemCard(Lorg/json/JSONObject;ZZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field final synthetic val$art:Landroid/graphics/Bitmap;

.field final synthetic val$banner:Z


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;Landroid/content/Context;Landroid/graphics/Bitmap;Z)V
    .locals 0

    .line 2515
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$9;->this$0:Lru/stalker/anomaly/WarPage;

    iput-object p3, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    iput-boolean p4, p0, Lru/stalker/anomaly/WarPage$9;->val$banner:Z

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2516
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$9;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 2519
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$9;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$9;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2520
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lru/stalker/anomaly/WarPage$9;->val$banner:Z

    if-eqz v1, :cond_1

    .line 2521
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$9;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$9;->getWidth()I

    move-result v4

    int-to-float v6, v4

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$9;->getHeight()I

    move-result v4

    int-to-float v7, v4

    const v9, -0xf5f2f0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v8, -0xd9cfc6

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2522
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$9;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2523
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$9;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2525
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    .line 2527
    iget-boolean v1, p0, Lru/stalker/anomaly/WarPage$9;->val$banner:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 2528
    :goto_0
    iget-object v3, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    .line 2529
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 2530
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 2531
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$9;->val$art:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v3, v7

    sub-float/2addr v6, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    div-float/2addr v4, v7

    sub-float/2addr v8, v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    add-float/2addr v7, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    add-float/2addr v0, v4

    invoke-direct {v5, v6, v8, v7, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lru/stalker/anomaly/WarPage$9;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2532
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    return-void
.end method
