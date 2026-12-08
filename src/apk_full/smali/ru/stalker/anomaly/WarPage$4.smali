.class Lru/stalker/anomaly/WarPage$4;
.super Landroid/graphics/drawable/Drawable;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->modeArt(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field final synthetic val$accent:I

.field final synthetic val$art:Landroid/graphics/Bitmap;

.field final synthetic val$badge:Landroid/graphics/Bitmap;

.field final synthetic val$hero:Landroid/graphics/Bitmap;

.field final synthetic val$mode:Ljava/lang/String;

.field final synthetic val$pi:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILandroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    iput-object p2, p0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    iput p4, p0, Lru/stalker/anomaly/WarPage$4;->val$pi:I

    iput p5, p0, Lru/stalker/anomaly/WarPage$4;->val$accent:I

    iput-object p6, p0, Lru/stalker/anomaly/WarPage$4;->val$badge:Landroid/graphics/Bitmap;

    iput-object p7, p0, Lru/stalker/anomaly/WarPage$4;->val$mode:Ljava/lang/String;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 314
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 317
    invoke-virtual {v0}, Lru/stalker/anomaly/WarPage$4;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    .line 318
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8, v7}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 319
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v9, v2

    .line 320
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 321
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 322
    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v8, v9, v9, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 323
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 324
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    const/4 v10, 0x3

    const v11, 0xffffff

    const/4 v12, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_1

    .line 325
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 326
    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    iget-object v5, v0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    .line 327
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->val$art:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget v13, v7, Landroid/graphics/Rect;->right:I

    int-to-float v13, v13

    sub-float/2addr v13, v4

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v5, v3

    sub-float/2addr v4, v5

    iget v3, v7, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v14

    int-to-float v14, v14

    add-float/2addr v14, v5

    invoke-direct {v6, v13, v4, v3, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_0
    :goto_0
    move/from16 v18, v11

    goto/16 :goto_5

    .line 328
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    const v4, 0x3f333333    # 0.7f

    if-eqz v2, :cond_2

    .line 329
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget-object v5, v0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v5

    .line 330
    iget-object v5, v0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    iget-object v6, v0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v2

    .line 331
    iget v2, v7, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v13

    int-to-float v13, v13

    sub-float v13, v5, v13

    iget v14, v0, Lru/stalker/anomaly/WarPage$4;->val$pi:I

    int-to-float v14, v14

    mul-float/2addr v14, v4

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v14, v4

    const v4, 0x3e19999a    # 0.15f

    add-float/2addr v14, v4

    mul-float/2addr v13, v14

    sub-float/2addr v2, v13

    .line 332
    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->val$hero:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v6, v3

    sub-float/2addr v14, v6

    add-float/2addr v5, v2

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v15, v6

    invoke-direct {v13, v2, v14, v5, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v12, v13, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 333
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarPage$4;->val$accent:I

    and-int/2addr v4, v11

    const/high16 v5, 0x22000000

    or-int/2addr v4, v5

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 334
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 335
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->val$badge:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 336
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v4

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 337
    new-instance v5, Landroid/graphics/RectF;

    iget v6, v7, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    sub-float/2addr v6, v2

    iget-object v13, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v13, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v13

    int-to-float v13, v13

    sub-float/2addr v6, v13

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v4, v2

    sub-float/2addr v13, v4

    iget v4, v7, Landroid/graphics/Rect;->right:I

    iget-object v14, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v14, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v3

    sub-int/2addr v4, v3

    int-to-float v3, v4

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    int-to-float v4, v4

    const v14, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v14

    add-float/2addr v4, v2

    invoke-direct {v5, v6, v13, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 338
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    const/16 v3, 0xaa

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 339
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->val$badge:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v5, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 340
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    goto/16 :goto_0

    .line 343
    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    iget v5, v7, Landroid/graphics/Rect;->top:I

    int-to-float v15, v5

    iget v5, v7, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    const v19, -0xf9f7f5

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const v18, -0xefe7e0

    move/from16 v17, v5

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 344
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 345
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 346
    iget v2, v7, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v6

    sub-float v14, v2, v5

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v15, v2

    .line 347
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    move/from16 v20, v4

    iget v4, v0, Lru/stalker/anomaly/WarPage$4;->val$accent:I

    and-int/2addr v4, v11

    const/high16 v16, 0x55000000

    or-int v17, v4, v16

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v16, v5

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 348
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v15, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 349
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 350
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 351
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarPage$4;->val$accent:I

    and-int/2addr v4, v11

    const/high16 v5, -0x56000000

    or-int/2addr v4, v5

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 352
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v4, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 353
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3ea3d70a    # 0.32f

    mul-float v13, v2, v4

    .line 354
    const-string v2, "koltso"

    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->val$mode:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    :goto_1
    if-gt v2, v10, :cond_3

    int-to-float v3, v2

    mul-float/2addr v3, v13

    mul-float v3, v3, v20

    .line 355
    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v15, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    move/from16 v18, v11

    goto/16 :goto_4

    .line 356
    :cond_4
    const-string v2, "serdce"

    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->val$mode:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    .line 357
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    sub-float v3, v15, v13

    .line 358
    invoke-virtual {v2, v14, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v3, v13, v20

    add-float v5, v14, v3

    .line 359
    invoke-virtual {v2, v5, v15}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v5, v15, v13

    .line 360
    invoke-virtual {v2, v14, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v3, v14, v3

    .line 361
    invoke-virtual {v2, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 362
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 363
    iget-object v3, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move v2, v4

    :goto_2
    const/16 v3, 0x8

    if-ge v2, v3, :cond_3

    const-wide v3, 0x3fe921fb54442d18L    # 0.7853981633974483

    int-to-double v5, v2

    mul-double/2addr v5, v3

    .line 366
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v13

    const v4, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v4

    add-float/2addr v3, v14

    move-wide/from16 v16, v5

    move v6, v4

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v13

    mul-float/2addr v4, v6

    add-float/2addr v4, v15

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v13

    const v6, 0x3fd9999a    # 1.7f

    mul-float/2addr v5, v6

    add-float/2addr v5, v14

    move/from16 v18, v11

    .line 367
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v11, v13

    mul-float/2addr v11, v6

    add-float v6, v15, v11

    move v11, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    .line 366
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v11, 0x1

    move/from16 v11, v18

    const/4 v12, 0x0

    goto :goto_2

    :cond_5
    move/from16 v18, v11

    :goto_3
    const/4 v2, 0x5

    if-ge v4, v2, :cond_6

    sub-float v2, v14, v13

    .line 371
    rem-int/lit8 v5, v4, 0x3

    int-to-float v5, v5

    mul-float/2addr v5, v13

    const v11, 0x3f666666    # 0.9f

    mul-float/2addr v5, v11

    add-float/2addr v2, v5

    mul-float v5, v13, v6

    sub-float v5, v15, v5

    div-int/lit8 v11, v4, 0x3

    int-to-float v11, v11

    mul-float/2addr v11, v13

    add-float/2addr v5, v11

    .line 372
    new-instance v11, Landroid/graphics/RectF;

    const v12, 0x3e6147ae    # 0.22f

    mul-float/2addr v12, v13

    sub-float v6, v2, v12

    const v17, 0x3eb33333    # 0.35f

    mul-float v17, v17, v13

    sub-float v10, v5, v17

    add-float/2addr v2, v12

    add-float v5, v5, v17

    invoke-direct {v11, v6, v10, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v2, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v5, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    const v6, 0x3f19999a    # 0.6f

    const/4 v10, 0x3

    goto :goto_3

    .line 375
    :cond_6
    :goto_4
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 377
    :goto_5
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget v3, v7, Landroid/graphics/Rect;->left:I

    int-to-float v11, v3

    iget v3, v7, Landroid/graphics/Rect;->right:I

    int-to-float v13, v3

    const v3, -0x3ff7f4f1

    const v4, 0x10080b0f

    const v5, -0xdf7f4f1

    filled-new-array {v5, v3, v4}, [I

    move-result-object v15

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object/from16 v16, v3

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 379
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 380
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 381
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 382
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 383
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 384
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/WarPage$4;->val$accent:I

    and-int v3, v3, v18

    const/high16 v4, -0x80000000

    or-int/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 385
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v0, Lru/stalker/anomaly/WarPage$4;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v4, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v8, v2, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 386
    iget-object v2, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 387
    iget-object v1, v0, Lru/stalker/anomaly/WarPage$4;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
