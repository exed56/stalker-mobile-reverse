.class final Lru/stalker/anomaly/InvOverlay$Portrait;
.super Landroid/view/View;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Portrait"
.end annotation


# instance fields
.field private img:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private spec:Ljava/lang/String;

.field final synthetic this$0:Lru/stalker/anomaly/InvOverlay;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;)V
    .locals 0

    .line 1259
    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1256
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->spec:Ljava/lang/String;

    .line 1258
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method synthetic lambda$setSpec$0$ru-stalker-anomaly-InvOverlay$Portrait(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1264
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->spec:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-object p2, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Portrait;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1268
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v3, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Portrait;->getWidth()I

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v5, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Portrait;->getHeight()I

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v6, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    invoke-direct {v0, v1, v3, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1269
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1270
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    const v2, -0xeff1f6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1271
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v3, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1272
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_0

    .line 1273
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1274
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 1275
    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v4, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v5, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v5

    int-to-float v5, v5

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v4, v5, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1276
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1277
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v1, v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1278
    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v1

    .line 1279
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    div-float/2addr v4, v3

    sub-float/2addr v7, v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    div-float/2addr v5, v3

    sub-float/2addr v8, v5

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    add-float/2addr v9, v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v5

    invoke-direct {v6, v7, v8, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {p1, v1, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1280
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1282
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1283
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v4, v3}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1284
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    const v3, -0x337595da

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1285
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v1, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v3, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1286
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method setSpec(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 1261
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->spec:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1262
    :cond_0
    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->spec:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1263
    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay$Portrait;->img:Landroid/graphics/Bitmap;

    .line 1264
    new-instance v0, Lru/stalker/anomaly/InvOverlay$Portrait$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/InvOverlay$Portrait$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/InvOverlay$Portrait;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lru/stalker/anomaly/TalkOverlay$Icons;->load(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V

    .line 1265
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$Portrait;->invalidate()V

    :cond_1
    :goto_0
    return-void
.end method
