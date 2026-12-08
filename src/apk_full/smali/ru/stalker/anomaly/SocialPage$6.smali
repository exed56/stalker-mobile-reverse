.class Lru/stalker/anomaly/SocialPage$6;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->airRow(Lorg/json/JSONObject;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final clip:Landroid/graphics/Path;

.field final p:Landroid/graphics/Paint;

.field final rr:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final synthetic val$fArt:Landroid/graphics/Bitmap;

.field final synthetic val$fIc:Landroid/graphics/Bitmap;

.field final synthetic val$face:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1452
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$6;->val$fArt:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$6;->val$fIc:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$6;->val$face:Landroid/graphics/Bitmap;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1453
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    .line 1454
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    .line 1455
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$6;->clip:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    move-object v0, p1

    .line 1457
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$6;->getWidth()I

    move-result v1

    int-to-float v3, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$6;->getHeight()I

    move-result v1

    int-to-float v4, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v5, v1

    .line 1458
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1459
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->clip:Landroid/graphics/Path;

    move v6, v4

    const/4 v4, 0x0

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move v7, v5

    move v5, v3

    const/4 v3, 0x0

    move v8, v7

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 1460
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1461
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1462
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    const v2, -0xe9eaf1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    move v3, v5

    .line 1463
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move v4, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v8, v3

    move v9, v4

    .line 1464
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    const/4 v10, -0x1

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1465
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$fArt:Landroid/graphics/Bitmap;

    const/high16 v11, 0x40000000    # 2.0f

    if-eqz v1, :cond_0

    .line 1466
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v3, v8, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$fArt:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v4, v9, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1467
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->val$fArt:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->val$fArt:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    .line 1468
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    sub-float v4, v8, v2

    div-float/2addr v4, v11

    sub-float v5, v9, v3

    div-float/2addr v5, v11

    add-float/2addr v2, v8

    div-float/2addr v2, v11

    add-float/2addr v3, v9

    div-float/2addr v3, v11

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1469
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$fArt:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 1470
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$fIc:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 1471
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    div-float v3, v8, v11

    const v2, 0x3ed70a3d    # 0.42f

    mul-float v4, v9, v2

    sub-float v2, v3, v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v9

    add-float/2addr v3, v4

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v4, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    const v4, 0x3f6b851f    # 0.92f

    mul-float/2addr v4, v9

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1472
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$fIc:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v2, v3}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1474
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1475
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1476
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v2, v12}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1477
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    const v2, 0x33ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1478
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v3, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v4, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v8, v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v9, v2

    move v5, v7

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    move v6, v5

    move v13, v4

    move v4, v2

    move v2, v3

    move v3, v13

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1479
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1480
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$face:Landroid/graphics/Bitmap;

    if-nez v1, :cond_2

    return-void

    :cond_2
    const v1, 0x3f1eb852    # 0.62f

    mul-float v4, v9, v1

    .line 1482
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    sub-float v3, v8, v4

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v12}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v3, v2

    sub-float v2, v9, v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v12}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v12}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v8, v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v6, v12}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v9, v6

    invoke-virtual {v1, v3, v2, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1483
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    const v2, -0xf4f4f7

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1484
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    div-float/2addr v4, v11

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v4, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1485
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1486
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$6;->val$face:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$6;->rr:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$6;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v2, v3}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method
