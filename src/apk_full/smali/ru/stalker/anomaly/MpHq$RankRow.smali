.class final Lru/stalker/anomaly/MpHq$RankRow;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RankRow"
.end annotation


# instance fields
.field private final accent:I

.field private final e:Lorg/json/JSONObject;

.field private final mine:Z

.field private final p:Landroid/graphics/Paint;

.field private final pr:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;ZI)V
    .locals 1

    .line 373
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 370
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    .line 374
    iput-object p2, p0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 375
    :cond_0
    const-string p1, "profile"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    .line 376
    iput-boolean p3, p0, Lru/stalker/anomaly/MpHq$RankRow;->mine:Z

    .line 377
    iput p4, p0, Lru/stalker/anomaly/MpHq$RankRow;->accent:I

    const/4 p1, 0x1

    .line 378
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpHq$RankRow;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 382
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$RankRow;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 383
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$RankRow;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$RankRow;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v16, v5, v1

    .line 384
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    const-string v3, "place"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    invoke-static {v3}, Lru/stalker/anomaly/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v3

    const/4 v6, 0x0

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v17

    invoke-static/range {v17 .. v17}, Lru/stalker/anomaly/MpHq;->rankColor(I)I

    move-result v3

    const/4 v8, 0x1

    if-lt v2, v8, :cond_0

    const/4 v9, 0x3

    if-gt v2, v9, :cond_0

    .line 385
    sget-object v6, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    add-int/lit8 v9, v2, -0x1

    aget v6, v6, v9

    .line 386
    :cond_0
    iget-object v9, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    move v10, v8

    new-instance v8, Landroid/graphics/LinearGradient;

    iget-boolean v11, v0, Lru/stalker/anomaly/MpHq$RankRow;->mine:Z

    if-eqz v11, :cond_1

    iget v11, v0, Lru/stalker/anomaly/MpHq$RankRow;->accent:I

    const/16 v12, 0x55

    invoke-static {v11, v12}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v11

    :goto_0
    move v13, v11

    goto :goto_1

    :cond_1
    if-eqz v6, :cond_2

    const/16 v11, 0x30

    invoke-static {v6, v11}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v11

    goto :goto_0

    :cond_2
    const v11, -0x33e9ebec

    goto :goto_0

    :goto_1
    const v14, -0x66f1f2f3

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v9

    const/4 v9, 0x0

    move v12, v10

    const/4 v10, 0x0

    move/from16 v18, v12

    const/4 v12, 0x0

    move-object/from16 v19, v11

    move v11, v4

    move-object/from16 v4, v19

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v4, v3

    const/4 v3, 0x0

    move v8, v6

    .line 388
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    move v9, v2

    const/4 v2, 0x0

    move v10, v4

    move v4, v11

    move v11, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 389
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 390
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 391
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v7, v13}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v13, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 392
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    iget-boolean v2, v0, Lru/stalker/anomaly/MpHq$RankRow;->mine:Z

    const/16 v14, 0xcc

    if-eqz v2, :cond_3

    iget v2, v0, Lru/stalker/anomaly/MpHq$RankRow;->accent:I

    invoke-static {v2, v14}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v2

    goto :goto_2

    :cond_3
    const v2, 0x33ffffff

    :goto_2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    .line 393
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v15, v4

    .line 394
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x41700000    # 15.0f

    if-eqz v8, :cond_4

    move v3, v2

    goto :goto_3

    :cond_4
    const/high16 v3, 0x41480000    # 12.5f

    :goto_3
    const v6, -0x655852

    if-eqz v8, :cond_5

    move v4, v8

    goto :goto_4

    :cond_5
    move v4, v6

    :goto_4
    const/4 v5, 0x1

    .line 395
    invoke-static {v7, v3, v4, v5}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 396
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-lez v9, :cond_7

    if-eqz v8, :cond_6

    .line 397
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "#"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_7
    const-string v4, "\u2014"

    :goto_5
    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v7, v5}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v7, v9}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v9

    add-float v9, v16, v9

    invoke-virtual {v1, v4, v5, v9, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 398
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    move v5, v6

    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    if-eqz v8, :cond_8

    goto :goto_6

    :cond_8
    invoke-static {v10, v14}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v8

    :goto_6
    iget-object v9, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    move v14, v2

    move-object v2, v7

    move v7, v8

    move-object v8, v9

    const/4 v12, 0x1

    move v9, v5

    move/from16 v5, v16

    invoke-static/range {v1 .. v8}, Lru/stalker/anomaly/MpHq;->drawAvatar(Landroid/graphics/Canvas;Landroid/content/Context;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    move-object v7, v2

    move v8, v5

    const/high16 v1, 0x42920000    # 73.0f

    .line 399
    invoke-static {v7, v1}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v7, v1}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v1

    add-float v3, v8, v1

    const/high16 v1, 0x40d00000    # 6.5f

    invoke-static {v7, v1}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$RankRow;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v5, v17

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    const/high16 v2, 0x42b00000    # 88.0f

    .line 400
    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    const/high16 v3, 0x43160000    # 150.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float v4, v15, v3

    .line 401
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    if-nez v3, :cond_9

    const/4 v3, 0x0

    goto :goto_7

    :cond_9
    const-string v6, "clan"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 402
    :goto_7
    const-string v6, ""

    if-eqz v3, :cond_a

    const-string v9, "tag"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v13, "["

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    :cond_a
    move-object v3, v6

    :goto_8
    iget-object v9, v0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    if-nez v9, :cond_b

    move-object v9, v6

    goto :goto_9

    :cond_b
    const-string v13, "nick"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_9
    iget-boolean v13, v0, Lru/stalker/anomaly/MpHq$RankRow;->mine:Z

    if-eqz v13, :cond_c

    const-string v13, "  (\u0412\u042b)"

    goto :goto_a

    :cond_c
    move-object v13, v6

    :goto_a
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 403
    iget-object v9, v0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    const v13, -0x17110e

    invoke-static {v9, v13}, Lru/stalker/anomaly/HubViews;->nickColor(Lorg/json/JSONObject;I)I

    move-result v9

    const/high16 v14, 0x41500000    # 13.0f

    invoke-static {v7, v14, v9, v12}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v9

    sub-float/2addr v4, v2

    .line 404
    invoke-static {v9, v3, v4}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 405
    invoke-static {v7, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v11

    sub-float v11, v8, v11

    invoke-virtual {v1, v3, v2, v11, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 406
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->pr:Lorg/json/JSONObject;

    invoke-static {v3}, Lru/stalker/anomaly/HubViews;->titleOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 407
    invoke-static {v5}, Lru/stalker/anomaly/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v5

    sget-object v9, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    if-eqz v3, :cond_d

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "  \u00b7  "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v5, 0x41180000    # 9.5f

    .line 408
    invoke-static {v7, v5, v10, v12}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v5

    .line 409
    invoke-static {v5, v3, v4}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 410
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v6, v8

    invoke-virtual {v1, v3, v2, v6, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v14, 0x41700000    # 15.0f

    .line 411
    invoke-static {v7, v14, v13, v12}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 412
    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 413
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    const-string v5, "v"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v15, v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    sub-float v6, v8, v6

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x41100000    # 9.0f

    const v5, -0x655852

    .line 414
    invoke-static {v7, v2, v5, v12}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 415
    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 416
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    const-string v5, "kills"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    iget-object v3, v0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    const-string v9, "deaths"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {v5, v6, v9, v10}, Lru/stalker/anomaly/MpHq;->kd(JJ)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    const-string v6, "wins"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$RankRow;->e:Lorg/json/JSONObject;

    const-string v9, "matches"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0423/\u0421 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  \u041f\u041e\u0411\u0415\u0414 "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  \u0411\u041e\u0401\u0412 "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 417
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v15, v5

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v4, v8

    .line 416
    invoke-virtual {v1, v3, v5, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
