.class final Lru/stalker/anomaly/MpHq$ResultView;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ResultView"
.end annotation


# instance fields
.field private final after:J

.field private final before:J

.field private final last:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field private final r0:I

.field private final r1:I

.field private final t0:J


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;J)V
    .locals 2

    .line 496
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 492
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    .line 493
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/MpHq$ResultView;->t0:J

    .line 497
    iput-object p2, p0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    .line 498
    iput-wide p3, p0, Lru/stalker/anomaly/MpHq$ResultView;->after:J

    .line 499
    const-string p1, "points"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p1

    sub-long p1, p3, p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/MpHq$ResultView;->before:J

    .line 500
    invoke-static {p1, p2}, Lru/stalker/anomaly/MpHq;->rankOf(J)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MpHq$ResultView;->r0:I

    .line 501
    invoke-static {p3, p4}, Lru/stalker/anomaly/MpHq;->rankOf(J)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MpHq$ResultView;->r1:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 37

    move-object/from16 v0, p0

    .line 505
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$ResultView;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 506
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$ResultView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$ResultView;->getHeight()I

    .line 507
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v5, v0, Lru/stalker/anomaly/MpHq$ResultView;->t0:J

    sub-long v8, v1, v5

    .line 508
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v2, "won"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v3, "ended"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    const/4 v11, 0x0

    if-eqz v1, :cond_0

    .line 509
    sget-object v3, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    aget v3, v3, v11

    goto :goto_0

    :cond_0
    const v3, -0x17110e

    :goto_0
    long-to-float v5, v8

    const/high16 v6, 0x43af0000    # 350.0f

    div-float/2addr v5, v6

    const/high16 v12, 0x3f800000    # 1.0f

    .line 511
    invoke-static {v12, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    const/4 v13, 0x1

    .line 512
    invoke-static {v7, v6, v3, v13}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v14

    .line 513
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v14, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v15, 0x3e0f5c29    # 0.14f

    .line 514
    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v16, 0x437f0000    # 255.0f

    mul-float v3, v5, v16

    .line 515
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v14, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    if-eqz v1, :cond_1

    .line 516
    const-string v2, "\u041f\u041e\u0411\u0415\u0414\u0410"

    goto :goto_1

    :cond_1
    if-eqz v2, :cond_2

    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v3, "place"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u041c\u0415\u0421\u0422\u041e"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, "\u0412\u042b \u0412\u042b\u0428\u041b\u0418 \u0418\u0417 \u0411\u041e\u042f"

    :goto_1
    const/high16 v17, 0x40000000    # 2.0f

    if-eqz v1, :cond_3

    .line 518
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/RadialGradient;

    div-float v19, v4, v17

    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v20

    const v6, 0x3ecccccd    # 0.4f

    mul-float v21, v4, v6

    sget-object v6, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    aget v6, v6, v11

    const/high16 v3, 0x42a00000    # 80.0f

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v6, v5}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v22

    sget-object v5, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    aget v5, v5, v11

    invoke-static {v5, v11}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v23

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v18 .. v24}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v18

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 519
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    move-object v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v10, v1

    move/from16 v19, v15

    const/4 v15, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v20, v4

    .line 520
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_3
    move-object/from16 v1, p1

    move-object v10, v2

    move/from16 v20, v4

    move/from16 v19, v15

    const/4 v15, 0x0

    :goto_2
    div-float v2, v20, v17

    const/high16 v3, 0x42380000    # 46.0f

    .line 522
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v1, v10, v2, v4, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v4, 0x41280000    # 10.5f

    const v10, -0x655852

    .line 523
    invoke-static {v7, v4, v10, v13}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 524
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v5, 0x3df5c28f    # 0.12f

    .line 525
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 526
    iget-object v5, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v6, "modeName"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v14, "mapName"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 "

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v14, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 527
    iget-object v14, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v15, "players"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    if-le v14, v13, :cond_4

    iget-object v14, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    move/from16 v21, v11

    iget-object v11, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Lru/stalker/anomaly/MpLobby;->players(I)Ljava/lang/String;

    move-result-object v11

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_4
    move/from16 v21, v11

    const-string v5, ""

    :goto_3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x42840000    # 66.0f

    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    .line 526
    invoke-virtual {v1, v5, v2, v6, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 529
    iget-object v4, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v5, "kills"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "\u0423\u0411\u0418\u0419\u0421\u0422\u0412"

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v11, "deaths"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const-string v14, "\u0421\u041c\u0415\u0420\u0422\u0415\u0419"

    filled-new-array {v6, v14}, [Ljava/lang/String;

    move-result-object v6

    iget-object v14, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    .line 530
    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    iget-object v5, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v14, v15, v10, v11}, Lru/stalker/anomaly/MpHq;->kd(JJ)Ljava/lang/String;

    move-result-object v5

    const-string v10, "\u0423/\u0421"

    filled-new-array {v5, v10}, [Ljava/lang/String;

    move-result-object v5

    iget-object v10, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v11, "xp"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v14, "+"

    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u041e\u041f\u042b\u0422\u0410 \u041f\u0423\u0422\u0418"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    filled-new-array {v4, v6, v5, v10}, [[Ljava/lang/String;

    move-result-object v10

    const v4, 0x3e2e147b    # 0.17f

    mul-float v11, v20, v4

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v11

    sub-float v4, v20, v4

    const/high16 v15, 0x41000000    # 8.0f

    .line 531
    invoke-static {v7, v15}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    div-float v23, v4, v17

    const/high16 v4, 0x42a40000    # 82.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    move/from16 v5, v21

    :goto_4
    const/4 v6, 0x4

    if-ge v5, v6, :cond_6

    int-to-float v6, v5

    .line 533
    invoke-static {v7, v15}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v25

    add-float v25, v11, v25

    mul-float v6, v6, v25

    add-float v6, v23, v6

    .line 534
    iget-object v15, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    const v13, 0x66161414

    invoke-virtual {v15, v13}, Landroid/graphics/Paint;->setColor(I)V

    move v13, v4

    add-float v4, v6, v11

    .line 535
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v15

    add-float/2addr v15, v13

    move/from16 v27, v2

    move v2, v6

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    move v3, v15

    move v15, v5

    move v5, v3

    move v3, v13

    move/from16 v13, v27

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 536
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 537
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    invoke-static {v7, v12}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v12, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 538
    iget-object v1, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    const v5, 0x33ffffff

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42380000    # 46.0f

    .line 539
    invoke-static {v7, v1}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v5, v3

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    move/from16 v28, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 540
    iget-object v4, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v4, 0x3

    if-ne v15, v4, :cond_5

    const v4, -0x80247a

    goto :goto_5

    :cond_5
    const v4, -0x17110e

    :goto_5
    const/high16 v5, 0x41880000    # 17.0f

    const/4 v6, 0x1

    .line 541
    invoke-static {v7, v5, v4, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 542
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 543
    aget-object v5, v10, v15

    aget-object v5, v5, v21

    div-float v24, v11, v17

    add-float v2, v2, v24

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-static {v7, v12}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v12

    add-float/2addr v12, v3

    invoke-virtual {v1, v5, v2, v12, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v4, 0x41080000    # 8.5f

    const v5, -0x655852

    .line 544
    invoke-static {v7, v4, v5, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 545
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 546
    aget-object v5, v10, v15

    aget-object v5, v5, v6

    const/high16 v6, 0x421c0000    # 39.0f

    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v6, v3

    invoke-virtual {v1, v5, v2, v6, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v15, 0x1

    move v4, v3

    move v2, v13

    move/from16 v3, v28

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    const/high16 v15, 0x41000000    # 8.0f

    goto/16 :goto_4

    :cond_6
    move v13, v2

    const-wide/16 v2, 0x1f4

    sub-long v2, v8, v2

    long-to-float v2, v2

    const v3, 0x44bb8000    # 1500.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    .line 549
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v10, 0x0

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v12, v3, v2

    mul-float/2addr v12, v12

    sub-float v12, v3, v12

    .line 551
    iget-wide v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->before:J

    iget-wide v4, v0, Lru/stalker/anomaly/MpHq$ResultView;->after:J

    sub-long/2addr v4, v2

    long-to-float v4, v4

    mul-float/2addr v4, v12

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    .line 552
    invoke-static {v2, v3}, Lru/stalker/anomaly/MpHq;->rankOf(J)I

    move-result v5

    invoke-static {v5}, Lru/stalker/anomaly/MpHq;->rankColor(I)I

    move-result v11

    const/high16 v4, 0x43160000    # 150.0f

    .line 553
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v15

    mul-float v29, v20, v19

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v18

    .line 554
    iget v4, v0, Lru/stalker/anomaly/MpHq$ResultView;->r1:I

    iget v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->r0:I

    if-le v4, v6, :cond_7

    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    iget v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->r1:I

    aget v4, v4, v6

    move/from16 v19, v10

    move/from16 v23, v11

    int-to-long v10, v4

    cmp-long v4, v2, v10

    if-ltz v4, :cond_8

    const/4 v10, 0x1

    goto :goto_6

    :cond_7
    move/from16 v19, v10

    move/from16 v23, v11

    :cond_8
    move/from16 v10, v21

    :goto_6
    if-eqz v10, :cond_9

    const-wide/16 v25, 0x7d0

    move-wide/from16 v35, v2

    sub-long v2, v8, v25

    long-to-float v2, v2

    const/high16 v3, 0x43960000    # 300.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    .line 555
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move v11, v2

    goto :goto_7

    :cond_9
    move-wide/from16 v35, v2

    move/from16 v11, v19

    :goto_7
    if-eqz v10, :cond_a

    cmpl-float v2, v11, v19

    if-lez v2, :cond_a

    .line 557
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    new-instance v28, Landroid/graphics/RadialGradient;

    add-float v30, v15, v18

    const v3, 0x40266666    # 2.6f

    mul-float v31, v18, v3

    const v3, 0x3f19999a    # 0.6f

    sub-float v3, v11, v3

    move/from16 v4, v19

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v27, 0x3f800000    # 1.0f

    sub-float v3, v27, v3

    const/high16 v4, 0x43100000    # 144.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    move/from16 v4, v23

    invoke-static {v4, v3}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v32

    move/from16 v3, v21

    invoke-static {v4, v3}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v33

    sget-object v34, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v28 .. v34}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-wide/from16 v25, v8

    move-object/from16 v6, v28

    move/from16 v3, v29

    move/from16 v4, v30

    move/from16 v8, v31

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 558
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 559
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_8

    :cond_a
    move-wide/from16 v25, v8

    :goto_8
    add-float v3, v15, v18

    const/4 v4, 0x0

    .line 561
    invoke-static {v4, v11}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v8, v2

    const-wide v30, 0x400921fb54442d18L    # Math.PI

    mul-double v8, v8, v30

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v2, v8

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v2, v4

    const/high16 v27, 0x3f800000    # 1.0f

    add-float v2, v2, v27

    mul-float v2, v2, v18

    const/4 v4, 0x5

    if-lt v5, v4, :cond_b

    const v4, 0x3f47ae14    # 0.78f

    goto :goto_9

    :cond_b
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_9
    mul-float/2addr v4, v2

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    move/from16 v21, v10

    move/from16 v10, v23

    move/from16 v2, v29

    move-wide/from16 v8, v35

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    move/from16 v23, v5

    add-float v29, v29, v18

    const/high16 v2, 0x41800000    # 16.0f

    .line 562
    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float v3, v29, v3

    const v4, 0x3f666666    # 0.9f

    mul-float v4, v4, v20

    const/high16 v5, 0x41880000    # 17.0f

    const/4 v6, 0x1

    .line 563
    invoke-static {v7, v5, v10, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v5

    .line 564
    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v6

    move/from16 v18, v11

    sget-object v11, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v11

    add-float/2addr v11, v15

    invoke-virtual {v1, v6, v3, v11, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x80247a

    const/4 v11, 0x1

    .line 565
    invoke-static {v7, v5, v6, v11}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v5

    .line 566
    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 567
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->last:Lorg/json/JSONObject;

    const-string v11, "points"

    move/from16 v29, v3

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    long-to-float v2, v2

    mul-float/2addr v2, v12

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u041e\u0427\u041a."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v3, v15

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 568
    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float v3, v15, v2

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    .line 569
    iget-object v5, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    const v6, 0x40ffffff    # 7.9999995f

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    add-float v5, v3, v2

    .line 570
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    move/from16 v2, v29

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v31, v4

    .line 571
    sget-object v1, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v1, v1, v23

    int-to-float v1, v1

    const/16 v24, 0x1

    add-int/lit8 v11, v23, 0x1

    sget-object v2, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v2, v2

    if-ge v11, v2, :cond_c

    sget-object v2, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v2, v2, v11

    int-to-float v2, v2

    goto :goto_a

    :cond_c
    const/high16 v27, 0x3f800000    # 1.0f

    add-float v2, v1, v27

    .line 572
    :goto_a
    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v4, v4

    if-ge v11, v4, :cond_d

    long-to-float v4, v8

    sub-float/2addr v4, v1

    sub-float/2addr v2, v1

    div-float v1, v4, v2

    goto :goto_b

    :cond_d
    const/high16 v1, 0x3f800000    # 1.0f

    .line 573
    :goto_b
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    new-instance v28, Landroid/graphics/LinearGradient;

    const v4, 0x3f0ccccd    # 0.55f

    const/16 v6, 0xff

    invoke-static {v10, v4, v6}, Lru/stalker/anomaly/MpLobby;->shade(IFI)I

    move-result v33

    sget-object v35, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v30, 0x0

    const/16 v32, 0x0

    move/from16 v34, v10

    invoke-direct/range {v28 .. v35}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v28

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sub-float v4, v31, v29

    const v2, 0x3ca3d70a    # 0.02f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 574
    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v4, v1

    add-float v4, v29, v4

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v29

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 575
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$ResultView;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v3, 0x41180000    # 9.5f

    const v4, -0x655852

    const/4 v6, 0x1

    .line 576
    invoke-static {v7, v3, v4, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 577
    invoke-static {v8, v9}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v6, v6

    if-ge v11, v6, :cond_e

    invoke-static {v11}, Lru/stalker/anomaly/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v6

    sget-object v12, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v12}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v12, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v11, v12, v11

    int-to-long v11, v11

    sub-long/2addr v11, v8

    .line 578
    invoke-static {v11, v12}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "  \u00b7  \u0414\u041e \u00ab"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\u00bb "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_c

    :cond_e
    const-string v6, "  \u00b7  \u0412\u042b\u0421\u0428\u0415\u0415 \u0417\u0412\u0410\u041d\u0418\u0415"

    :goto_c
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u041e\u0427\u041a."

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v5, v6

    .line 577
    invoke-virtual {v1, v4, v2, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-eqz v21, :cond_f

    const/16 v19, 0x0

    cmpl-float v2, v18, v19

    if-lez v2, :cond_f

    const/high16 v2, 0x41500000    # 13.0f

    const/4 v6, 0x1

    .line 580
    invoke-static {v7, v2, v10, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 581
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v3, 0x3e23d70a    # 0.16f

    .line 582
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    mul-float v11, v18, v17

    const/high16 v3, 0x3f800000    # 1.0f

    .line 583
    invoke-static {v3, v11}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v3, v3, v16

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v3, 0x429c0000    # 78.0f

    .line 584
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v15, v3

    const-string v3, "\u041d\u041e\u0412\u041e\u0415 \u0411\u041e\u0415\u0412\u041e\u0415 \u0417\u0412\u0410\u041d\u0418\u0415!"

    invoke-virtual {v1, v3, v13, v15, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_f
    const-wide/16 v1, 0xc80

    cmp-long v1, v25, v1

    if-gez v1, :cond_10

    const-wide/16 v1, 0x10

    .line 586
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/MpHq$ResultView;->postInvalidateDelayed(J)V

    :cond_10
    return-void
.end method
