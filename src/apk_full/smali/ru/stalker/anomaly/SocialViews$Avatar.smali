.class final Lru/stalker/anomaly/SocialViews$Avatar;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Avatar"
.end annotation


# static fields
.field static final PHOTO:I = 0x2

.field static final RING:I = 0x1

.field static final SQUARE:I


# instance fields
.field private final clip:Landroid/graphics/Path;

.field frame:Landroid/graphics/Bitmap;

.field look:Ljava/lang/String;

.field final mode:I

.field private final p:Landroid/graphics/Paint;

.field portrait:I

.field private final r:Landroid/graphics/RectF;

.field selected:Z

.field state:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 337
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 332
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    .line 333
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    .line 334
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->clip:Landroid/graphics/Path;

    .line 338
    iput p2, p0, Lru/stalker/anomaly/SocialViews$Avatar;->mode:I

    .line 339
    iput p3, p0, Lru/stalker/anomaly/SocialViews$Avatar;->portrait:I

    return-void
.end method

.method private drawFramed(Landroid/graphics/Canvas;)V
    .locals 7

    .line 360
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Avatar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Avatar;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3fb5c28f    # 1.42f

    div-float/2addr v2, v3

    .line 361
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    sub-float v4, v0, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float v6, v1, v2

    div-float/2addr v6, v5

    add-float/2addr v0, v2

    div-float/2addr v0, v5

    add-float/2addr v1, v2

    div-float/2addr v1, v5

    invoke-virtual {v3, v4, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 362
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 363
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 364
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 365
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Avatar;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->portrait:I

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1, v2}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 367
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->frame:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1, v2}, Lru/stalker/anomaly/HubViews;->drawFrame(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 368
    iget v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->state:I

    if-lez v0, :cond_1

    const/high16 v0, 0x40a00000    # 5.0f

    .line 369
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v2

    .line 370
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const v4, -0xf3f2f6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 371
    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v2

    add-float/2addr v2, v0

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 372
    iget v2, p0, Lru/stalker/anomaly/SocialViews$Avatar;->state:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_0

    const v2, -0x942395

    goto :goto_0

    :cond_0
    const v2, -0x1f4bab

    .line 373
    :goto_0
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v6, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 375
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 376
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->clearShadowLayer()V

    :cond_1
    return-void
.end method

.method private drawPortrait(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 381
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 382
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 383
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 384
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 385
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Avatar;->getWidth()I

    move-result v2

    int-to-float v9, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Avatar;->getHeight()I

    move-result v2

    int-to-float v10, v2

    .line 386
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Avatar;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->portrait:I

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 387
    iget v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->mode:I

    const/4 v4, 0x1

    const/4 v11, 0x0

    if-ne v3, v4, :cond_0

    .line 388
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v11, v11, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 389
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Avatar;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0102ed

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4, v5}, Lru/stalker/anomaly/SocialViews;->drawRingAvatar(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;Landroid/graphics/Paint;)V

    return-void

    :cond_0
    const/4 v12, 0x2

    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v14, 0x3f800000    # 1.0f

    if-ne v3, v12, :cond_4

    .line 391
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->look:Ljava/lang/String;

    if-nez v3, :cond_1

    move-object v3, v8

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Avatar;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->look:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "sc_frame_photo_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_0
    if-nez v3, :cond_2

    .line 392
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Avatar;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0101f1

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_2
    move-object v11, v3

    .line 393
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v9, v3

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v10, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 394
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float v12, v4, v3

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v15, v4, v3

    sub-float/2addr v9, v12

    div-float/2addr v9, v13

    sub-float/2addr v10, v15

    div-float/2addr v10, v13

    .line 395
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    const/high16 v5, 0x42600000    # 56.0f

    mul-float/2addr v5, v3

    add-float/2addr v5, v9

    const/high16 v6, 0x425c0000    # 55.0f

    mul-float/2addr v6, v3

    add-float/2addr v6, v10

    const/high16 v13, 0x443a0000    # 744.0f

    mul-float/2addr v13, v3

    add-float/2addr v13, v9

    const/high16 v16, 0x43fd0000    # 506.0f

    mul-float v3, v3, v16

    add-float/2addr v3, v10

    invoke-virtual {v4, v5, v6, v13, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 396
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 397
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 398
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    const v5, 0x3ec28f5c    # 0.38f

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 399
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x2e000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 400
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    move v3, v1

    :goto_1
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    cmpg-float v1, v3, v1

    if-gez v1, :cond_3

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v1

    add-float v5, v3, v1

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v2

    add-float/2addr v3, v2

    goto :goto_1

    :cond_3
    move-object/from16 v1, p1

    .line 401
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/RadialGradient;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v17

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v5

    sub-float v18, v3, v4

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float v19, v3, v4

    const/high16 v3, -0x78000000

    const/4 v4, 0x0

    filled-new-array {v4, v4, v3}, [I

    move-result-object v20

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v21, v3

    invoke-direct/range {v16 .. v22}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v16

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 403
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 404
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 405
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 406
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 407
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    add-float/2addr v12, v9

    add-float/2addr v15, v10

    invoke-virtual {v2, v9, v10, v12, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 408
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    :cond_4
    const/high16 v7, 0x40800000    # 4.0f

    .line 410
    invoke-direct {v0, v7}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v8

    .line 411
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v4

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v6

    sub-float v6, v9, v6

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v15

    sub-float v15, v10, v15

    invoke-virtual {v3, v4, v5, v6, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 412
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->clip:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 413
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->clip:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v8, v8, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 414
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 415
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 416
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    const v5, 0x3ecccccd    # 0.4f

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 417
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 418
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 419
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->selected:Z

    if-eqz v3, :cond_5

    const/high16 v3, 0x40200000    # 2.5f

    goto :goto_2

    :cond_5
    move v3, v14

    :goto_2
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 420
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->selected:Z

    const v4, -0x1776c4

    if-eqz v3, :cond_6

    move v3, v4

    goto :goto_3

    :cond_6
    const v3, 0x33ffffff

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 421
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v8, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 422
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 423
    iget-boolean v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->selected:Z

    if-eqz v2, :cond_7

    const/high16 v2, 0x41200000    # 10.0f

    .line 424
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v3

    sub-float v3, v9, v3

    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v2

    .line 425
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x40f00000    # 7.5f

    .line 426
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 427
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const v5, -0xe5edfa

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 428
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 429
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const v5, 0x3fe66666    # 1.8f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 430
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 431
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    const/high16 v5, 0x40600000    # 3.5f

    .line 432
    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v6

    sub-float v6, v3, v6

    invoke-virtual {v4, v6, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 433
    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v6

    sub-float v6, v3, v6

    const v8, 0x40266666    # 2.6f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v15

    add-float/2addr v15, v2

    invoke-virtual {v4, v6, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 434
    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v5

    add-float/2addr v3, v5

    invoke-direct {v0, v8}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v5

    sub-float/2addr v2, v5

    invoke-virtual {v4, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 435
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 436
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 438
    :cond_7
    iget v2, v0, Lru/stalker/anomaly/SocialViews$Avatar;->state:I

    if-lez v2, :cond_9

    const/high16 v2, 0x40b00000    # 5.5f

    .line 439
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v2

    sub-float/2addr v9, v2

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v3

    sub-float/2addr v9, v3

    sub-float/2addr v10, v2

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v3

    sub-float/2addr v10, v3

    .line 440
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    const v4, -0xf3f2f6

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 441
    invoke-direct {v0, v13}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v3

    add-float/2addr v3, v2

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 442
    iget v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->state:I

    if-ne v3, v12, :cond_8

    const v3, -0x942395

    goto :goto_4

    :cond_8
    const v3, -0x1f4bab

    .line 443
    :goto_4
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 444
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/SocialViews$Avatar;->px(F)F

    move-result v5

    invoke-virtual {v4, v5, v11, v11, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 445
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 446
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Avatar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    :cond_9
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private px(F)F
    .locals 1

    .line 347
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Avatar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 352
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->frame:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/SocialViews$Avatar;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 353
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SocialViews$Avatar;->drawFramed(Landroid/graphics/Canvas;)V

    return-void

    .line 356
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SocialViews$Avatar;->drawPortrait(Landroid/graphics/Canvas;)V

    return-void
.end method

.method set(I)V
    .locals 0

    .line 343
    iput p1, p0, Lru/stalker/anomaly/SocialViews$Avatar;->portrait:I

    .line 344
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Avatar;->invalidate()V

    return-void
.end method
