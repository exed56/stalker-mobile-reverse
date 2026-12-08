.class final Lru/stalker/anomaly/SocialViews$Hex;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hex"
.end annotation


# instance fields
.field color:I

.field emblem:I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 461
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 456
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Hex;->p:Landroid/graphics/Paint;

    .line 457
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Hex;->r:Landroid/graphics/RectF;

    .line 458
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Hex;->path:Landroid/graphics/Path;

    .line 462
    iput p2, p0, Lru/stalker/anomaly/SocialViews$Hex;->emblem:I

    .line 463
    iput p3, p0, Lru/stalker/anomaly/SocialViews$Hex;->color:I

    return-void
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/content/Context;FFFFIILandroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/Path;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p6

    move-object/from16 v3, p8

    move-object/from16 v4, p9

    move-object/from16 v5, p10

    const v6, 0x7f0102ea

    .line 481
    invoke-static {v1, v6}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 482
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float v7, p4, v7

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float v8, p5, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 483
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v7

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v7

    sub-float v7, p4, v8

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v7, v10

    add-float v7, p2, v7

    sub-float v11, p5, v9

    div-float/2addr v11, v10

    add-float v11, p3, v11

    .line 484
    invoke-static/range {p7 .. p7}, Lru/stalker/anomaly/SocialArt;->clanColor(I)I

    move-result v12

    const/4 v13, -0x1

    .line 485
    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setColor(I)V

    div-float v14, v8, v10

    add-float v16, v7, v14

    div-float v10, v9, v10

    add-float/2addr v10, v11

    const v14, 0x3ecccccd    # 0.4f

    mul-float/2addr v14, v8

    const v15, 0x3ed70a3d    # 0.42f

    mul-float/2addr v15, v9

    .line 487
    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    const/16 v17, 0x0

    move/from16 v22, v8

    move/from16 v13, v17

    :goto_0
    const/4 v8, 0x6

    if-ge v13, v8, :cond_1

    move/from16 v23, v9

    int-to-double v8, v13

    const-wide v17, 0x400921fb54442d18L    # Math.PI

    mul-double v8, v8, v17

    const-wide/high16 v17, 0x4008000000000000L    # 3.0

    div-double v8, v8, v17

    const-wide v17, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double v8, v8, v17

    move-wide/from16 p3, v8

    .line 490
    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v14

    add-float v8, v16, v8

    move/from16 p5, v10

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, v15

    add-float v10, p5, v9

    if-nez v13, :cond_0

    .line 491
    invoke-virtual {v5, v8, v10}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 492
    :cond_0
    invoke-virtual {v5, v8, v10}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    add-int/lit8 v13, v13, 0x1

    move/from16 v10, p5

    move/from16 v9, v23

    goto :goto_0

    :cond_1
    move/from16 v23, v9

    move/from16 p5, v10

    .line 494
    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 495
    new-instance v15, Landroid/graphics/RadialGradient;

    const v8, 0x3da3d70a    # 0.08f

    mul-float v9, v23, v8

    sub-float v17, p5, v9

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v18, v22, v8

    const v8, 0xffffff

    and-int/2addr v8, v12

    const/high16 v9, 0x77000000

    or-int/2addr v9, v8

    const v10, -0xf4f7f9

    filled-new-array {v9, v10}, [I

    move-result-object v19

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 497
    invoke-virtual {v0, v5, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v5, 0x0

    .line 498
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v9, 0x3e8a3d71    # 0.27f

    mul-float v9, v9, v22

    sub-float v10, v16, v9

    sub-float v13, p5, v9

    add-float v14, v16, v9

    add-float v9, p5, v9

    .line 500
    invoke-virtual {v4, v10, v13, v14, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 501
    new-instance v9, Landroid/graphics/BlurMaskFilter;

    const v10, 0x3d4ccccd    # 0.05f

    mul-float v10, v10, v22

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    sget-object v13, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v9, v10, v13}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 502
    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialArt;->symbol(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v9

    const/high16 v10, -0x67000000

    or-int/2addr v8, v10

    invoke-static {v0, v9, v4, v8, v3}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 503
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 504
    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialArt;->symbol(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v0, v1, v4, v12, v3}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    const/4 v1, -0x1

    .line 505
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    add-float v8, v7, v22

    add-float v9, v11, v23

    .line 506
    invoke-virtual {v4, v7, v11, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 507
    invoke-virtual {v0, v6, v5, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 473
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Hex;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 474
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Hex;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 475
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Hex;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 476
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Hex;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 477
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Hex;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Hex;->getWidth()I

    move-result v0

    int-to-float v6, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Hex;->getHeight()I

    move-result v0

    int-to-float v7, v0

    iget v8, p0, Lru/stalker/anomaly/SocialViews$Hex;->emblem:I

    iget v9, p0, Lru/stalker/anomaly/SocialViews$Hex;->color:I

    iget-object v10, p0, Lru/stalker/anomaly/SocialViews$Hex;->p:Landroid/graphics/Paint;

    iget-object v11, p0, Lru/stalker/anomaly/SocialViews$Hex;->r:Landroid/graphics/RectF;

    iget-object v12, p0, Lru/stalker/anomaly/SocialViews$Hex;->path:Landroid/graphics/Path;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v12}, Lru/stalker/anomaly/SocialViews$Hex;->draw(Landroid/graphics/Canvas;Landroid/content/Context;FFFFIILandroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/Path;)V

    return-void
.end method

.method set(II)V
    .locals 0

    .line 467
    iput p1, p0, Lru/stalker/anomaly/SocialViews$Hex;->emblem:I

    .line 468
    iput p2, p0, Lru/stalker/anomaly/SocialViews$Hex;->color:I

    .line 469
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Hex;->invalidate()V

    return-void
.end method
