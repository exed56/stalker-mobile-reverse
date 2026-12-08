.class final Lru/stalker/anomaly/LiveArt$HireCard;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HireCard"
.end annotation


# instance fields
.field o:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field price:I

.field sel:Z

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 1

    .line 345
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 340
    iput p1, p0, Lru/stalker/anomaly/LiveArt$HireCard;->price:I

    .line 341
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$HireCard;->p:Landroid/graphics/Paint;

    .line 342
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    .line 346
    iput-object p2, p0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    .line 347
    sget-object p2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 348
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LiveArt$HireCard;->setClickable(Z)V

    return-void
.end method

.method private fitText(Landroid/text/TextPaint;Ljava/lang/String;FF)V
    .locals 1

    .line 352
    invoke-virtual {p1, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 353
    :goto_0
    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p3

    cmpl-float p3, p3, p4

    if-lez p3, :cond_0

    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result p3

    const/high16 v0, 0x40c00000    # 6.0f

    cmpl-float p3, p3, v0

    if-lez p3, :cond_0

    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result p3

    const v0, 0x3f6e147b    # 0.93f

    mul-float/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private mercLevel(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .locals 10

    .line 440
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v1, "level"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 441
    new-instance v3, Landroid/text/TextPaint;

    iget-object v4, p0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    invoke-direct {v3, v4}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 442
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v4, -0xedf2f8

    .line 443
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 444
    invoke-virtual {v3, v4, v4, v4, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    const v4, 0x3dae147b    # 0.085f

    mul-float/2addr v4, p4

    .line 445
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 446
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0423\u0420 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 447
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    const v6, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, p4

    add-float/2addr v5, v6

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v6, p4

    .line 448
    iget v7, p2, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, p3

    add-float/2addr v7, v8

    iget p2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr p2, v8

    const v9, 0x3dcccccd    # 0.1f

    mul-float/2addr p4, v9

    const/high16 v9, 0x40000000    # 2.0f

    mul-float/2addr p3, v9

    add-float/2addr p4, p3

    invoke-static {p2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 449
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v2}, Landroid/graphics/Paint;-><init>(I)V

    if-lt v0, v1, :cond_0

    const p4, -0xd3eb2

    goto :goto_0

    :cond_0
    const/4 p4, 0x3

    if-ne v0, p4, :cond_1

    const/16 p4, -0x4cb9

    goto :goto_0

    :cond_1
    const/4 p4, 0x2

    if-ne v0, p4, :cond_2

    const p4, -0x266ca6

    goto :goto_0

    :cond_2
    const p4, -0x405174

    .line 450
    :goto_0
    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 451
    new-instance p4, Landroid/graphics/RectF;

    add-float v0, v7, v5

    add-float v1, p2, v6

    invoke-direct {p4, v7, p2, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1, p4, v8, v8, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    div-float/2addr v5, v9

    add-float/2addr v7, v5

    const p3, 0x3f3851ec    # 0.72f

    mul-float/2addr v6, p3

    add-float/2addr p2, v6

    .line 452
    invoke-virtual {p1, v4, v7, p2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private mercLines(Landroid/graphics/Canvas;FFFFFLjava/lang/String;Ljava/lang/String;)V
    .locals 22

    move-object/from16 v0, p0

    .line 457
    iget-object v1, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v2, "starsN"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    .line 458
    iget-object v1, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v2, "stars"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    invoke-static {v1, v2, v6}, Lru/stalker/anomaly/LiveArt;->stars(DI)Ljava/lang/String;

    move-result-object v7

    .line 459
    iget v1, v0, Lru/stalker/anomaly/LiveArt$HireCard;->price:I

    if-ltz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v2, "price"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    :goto_0
    move v8, v1

    const v1, 0x3e051eb8    # 0.13f

    mul-float v1, v1, p4

    sub-float v2, p3, p2

    div-float v1, v2, v1

    float-to-int v1, v1

    const/4 v3, 0x5

    .line 461
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v9, 0x1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v10, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v11, 0x4

    if-lt v1, v3, :cond_1

    .line 463
    new-array v1, v3, [I

    aput v4, v1, v4

    aput v9, v1, v9

    aput v5, v1, v5

    aput v10, v1, v10

    aput v11, v1, v11

    :goto_1
    move-object v12, v1

    goto :goto_2

    :cond_1
    if-ne v1, v11, :cond_2

    new-array v1, v11, [I

    aput v4, v1, v4

    aput v5, v1, v9

    aput v10, v1, v5

    aput v11, v1, v10

    goto :goto_1

    :cond_2
    if-ne v1, v10, :cond_3

    new-array v1, v10, [I

    aput v5, v1, v4

    aput v10, v1, v9

    aput v11, v1, v5

    goto :goto_1

    :cond_3
    if-ne v1, v5, :cond_4

    .line 464
    new-array v1, v5, [I

    aput v5, v1, v4

    aput v11, v1, v9

    goto :goto_1

    :cond_4
    new-array v1, v9, [I

    aput v11, v1, v4

    goto :goto_1

    .line 465
    :goto_2
    array-length v1, v12

    int-to-float v1, v1

    div-float v13, v2, v1

    move v14, v4

    .line 466
    :goto_3
    array-length v1, v12

    if-ge v14, v1, :cond_f

    .line 467
    aget v15, v12, v14

    int-to-float v1, v14

    const v2, 0x3f3851ec    # 0.72f

    add-float/2addr v1, v2

    mul-float/2addr v1, v13

    add-float v2, p2, v1

    if-ne v15, v10, :cond_5

    move-object/from16 v1, p1

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    .line 469
    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/LiveArt$HireCard;->skills(Landroid/graphics/Canvas;FFFF)V

    move/from16 v20, v6

    move-object/from16 v21, v7

    move v6, v9

    goto/16 :goto_8

    :cond_5
    move-object/from16 v1, p1

    move/from16 v4, p5

    .line 470
    new-instance v3, Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    invoke-direct {v3, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v5, -0xd3eb2

    const/high16 v16, 0x40000000    # 2.0f

    if-ne v15, v11, :cond_7

    int-to-long v10, v8

    .line 472
    invoke-static {v10, v11}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v10

    .line 473
    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    const v5, 0x3df5c28f    # 0.12f

    mul-float v5, v5, p4

    const/high16 v11, 0x3f400000    # 0.75f

    mul-float/2addr v11, v4

    .line 474
    invoke-direct {v0, v3, v10, v5, v11}, Lru/stalker/anomaly/LiveArt$HireCard;->fitText(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 475
    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    const v11, 0x3f666666    # 0.9f

    mul-float/2addr v5, v11

    invoke-virtual {v3, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v11

    div-float v15, p4, v16

    const/high16 v17, 0x40800000    # 4.0f

    mul-float v17, v17, p6

    add-float v18, v5, v17

    add-float v18, v18, v11

    div-float v18, v18, v16

    sub-float v15, v15, v18

    .line 476
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$HireCard;->getContext()Landroid/content/Context;

    move-result-object v11

    const-string v9, "coin"

    invoke-static {v11, v9}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 477
    new-instance v11, Landroid/graphics/RectF;

    const v16, 0x3f59999a    # 0.85f

    mul-float v16, v16, v5

    move/from16 v19, v5

    sub-float v5, v2, v16

    move/from16 v20, v6

    add-float v6, v15, v19

    const v16, 0x3e19999a    # 0.15f

    mul-float v16, v16, v19

    move-object/from16 v21, v7

    add-float v7, v2, v16

    invoke-direct {v11, v15, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$HireCard;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v9, v6, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_4

    :cond_6
    move/from16 v19, v5

    move/from16 v20, v6

    move-object/from16 v21, v7

    .line 478
    :goto_4
    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    add-float v15, v15, v19

    add-float v15, v15, v17

    .line 479
    invoke-virtual {v1, v10, v15, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v6, 0x1

    goto :goto_8

    :cond_7
    move/from16 v20, v6

    move-object/from16 v21, v7

    if-nez v15, :cond_8

    move-object/from16 v7, p7

    const/4 v6, 0x1

    goto :goto_5

    :cond_8
    const/4 v6, 0x1

    if-ne v15, v6, :cond_9

    move-object/from16 v7, p8

    goto :goto_5

    :cond_9
    move-object/from16 v7, v21

    :goto_5
    if-nez v15, :cond_a

    const/16 v5, -0x4cb9

    goto :goto_6

    :cond_a
    const v9, -0x58637a

    if-ne v15, v6, :cond_c

    :cond_b
    move v5, v9

    goto :goto_6

    :cond_c
    if-lez v20, :cond_b

    .line 483
    :goto_6
    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    if-nez v15, :cond_d

    const v5, 0x3de147ae    # 0.11f

    goto :goto_7

    :cond_d
    if-ne v15, v6, :cond_e

    const v5, 0x3dae147b    # 0.085f

    goto :goto_7

    :cond_e
    const v5, 0x3dcccccd    # 0.1f

    :goto_7
    mul-float v5, v5, p4

    .line 484
    invoke-direct {v0, v3, v7, v5, v4}, Lru/stalker/anomaly/LiveArt$HireCard;->fitText(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    div-float v5, p4, v16

    .line 485
    invoke-virtual {v1, v7, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_8
    add-int/lit8 v14, v14, 0x1

    move v9, v6

    move/from16 v6, v20

    move-object/from16 v7, v21

    const/4 v10, 0x3

    const/4 v11, 0x4

    goto/16 :goto_3

    :cond_f
    return-void
.end method

.method private oldLines(Landroid/graphics/Canvas;FFFFLjava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 418
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v1, "rank"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    div-int/lit16 v0, v0, 0xbb8

    const/4 v1, 0x1

    add-int/2addr v0, v1

    const/4 v2, 0x5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 419
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_1

    if-ge v5, v0, :cond_0

    const/16 v6, 0x2605

    goto :goto_1

    :cond_0
    const/16 v6, 0x2606

    .line 420
    :goto_1
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 421
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v2, "kills"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v5, "hired"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0411\u0418\u041b "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u041d\u0410\u041d\u042f\u0422 "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 422
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p6, p7, v2, v0}, [Ljava/lang/String;

    move-result-object p6

    const p7, -0xd3eb2

    const v0, -0xe1931

    const/16 v2, -0x4cb9

    const v3, -0x58637a

    .line 423
    filled-new-array {v2, v3, p7, v0}, [I

    move-result-object p7

    const/4 v0, 0x4

    .line 424
    new-array v2, v0, [F

    fill-array-data v2, :array_0

    const v3, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, p4

    sub-float/2addr p3, p2

    div-float v3, p3, v3

    float-to-int v3, v3

    .line 426
    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v5, 0x2

    const/4 v6, 0x3

    if-lt v3, v0, :cond_2

    .line 427
    new-array v0, v0, [I

    aput v4, v0, v4

    aput v1, v0, v1

    aput v5, v0, v5

    aput v6, v0, v6

    goto :goto_2

    :cond_2
    if-ne v3, v6, :cond_3

    new-array v0, v6, [I

    aput v4, v0, v4

    aput v5, v0, v1

    aput v6, v0, v5

    goto :goto_2

    :cond_3
    if-ne v3, v5, :cond_4

    new-array v0, v5, [I

    aput v4, v0, v4

    aput v6, v0, v1

    goto :goto_2

    :cond_4
    new-array v0, v1, [I

    aput v4, v0, v4

    .line 428
    :goto_2
    array-length v1, v0

    int-to-float v1, v1

    div-float/2addr p3, v1

    .line 429
    :goto_3
    array-length v1, v0

    if-ge v4, v1, :cond_5

    .line 430
    aget v1, v0, v4

    .line 431
    new-instance v3, Landroid/text/TextPaint;

    iget-object v5, p0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    invoke-direct {v3, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 432
    aget v5, p7, v1

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 433
    aget-object v5, p6, v1

    aget v6, v2, v1

    mul-float/2addr v6, p4

    invoke-direct {p0, v3, v5, v6, p5}, Lru/stalker/anomaly/LiveArt$HireCard;->fitText(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 434
    aget-object v1, p6, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, p4, v5

    int-to-float v6, v4

    const v7, 0x3f3851ec    # 0.72f

    add-float/2addr v6, v7

    mul-float/2addr v6, p3

    add-float/2addr v6, p2

    invoke-virtual {p1, v1, v5, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_5
    return-void

    nop

    :array_0
    .array-data 4
        0x3de147ae    # 0.11f
        0x3dae147b    # 0.085f
        0x3dcccccd    # 0.1f
        0x3dae147b    # 0.085f
    .end array-data
.end method

.method private skills(Landroid/graphics/Canvas;FFFF)V
    .locals 21

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 491
    iget-object v2, v1, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v3, "skills"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/high16 v3, 0x40800000    # 4.0f

    div-float v3, p4, v3

    const v4, 0x3dae147b    # 0.085f

    mul-float v4, v4, p3

    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v5, v3

    .line 492
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v4

    const v6, 0x402ccccd    # 2.7f

    mul-float/2addr v6, v5

    const/high16 v7, 0x40000000    # 2.0f

    mul-float v8, p5, v7

    add-float v9, v4, v8

    mul-float v10, v5, v7

    add-float/2addr v9, v10

    mul-float v10, v6, v7

    add-float/2addr v9, v10

    const v10, 0x3ec28f5c    # 0.38f

    mul-float/2addr v10, v4

    sub-float v10, p2, v10

    div-float v11, p3, v7

    div-float v12, p4, v7

    sub-float/2addr v11, v12

    .line 495
    new-instance v12, Landroid/graphics/Paint;

    const/4 v13, 0x3

    invoke-direct {v12, v13}, Landroid/graphics/Paint;-><init>(I)V

    .line 496
    new-instance v14, Landroid/graphics/Paint;

    const/4 v15, 0x1

    invoke-direct {v14, v15}, Landroid/graphics/Paint;-><init>(I)V

    move/from16 v16, v7

    const/4 v7, 0x0

    :goto_0
    const/4 v15, 0x4

    if-ge v7, v15, :cond_5

    if-nez v2, :cond_0

    const/4 v15, 0x0

    goto :goto_1

    .line 498
    :cond_0
    sget-object v15, Lru/stalker/anomaly/LiveArt;->SKILL_KEYS:[Ljava/lang/String;

    aget-object v15, v15, v7

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    invoke-static {v13, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    const/4 v13, 0x0

    invoke-static {v13, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    :goto_1
    int-to-float v13, v7

    mul-float/2addr v13, v3

    add-float/2addr v13, v11

    sub-float v17, v3, v9

    div-float v17, v17, v16

    add-float v13, v13, v17

    .line 500
    invoke-virtual/range {p0 .. p0}, Lru/stalker/anomaly/LiveArt$HireCard;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v17, Lru/stalker/anomaly/LiveArt;->SKILL_ICONS:[Ljava/lang/String;

    move-object/from16 v18, v2

    aget-object v2, v17, v7

    move/from16 v17, v3

    new-instance v3, Ljava/lang/StringBuilder;

    move/from16 v19, v4

    const-string v4, "ic_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-lez v15, :cond_1

    const/16 v2, 0xff

    goto :goto_2

    :cond_1
    const/16 v2, 0x50

    .line 501
    :goto_2
    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    if-eqz v1, :cond_2

    .line 502
    new-instance v2, Landroid/graphics/RectF;

    div-float v4, v19, v16

    sub-float v3, v10, v4

    move/from16 p4, v4

    add-float v4, v13, v19

    move/from16 v20, v6

    add-float v6, v10, p4

    invoke-direct {v2, v13, v3, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_2
    move/from16 v20, v6

    :goto_3
    const/4 v1, 0x0

    const/4 v2, 0x3

    :goto_4
    if-ge v1, v2, :cond_4

    if-ge v1, v15, :cond_3

    const v3, -0xd3eb2

    goto :goto_5

    :cond_3
    const v3, 0x55a79c86

    .line 504
    :goto_5
    invoke-virtual {v14, v3}, Landroid/graphics/Paint;->setColor(I)V

    add-float v4, v13, v19

    add-float/2addr v4, v8

    add-float/2addr v4, v5

    int-to-float v3, v1

    mul-float v6, v20, v3

    add-float/2addr v4, v6

    .line 505
    invoke-virtual {v0, v4, v10, v5, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move v13, v2

    move/from16 v3, v17

    move-object/from16 v2, v18

    move/from16 v4, v19

    move/from16 v6, v20

    goto/16 :goto_0

    :cond_5
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 357
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$HireCard;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$HireCard;->getHeight()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$HireCard;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v9

    .line 360
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v3, "row"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "promo"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v3, "top"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    :goto_0
    move v10, v2

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-nez v10, :cond_2

    .line 361
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v3, "gold"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v13, v11

    goto :goto_2

    :cond_2
    :goto_1
    move v13, v12

    .line 362
    :goto_2
    iget-boolean v2, v0, Lru/stalker/anomaly/LiveArt$HireCard;->sel:Z

    const/high16 v14, 0x40800000    # 4.0f

    if-nez v2, :cond_3

    if-eqz v13, :cond_6

    .line 363
    :cond_3
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 364
    iget-boolean v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->sel:Z

    if-eqz v3, :cond_4

    const/16 v3, -0x4cb9

    goto :goto_3

    :cond_4
    const v3, -0xd3eb2

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 365
    iget-boolean v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->sel:Z

    if-eqz v3, :cond_5

    const/16 v3, 0xaa

    goto :goto_4

    :cond_5
    const/16 v3, 0x5a

    :goto_4
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 366
    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v9

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 367
    new-instance v3, Landroid/graphics/RectF;

    mul-float v4, v9, v14

    sub-float v5, v7, v4

    sub-float v6, v8, v4

    invoke-direct {v3, v4, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v9

    invoke-virtual {v1, v3, v4, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 369
    :cond_6
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$HireCard;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "card_tall"

    invoke-static {v2, v3}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    .line 370
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v3, v3, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v7, v5

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$HireCard;->p:Landroid/graphics/Paint;

    move/from16 v16, v3

    move-object v3, v4

    const v4, 0x3dcccccd    # 0.1f

    move/from16 v17, v14

    move/from16 v14, v16

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/LiveArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_7
    move/from16 v17, v14

    move v14, v3

    :goto_5
    const v2, 0x3dae147b    # 0.085f

    mul-float/2addr v2, v7

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v3, v8

    const v4, 0x3f733333    # 0.95f

    mul-float/2addr v4, v7

    .line 372
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 373
    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v7, v2

    add-float/2addr v3, v2

    invoke-direct {v4, v2, v2, v5, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 374
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$HireCard;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v6, "portrait"

    invoke-virtual {v5, v6, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    const v5, 0x3e19999a    # 0.15f

    if-eqz v3, :cond_8

    .line 375
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$HireCard;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v4, v5, v6}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 376
    :cond_8
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 377
    new-instance v18, Landroid/graphics/LinearGradient;

    iget v6, v4, Landroid/graphics/RectF;->top:F

    move/from16 v16, v5

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v24, -0x34000000    # -3.3554432E7f

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move/from16 v22, v5

    move/from16 v20, v6

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v18

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 378
    invoke-virtual {v1, v4, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 379
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 380
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 381
    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v5, -0x770065b9

    .line 382
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 383
    invoke-virtual {v1, v4, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v2

    sub-float v5, v7, v3

    .line 385
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 386
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    const v6, -0xe1931

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 387
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    const/high16 v18, 0x40000000    # 2.0f

    mul-float v6, v9, v18

    const/high16 v15, -0x1000000

    invoke-virtual {v3, v6, v14, v9, v15}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 388
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v6, "nick"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    .line 389
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    mul-float v15, v7, v16

    invoke-direct {v0, v6, v3, v15, v5}, Lru/stalker/anomaly/LiveArt$HireCard;->fitText(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    div-float v15, v7, v18

    .line 390
    iget v6, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v16, 0x40c00000    # 6.0f

    mul-float v16, v16, v9

    sub-float v6, v6, v16

    iget-object v12, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v15, v6, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 391
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v14, v14, v14, v11}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 393
    iget v3, v4, Landroid/graphics/RectF;->bottom:F

    mul-float v6, v9, v17

    add-float/2addr v3, v6

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v6

    sub-float/2addr v8, v2

    .line 394
    iget-object v2, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v6, "tag"

    const-string v11, ""

    invoke-virtual {v2, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 395
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "null"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_6

    :cond_9
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "\u041a\u041b\u0410\u041d "

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    :cond_a
    :goto_6
    sget-object v2, Lru/stalker/anomaly/SocialArt;->FACTION_NAMES:[Ljava/lang/String;

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v11, "faction"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/SocialArt;->factionIdx(Ljava/lang/String;)I

    move-result v6

    aget-object v2, v2, v6

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 396
    :goto_7
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v11, "style"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/LiveArt;->styleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 398
    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$HireCard;->o:Lorg/json/JSONObject;

    const-string v12, "level"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_b

    .line 399
    invoke-direct {v0, v1, v4, v9, v7}, Lru/stalker/anomaly/LiveArt$HireCard;->mercLevel(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    move v4, v8

    move-object v8, v2

    move v2, v3

    move v3, v4

    move v4, v7

    move-object v7, v6

    move v6, v9

    .line 400
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/LiveArt$HireCard;->mercLines(Landroid/graphics/Canvas;FFFFFLjava/lang/String;Ljava/lang/String;)V

    move v8, v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_8

    :cond_b
    move v4, v7

    move-object v7, v2

    move v2, v3

    move v3, v8

    move v8, v9

    .line 401
    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/LiveArt$HireCard;->oldLines(Landroid/graphics/Canvas;FFFFLjava/lang/String;Ljava/lang/String;)V

    :goto_8
    if-eqz v13, :cond_d

    .line 403
    new-instance v2, Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$HireCard;->tp:Landroid/text/TextPaint;

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v3, -0xedf2f8

    .line 404
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    if-eqz v10, :cond_c

    .line 405
    const-string v3, "\u0422\u041e\u041f"

    goto :goto_9

    :cond_c
    const-string v3, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0417\u041e\u041d\u042b"

    :goto_9
    const v5, 0x3d99999a    # 0.075f

    mul-float v7, v4, v5

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v4

    .line 406
    invoke-direct {v0, v2, v3, v7, v5}, Lru/stalker/anomaly/LiveArt$HireCard;->fitText(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 407
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 408
    new-instance v6, Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-direct {v6, v9}, Landroid/graphics/Paint;-><init>(I)V

    const v9, -0xd3eb2

    .line 409
    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 410
    new-instance v9, Landroid/graphics/RectF;

    div-float v5, v5, v18

    sub-float v10, v15, v5

    add-float/2addr v5, v15

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v11

    invoke-direct {v9, v10, v14, v5, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v8

    .line 411
    invoke-virtual {v1, v9, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 412
    invoke-virtual {v1, v3, v15, v7, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_d
    return-void
.end method
