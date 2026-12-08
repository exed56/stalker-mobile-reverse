.class final Lru/stalker/anomaly/MpHq$BattleStrip;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BattleStrip"
.end annotation


# instance fields
.field cta:Ljava/lang/String;

.field fighting:I

.field mp:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field sub:Ljava/lang/String;

.field private final t0:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 432
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 427
    iput p1, p0, Lru/stalker/anomaly/MpHq$BattleStrip;->fighting:I

    .line 429
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    .line 430
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/anomaly/MpHq$BattleStrip;->t0:J

    .line 432
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MpHq$BattleStrip;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 435
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$BattleStrip;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 436
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$BattleStrip;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$BattleStrip;->getHeight()I

    move-result v2

    int-to-float v9, v2

    .line 437
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->mp:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    const-wide/16 v12, 0x0

    goto :goto_0

    :cond_0
    const-string v3, "points"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    move-wide v12, v2

    .line 438
    :goto_0
    invoke-static {v12, v13}, Lru/stalker/anomaly/MpHq;->rankOf(J)I

    move-result v5

    invoke-static {v5}, Lru/stalker/anomaly/MpHq;->rankColor(I)I

    move-result v14

    .line 439
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    invoke-static {v1, v8, v9, v14, v2}, Lru/stalker/anomaly/MpHq;->plate(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;)V

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v9

    const/high16 v3, 0x41a00000    # 20.0f

    .line 440
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v15

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float v17, v15, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v18, v9, v3

    .line 441
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    move-wide/from16 v19, v3

    iget-wide v2, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->t0:J

    sub-long v3, v19, v2

    long-to-double v2, v3

    const-wide v19, 0x4082c00000000000L    # 600.0

    div-double v2, v2, v19

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v19, 0x3fe0000000000000L    # 0.5

    mul-double v2, v2, v19

    add-double v2, v2, v19

    double-to-float v2, v2

    .line 442
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/RadialGradient;

    const v4, 0x3fd9999a    # 1.7f

    mul-float v19, v15, v4

    const/high16 v4, 0x42400000    # 48.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/lit8 v2, v2, 0x28

    invoke-static {v14, v2}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v20

    const/4 v2, 0x0

    invoke-static {v14, v2}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v21

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v16 .. v22}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v6, v16

    move/from16 v2, v17

    move/from16 v4, v18

    move/from16 v10, v19

    const-wide/16 v17, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 443
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v10, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 444
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x5

    if-lt v5, v3, :cond_1

    const v3, 0x3f47ae14    # 0.78f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    mul-float/2addr v3, v15

    .line 445
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    move v11, v4

    move v4, v3

    move v3, v11

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    add-float/2addr v2, v15

    .line 446
    invoke-static {v7, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v2, v3

    invoke-static {v7, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float/2addr v8, v3

    .line 448
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->cta:Ljava/lang/String;

    const v11, -0x17110e

    const/high16 v4, 0x41000000    # 8.0f

    const/4 v15, 0x1

    if-eqz v3, :cond_2

    const/high16 v3, 0x41280000    # 10.5f

    .line 449
    invoke-static {v7, v3, v11, v15}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    const v6, 0x3df5c28f    # 0.12f

    .line 450
    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 451
    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 452
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->cta:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v16

    add-float v6, v6, v16

    .line 453
    iget-object v11, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->cta:Ljava/lang/String;

    const v19, 0x3ed70a3d    # 0.42f

    mul-float v10, v9, v19

    invoke-virtual {v1, v11, v8, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 454
    iget v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->fighting:I

    if-lez v3, :cond_3

    const/high16 v3, 0x41080000    # 8.5f

    const v11, -0x80247a

    .line 455
    invoke-static {v7, v3, v11, v15}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 456
    sget-object v11, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 457
    iget v11, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->fighting:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v15, "\u25cf "

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " \u0412 \u0411\u041e\u042e"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v11, 0x41500000    # 13.0f

    invoke-static {v7, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v11

    add-float/2addr v10, v11

    invoke-virtual {v1, v4, v8, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :cond_3
    :goto_2
    sub-float/2addr v8, v2

    sub-float/2addr v8, v6

    const v3, -0x655852

    const/high16 v4, 0x41000000    # 8.0f

    const/4 v6, 0x1

    .line 461
    invoke-static {v7, v4, v3, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    const v4, 0x3e23d70a    # 0.16f

    .line 462
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 463
    const-string v4, "\u0421\u0415\u0422\u0415\u0412\u042b\u0415 \u0411\u041e\u0418 \u00b7 \u0417\u0412\u0410\u041d\u0418\u0415"

    invoke-static {v3, v4, v8}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const v10, 0x3e851eb8    # 0.26f

    mul-float/2addr v9, v10

    .line 464
    invoke-virtual {v1, v4, v2, v9, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 465
    invoke-static {v7, v3, v14, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 466
    invoke-static {v5}, Lru/stalker/anomaly/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    cmp-long v6, v12, v17

    if-lez v6, :cond_4

    invoke-static {v12, v13}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "  \u00b7  "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u041e\u0427\u041a."

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_4
    const-string v6, ""

    :goto_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 467
    invoke-static {v3, v4, v8}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 468
    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v6, v9

    invoke-virtual {v1, v4, v2, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 469
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v3, v9

    const/high16 v4, 0x40600000    # 3.5f

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    .line 470
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    const v9, 0x40ffffff    # 7.9999995f

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    move v6, v4

    add-float v4, v2, v8

    add-float/2addr v6, v3

    move v9, v5

    move v5, v6

    .line 471
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v9, 0x1

    .line 472
    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v4, v4

    if-ge v1, v4, :cond_5

    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v4, v4, v9

    int-to-long v10, v4

    sub-long/2addr v12, v10

    long-to-float v4, v12

    sget-object v6, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v1, v6, v1

    sget-object v6, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v6, v6, v9

    sub-int/2addr v1, v6

    int-to-float v1, v1

    div-float/2addr v4, v1

    goto :goto_4

    :cond_5
    const/high16 v4, 0x3f800000    # 1.0f

    .line 473
    :goto_4
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3ca3d70a    # 0.02f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 474
    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v1, v8

    add-float v4, v2, v1

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 475
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->sub:Ljava/lang/String;

    if-eqz v3, :cond_6

    goto :goto_6

    :cond_6
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->mp:Lorg/json/JSONObject;

    if-eqz v3, :cond_8

    const-string v4, "matches"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_7

    goto :goto_5

    .line 476
    :cond_7
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->mp:Lorg/json/JSONObject;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->mp:Lorg/json/JSONObject;

    const-string v6, "wins"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->mp:Lorg/json/JSONObject;

    const-string v10, "kills"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->mp:Lorg/json/JSONObject;

    const-string v12, "deaths"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v10, v11, v12, v13}, Lru/stalker/anomaly/MpHq;->kd(JJ)Ljava/lang/String;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u0411\u041e\u0401\u0412 "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u041f\u041e\u0411\u0415\u0414 "

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u0423/\u0421 "

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    .line 475
    :cond_8
    :goto_5
    const-string v3, "\u0421\u042b\u0413\u0420\u0410\u0419\u0422\u0415 \u0411\u041e\u0419 \u2014 \u041f\u041e\u041b\u0423\u0427\u0418\u0422\u0415 \u0417\u0412\u0410\u041d\u0418\u0415"

    :goto_6
    const/high16 v4, 0x41100000    # 9.0f

    const v6, -0x17110e

    const/4 v10, 0x1

    .line 477
    invoke-static {v7, v4, v6, v10}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 478
    invoke-static {v4, v3, v8}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 479
    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v6, v5

    invoke-virtual {v1, v3, v2, v6, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x4

    if-ge v9, v1, :cond_a

    .line 480
    iget v1, v0, Lru/stalker/anomaly/MpHq$BattleStrip;->fighting:I

    if-lez v1, :cond_9

    goto :goto_7

    :cond_9
    return-void

    :cond_a
    :goto_7
    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/MpHq$BattleStrip;->postInvalidateDelayed(J)V

    return-void
.end method
