.class final Lru/stalker/anomaly/SocialViews$Scene;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scene"
.end annotation


# instance fields
.field final b:Landroid/graphics/Bitmap;

.field private final clip:Landroid/graphics/Path;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 2381
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2376
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    .line 2377
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    .line 2378
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$Scene;->clip:Landroid/graphics/Path;

    .line 2382
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sc_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Scene;->b:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2386
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Scene;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 2387
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Scene;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Scene;->getHeight()I

    move-result v2

    int-to-float v13, v2

    .line 2388
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v8, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2389
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2390
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v7, v9}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v9}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2391
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2392
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2393
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2394
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    const v3, -0xeaecf1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2395
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2396
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->b:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 2397
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2398
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->b:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    const v5, 0x3ee66666    # 0.45f

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2400
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    move v3, v9

    new-instance v9, Landroid/graphics/LinearGradient;

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v11, v13, v4

    const v15, -0xdf7f8fa

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v10

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2401
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2402
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float v12, v8, v5

    const v15, 0x80706

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v13, 0x0

    const v14, -0x59f7f8fa

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2403
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2404
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2405
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2406
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2407
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2408
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    const v4, 0x40e8893c

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2409
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Scene;->r:Landroid/graphics/RectF;

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2410
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Scene;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method
