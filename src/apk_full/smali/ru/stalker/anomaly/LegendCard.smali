.class final Lru/stalker/anomaly/LegendCard;
.super Landroid/view/View;
.source "LegendCard.java"


# static fields
.field private static final CREAM:I = -0xf1934

.field private static final DIM:I = -0x4c5772

.field private static final GOLD_HI:I = -0x5296

.field private static final RED:I = -0x1acdd5

.field private static final RED_HI:I = -0xa5bc


# instance fields
.field private day:Lorg/json/JSONObject;

.field private final faces:Lru/stalker/anomaly/Legends$Faces;

.field private final grey:Landroid/graphics/ColorMatrixColorFilter;

.field private final p:Landroid/graphics/Paint;

.field private final prefs:Landroid/content/SharedPreferences;

.field private final r:Landroid/graphics/RectF;

.field private final sw:Landroid/graphics/RectF;

.field private swAnim:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    .line 34
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendCard;->r:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    const/high16 v0, -0x40800000    # -1.0f

    .line 39
    iput v0, p0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    .line 43
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LegendCard;->prefs:Landroid/content/SharedPreferences;

    .line 45
    new-instance v0, Lru/stalker/anomaly/Legends$Faces;

    invoke-direct {v0, p1}, Lru/stalker/anomaly/Legends$Faces;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/LegendCard;->faces:Lru/stalker/anomaly/Legends$Faces;

    .line 46
    new-instance p1, Landroid/graphics/ColorMatrix;

    invoke-direct {p1}, Landroid/graphics/ColorMatrix;-><init>()V

    const v0, 0x3e19999a    # 0.15f

    .line 47
    invoke-virtual {p1, v0}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 48
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object v0, p0, Lru/stalker/anomaly/LegendCard;->grey:Landroid/graphics/ColorMatrixColorFilter;

    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LegendCard;->setClickable(Z)V

    return-void
.end method

.method private static atTail(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    .line 362
    invoke-static {p0, p1}, Lru/stalker/anomaly/LegendCard;->hm(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private static blend(IIF)I
    .locals 5

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v4, v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v4, v0

    .line 377
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method private static clock(J)Ljava/lang/String;
    .locals 7

    const-wide/16 v0, 0xe10

    cmp-long v2, p0, v0

    const-wide/16 v3, 0x3c

    if-ltz v2, :cond_0

    .line 372
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-long v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    div-long v5, p0, v3

    rem-long/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    rem-long/2addr p0, v3

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-long v1, p0, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    rem-long/2addr p0, v3

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private cut(Ljava/lang/String;F)Ljava/lang/String;
    .locals 3

    .line 390
    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    return-object p1

    .line 391
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const-string v2, "\u2026"

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 392
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dp(F)F
    .locals 1

    .line 61
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendCard;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawSlots(Landroid/graphics/Canvas;Lorg/json/JSONArray;FFIZJ)V
    .locals 31

    move-object/from16 v0, p0

    .line 297
    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONArray;->length()I

    move-result v10

    const/high16 v1, 0x41000000    # 8.0f

    .line 298
    invoke-direct {v0, v1}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v11

    move/from16 v1, p5

    int-to-float v7, v1

    const/high16 v12, 0x40000000    # 2.0f

    mul-float v1, v11, v12

    sub-float v1, v7, v1

    int-to-float v2, v10

    div-float v13, v1, v2

    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p4

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, v13

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/high16 v15, 0x40400000    # 3.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v16

    .line 299
    iget-object v1, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 300
    iget-object v1, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v8, 0x3f800000    # 1.0f

    .line 301
    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v2

    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v1

    sub-float v4, v7, v1

    const v9, 0x3f4ccccd    # 0.8f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v1

    add-float v5, p3, v1

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v3, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 302
    iget-object v1, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/16 v2, 0x30

    const v3, -0x1acdd5

    invoke-static {v3, v2}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 303
    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v2

    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v1

    sub-float v4, v7, v1

    invoke-direct {v0, v9}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v1

    add-float v5, p3, v1

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v7, v3

    move/from16 v3, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-wide/from16 v2, p7

    long-to-double v2, v2

    const-wide v4, 0x3f789374bc6a7efaL    # 0.006

    mul-double/2addr v2, v4

    .line 304
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    const v17, 0x3f0ccccd    # 0.55f

    add-float v18, v2, v17

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v10, :cond_16

    move-object/from16 v4, p2

    .line 306
    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_0

    move/from16 v27, v2

    move/from16 v26, v7

    move/from16 v25, v9

    move/from16 v23, v10

    move/from16 v24, v11

    move/from16 v22, v12

    move v5, v15

    move v12, v3

    goto/16 :goto_f

    .line 308
    :cond_0
    const-string v6, "state"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 309
    const-string v8, "alive"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    const-string v8, "killed"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    const-string v8, "canceled"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, "off"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    move/from16 v21, v2

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v6, 0x1

    move/from16 v21, v6

    .line 311
    :goto_2
    const-string v6, "atText"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 312
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v6, "at"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Lru/stalker/anomaly/LegendCard;->hm(J)Ljava/lang/String;

    move-result-object v6

    .line 313
    :cond_3
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v9, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 314
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x41100000    # 9.0f

    move/from16 v22, v12

    invoke-direct {v0, v9}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v12

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 315
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 316
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    .line 317
    invoke-direct {v0, v9}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v9

    const v23, 0x3f6b851f    # 0.92f

    mul-float v23, v23, v13

    sub-float v23, v23, v8

    sub-float v23, v23, v16

    div-float v15, v23, v22

    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v15

    invoke-static {v9, v15}, Ljava/lang/Math;->max(FF)F

    move-result v9

    int-to-float v15, v3

    mul-float/2addr v15, v13

    add-float/2addr v15, v11

    mul-float v23, v9, v22

    add-float v23, v23, v16

    add-float v23, v23, v8

    sub-float v8, v13, v23

    div-float v8, v8, v22

    add-float/2addr v15, v8

    add-float v25, v15, v9

    const v8, 0x3ef5c28f    # 0.48f

    mul-float v8, v8, p4

    add-float v26, p3, v8

    const/4 v8, 0x0

    if-eqz v19, :cond_4

    if-eqz p6, :cond_4

    .line 320
    iget-object v15, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    new-instance v24, Landroid/graphics/RadialGradient;

    const v23, 0x40066666    # 2.1f

    mul-float v27, v9, v23

    const/high16 v23, 0x43100000    # 144.0f

    mul-float v23, v23, v18

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v7, v12}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v28

    invoke-static {v7, v2}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v29

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v24 .. v30}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v23, v6

    move-object/from16 v2, v24

    move/from16 v12, v25

    move/from16 v6, v26

    move/from16 v7, v27

    invoke-virtual {v15, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 321
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v6, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 322
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_3

    :cond_4
    move-object/from16 v23, v6

    move/from16 v12, v25

    move/from16 v6, v26

    .line 324
    :goto_3
    iget-object v1, v0, Lru/stalker/anomaly/LegendCard;->faces:Lru/stalker/anomaly/Legends$Faces;

    move v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-nez v21, :cond_7

    if-nez p6, :cond_5

    goto :goto_4

    :cond_5
    if-eqz v20, :cond_6

    const/16 v7, 0xaa

    goto :goto_5

    :cond_6
    const/16 v7, 0xff

    goto :goto_5

    :cond_7
    :goto_4
    const/16 v7, 0x6e

    :goto_5
    if-nez v21, :cond_8

    if-nez v20, :cond_8

    if-nez p6, :cond_9

    :cond_8
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->grey:Landroid/graphics/ColorMatrixColorFilter;

    :cond_9
    move-object v15, v8

    move v8, v7

    move v7, v9

    move-object v9, v15

    move-object/from16 v15, v23

    move/from16 v23, v10

    move-object v10, v15

    move-object v15, v5

    move/from16 v24, v11

    move v5, v12

    const/high16 v11, 0x41100000    # 9.0f

    const v25, 0x3f4ccccd    # 0.8f

    const v26, -0x1acdd5

    const/16 v27, 0x0

    move v12, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v9}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    move-object v1, v2

    move v8, v5

    move v9, v6

    .line 325
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 326
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v3, 0x3fcccccd    # 1.6f

    if-eqz v19, :cond_a

    move v4, v3

    goto :goto_6

    :cond_a
    const v4, 0x3f99999a    # 1.2f

    :goto_6
    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 327
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/16 v4, -0x5296

    const v5, -0xa5bc

    if-eqz v19, :cond_c

    if-eqz p6, :cond_b

    move/from16 v6, v18

    goto :goto_7

    :cond_b
    const/high16 v6, 0x3f000000    # 0.5f

    :goto_7
    const/high16 v28, 0x437f0000    # 255.0f

    mul-float v6, v6, v28

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5, v6}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v6

    goto :goto_8

    :cond_c
    if-eqz v20, :cond_d

    move v6, v4

    goto :goto_8

    :cond_d
    if-eqz v21, :cond_e

    const v6, 0x55ffffff    # 3.518437E13f

    goto :goto_8

    :cond_e
    const v6, -0x554c5772

    :goto_8
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 328
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    if-eqz v20, :cond_f

    .line 330
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    mul-float v2, v7, v17

    move v3, v2

    sub-float v2, v8, v3

    move v6, v3

    sub-float v3, v9, v6

    move/from16 v28, v4

    add-float v4, v8, v6

    add-float/2addr v6, v9

    move/from16 v29, v5

    move v5, v6

    .line 332
    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 333
    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    move v1, v5

    move v5, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 335
    :cond_f
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 336
    const-string v2, "victims"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_11

    mul-float v3, v7, v25

    add-float/2addr v3, v8

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v7

    sub-float v4, v9, v4

    const/high16 v5, 0x40d00000    # 6.5f

    .line 338
    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v5

    .line 339
    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v15, -0x47dce4

    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 340
    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 341
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/16 v6, -0xd20

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 342
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 343
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41080000    # 8.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 344
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 345
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/16 v5, 0x63

    if-le v2, v5, :cond_10

    .line 346
    const-string v2, "99"

    goto :goto_9

    :cond_10
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_9
    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_a

    :cond_11
    const/high16 v5, 0x40400000    # 3.0f

    .line 348
    :goto_a
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 349
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 350
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v11}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 351
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 352
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v19, :cond_13

    if-eqz p6, :cond_12

    const/16 v15, 0xff

    goto :goto_b

    :cond_12
    const/16 v15, 0x99

    :goto_b
    const v3, -0xa5bc

    invoke-static {v3, v15}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v3

    goto :goto_e

    :cond_13
    if-eqz v20, :cond_14

    const/16 v3, 0xc0

    const/16 v4, -0x5296

    :goto_c
    invoke-static {v4, v3}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v3

    goto :goto_e

    :cond_14
    if-eqz v21, :cond_15

    const/16 v3, 0x70

    goto :goto_d

    :cond_15
    const/16 v3, 0xd0

    :goto_d
    const v4, -0x4c5772

    goto :goto_c

    :goto_e
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    add-float v2, v8, v7

    add-float v2, v2, v16

    const/high16 v3, 0x40600000    # 3.5f

    .line 353
    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    add-float/2addr v3, v9

    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_f
    add-int/lit8 v3, v12, 0x1

    move v15, v5

    move/from16 v12, v22

    move/from16 v10, v23

    move/from16 v11, v24

    move/from16 v9, v25

    move/from16 v7, v26

    move/from16 v2, v27

    goto/16 :goto_0

    .line 355
    :cond_16
    iget-object v1, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private fit(Ljava/lang/String;FFF)V
    .locals 2

    .line 382
    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-direct {p0, p3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    :goto_0
    cmpl-float v0, p3, p4

    if-lez v0, :cond_0

    .line 383
    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p2

    if-lez v0, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p3, v0

    .line 385
    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-direct {p0, p3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static hasAlive(Lorg/json/JSONArray;)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p0, :cond_1

    .line 285
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 286
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 287
    const-string v3, "state"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "alive"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static hm(J)Ljava/lang/String;
    .locals 3

    .line 359
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private on()Z
    .locals 3

    .line 59
    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "legend_on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static sameDay(J)Z
    .locals 3

    .line 365
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 366
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p0, 0x1

    .line 367
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne p1, v2, :cond_0

    const/4 p1, 0x6

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne v0, p1, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static tint(II)I
    .locals 1

    const/16 v0, 0xff

    .line 63
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static tr(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 0

    .line 92
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 93
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendCard;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 66

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 97
    iget-object v10, v0, Lru/stalker/anomaly/LegendCard;->day:Lorg/json/JSONObject;

    if-nez v10, :cond_0

    goto/16 :goto_3a

    .line 99
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/LegendCard;->getWidth()I

    move-result v11

    invoke-virtual {v0}, Lru/stalker/anomaly/LegendCard;->getHeight()I

    move-result v2

    .line 100
    invoke-direct {v0}, Lru/stalker/anomaly/LegendCard;->on()Z

    move-result v12

    .line 101
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 102
    const-string v3, "view"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 103
    const-string v3, "today"

    const-string v7, "planned"

    invoke-virtual {v10, v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 104
    const-string v3, "slots"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 105
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_1

    const/16 v16, 0x1

    goto :goto_0

    :cond_1
    const/16 v16, 0x0

    .line 106
    :goto_0
    const-string v5, "hunting"

    const-string v6, "state"

    if-eqz v15, :cond_2

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v18, 0x1

    goto :goto_1

    :cond_2
    const/16 v18, 0x0

    :goto_1
    if-eqz v16, :cond_3

    .line 108
    invoke-static {v10, v13, v14}, Lru/stalker/anomaly/Legends;->nextSlot(Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    move-result-object v19

    move-object/from16 v3, v19

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 109
    :goto_2
    const-string v4, "at"

    move/from16 v21, v12

    move-wide/from16 v22, v13

    const-wide/16 v12, 0x0

    if-eqz v16, :cond_5

    if-eqz v3, :cond_4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v24

    goto :goto_3

    :cond_4
    move-wide/from16 v24, v12

    goto :goto_3

    :cond_5
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v24

    :goto_3
    sub-long v26, v24, v22

    const-wide/16 v28, 0x3e8

    div-long v26, v26, v28

    const-wide/16 v30, 0x3c

    if-nez v18, :cond_7

    if-eqz v16, :cond_6

    if-eqz v3, :cond_7

    goto :goto_4

    .line 110
    :cond_6
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    :goto_4
    cmp-long v14, v24, v12

    if-lez v14, :cond_7

    cmp-long v14, v26, v12

    if-lez v14, :cond_7

    const-string v14, "announceMin"

    const/16 v12, 0x3c

    invoke-virtual {v10, v14, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    int-to-long v12, v12

    mul-long v12, v12, v30

    cmp-long v12, v26, v12

    if-gtz v12, :cond_7

    const/4 v12, 0x1

    goto :goto_5

    :cond_7
    const/4 v12, 0x0

    :goto_5
    if-eqz v15, :cond_8

    .line 112
    invoke-static {v15}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v13

    :goto_6
    move v14, v12

    move-object/from16 v34, v13

    goto :goto_7

    :cond_8
    if-eqz v3, :cond_9

    invoke-static {v3}, Lru/stalker/anomaly/Legends;->kind(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    :cond_9
    const-string v13, "bloodsucker"

    goto :goto_6

    .line 113
    :goto_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    move/from16 v35, v14

    if-nez v18, :cond_b

    if-eqz v35, :cond_a

    goto :goto_8

    :cond_a
    move-object/from16 v36, v15

    const/high16 v14, 0x3f000000    # 0.5f

    goto :goto_9

    :cond_b
    :goto_8
    move-object/from16 v36, v15

    long-to-double v14, v12

    const-wide v38, 0x3f747ae147ae147bL    # 0.005

    mul-double v14, v14, v38

    .line 114
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    const v15, 0x3ecccccd    # 0.4f

    mul-float/2addr v14, v15

    const v15, 0x3f19999a    # 0.6f

    add-float/2addr v14, v15

    :goto_9
    const/high16 v15, 0x41000000    # 8.0f

    move-object/from16 v38, v3

    .line 115
    invoke-direct {v0, v15}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    if-eqz v16, :cond_c

    const/16 v40, 0x0

    const/high16 v15, 0x42200000    # 40.0f

    .line 116
    invoke-direct {v0, v15}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v15

    move-object/from16 v41, v4

    int-to-float v4, v2

    const v42, 0x3eb851ec    # 0.36f

    mul-float v4, v4, v42

    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v15, v4

    goto :goto_a

    :cond_c
    move-object/from16 v41, v4

    const/16 v40, 0x0

    move/from16 v15, v40

    :goto_a
    int-to-float v2, v2

    sub-float v50, v2, v15

    .line 117
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->r:Landroid/graphics/RectF;

    move/from16 v46, v2

    move-object/from16 v51, v5

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v5

    move-object/from16 v52, v6

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    move-wide/from16 v53, v12

    int-to-float v12, v11

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v13

    sub-float v13, v12, v13

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v42

    sub-float v2, v46, v42

    invoke-virtual {v4, v5, v6, v13, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 119
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 120
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    new-instance v42, Landroid/graphics/LinearGradient;

    invoke-virtual {v0}, Lru/stalker/anomaly/LegendCard;->isPressed()Z

    move-result v4

    if-eqz v4, :cond_d

    const v4, -0xfcfecee

    goto :goto_b

    :cond_d
    const v4, -0xfddf3f5

    :goto_b
    move/from16 v47, v4

    const v48, -0xff3f9fa

    sget-object v49, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    invoke-direct/range {v42 .. v49}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v42

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 121
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, 0x3ea8f5c3    # 0.33f

    mul-float v13, v50, v2

    const/high16 v2, 0x41200000    # 10.0f

    .line 122
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v4

    add-float v5, v4, v13

    const/high16 v4, 0x40000000    # 2.0f

    div-float v6, v50, v4

    .line 123
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    new-instance v55, Landroid/graphics/RadialGradient;

    const v42, 0x40266666    # 2.6f

    mul-float v58, v13, v42

    if-eqz v21, :cond_e

    const/16 v42, 0x70

    goto :goto_c

    :cond_e
    const/16 v42, 0x30

    :goto_c
    move/from16 v2, v42

    int-to-float v2, v2

    if-nez v18, :cond_10

    if-eqz v35, :cond_f

    goto :goto_d

    :cond_f
    const v42, 0x3f19999a    # 0.6f

    goto :goto_e

    :cond_10
    :goto_d
    const v42, 0x3e99999a    # 0.3f

    add-float v42, v14, v42

    :goto_e
    mul-float v2, v2, v42

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v42, v11

    const v11, -0x1acdd5

    invoke-static {v11, v2}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v59

    const/4 v2, 0x0

    invoke-static {v11, v2}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v60

    sget-object v61, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v56, v5

    move/from16 v57, v6

    invoke-direct/range {v55 .. v61}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v55

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 125
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 126
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 127
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 128
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v6, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 129
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-nez v18, :cond_13

    if-eqz v35, :cond_11

    goto :goto_f

    :cond_11
    if-eqz v21, :cond_12

    const/high16 v6, 0x42e00000    # 112.0f

    goto :goto_10

    :cond_12
    const/high16 v6, 0x42800000    # 64.0f

    goto :goto_10

    :cond_13
    :goto_f
    const/high16 v6, 0x431f0000    # 159.0f

    mul-float/2addr v14, v6

    const/high16 v6, 0x42c00000    # 96.0f

    add-float/2addr v6, v14

    :goto_10
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v11, v6}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->r:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 131
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 132
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v21, :cond_14

    const/16 v4, 0xe0

    goto :goto_11

    :cond_14
    const/16 v4, 0x70

    :goto_11
    invoke-static {v11, v4}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 133
    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    move/from16 v20, v2

    move v2, v3

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, v12

    const/high16 v6, 0x40200000    # 2.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    move-object/from16 v19, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    move-object/from16 v11, v38

    move-object/from16 v62, v41

    move-object/from16 v63, v51

    move-object/from16 v14, v52

    move/from16 v41, v12

    const/high16 v12, 0x41200000    # 10.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 135
    iget-object v1, v0, Lru/stalker/anomaly/LegendCard;->faces:Lru/stalker/anomaly/Legends$Faces;

    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/16 v43, 0xff

    if-eqz v21, :cond_15

    move/from16 v2, v43

    goto :goto_12

    :cond_15
    const/16 v2, 0x96

    :goto_12
    if-eqz v21, :cond_16

    move-object/from16 v4, v19

    move-object/from16 v19, v9

    move-object v9, v4

    move-object/from16 v64, v7

    move v7, v13

    move-object/from16 v4, v34

    move/from16 v5, v56

    move/from16 v6, v57

    move-object v13, v8

    goto :goto_13

    :cond_16
    iget-object v4, v0, Lru/stalker/anomaly/LegendCard;->grey:Landroid/graphics/ColorMatrixColorFilter;

    move-object/from16 v64, v7

    move-object/from16 v19, v9

    move v7, v13

    move/from16 v5, v56

    move/from16 v6, v57

    move-object v9, v4

    move-object v13, v8

    move-object/from16 v4, v34

    :goto_13
    move v8, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v9}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    move-object v1, v2

    .line 136
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 137
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v3, 0x3fe66666    # 1.8f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 138
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v18, :cond_17

    const v3, -0xa5bc

    goto :goto_14

    :cond_17
    const v3, -0x1acdd5

    :goto_14
    if-eqz v21, :cond_18

    move/from16 v8, v43

    goto :goto_15

    :cond_18
    const/16 v8, 0x80

    :goto_15
    invoke-static {v3, v8}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 140
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz v21, :cond_19

    const/high16 v2, 0x3f800000    # 1.0f

    move v9, v2

    goto :goto_16

    :cond_19
    move/from16 v9, v40

    .line 145
    :goto_16
    iget v2, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    cmpg-float v2, v2, v40

    if-gez v2, :cond_1a

    iput v9, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    .line 146
    :cond_1a
    iget v2, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    sub-float v3, v9, v2

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v6

    add-float/2addr v2, v3

    iput v2, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    sub-float v2, v9, v2

    .line 147
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3ca3d70a    # 0.02f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1b

    iput v9, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    :cond_1b
    const/high16 v2, 0x41900000    # 18.0f

    .line 148
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v2

    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    .line 149
    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v8

    sub-float v8, v41, v8

    sub-float/2addr v8, v3

    move/from16 v17, v2

    const/high16 v2, 0x41100000    # 9.0f

    move/from16 v34, v3

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v44

    sub-float v12, v41, v44

    invoke-direct {v0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v44

    add-float v2, v44, v17

    invoke-virtual {v6, v8, v3, v12, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 150
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v3, -0x47dce4

    iget v6, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    const v8, -0xc5c9ce

    invoke-static {v8, v3, v6}, Lru/stalker/anomaly/LegendCard;->blend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 151
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v17, v3

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 152
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v6, -0xa142f

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 153
    iget-object v2, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v3

    sub-float v6, v34, v17

    iget v8, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    mul-float/2addr v6, v8

    add-float/2addr v2, v6

    .line 154
    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/high16 v8, 0x40200000    # 2.5f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v8

    sub-float/2addr v3, v8

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v3, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v5, v7

    const/high16 v12, 0x41200000    # 10.0f

    .line 157
    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v2

    add-float/2addr v5, v2

    sub-float v2, v41, v5

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    .line 158
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 159
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 160
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41280000    # 10.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 161
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v7, 0x3e3851ec    # 0.18f

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 162
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v21, :cond_1c

    move/from16 v7, v43

    goto :goto_17

    :cond_1c
    const/16 v7, 0xa0

    :goto_17
    const v8, -0xa5bc

    invoke-static {v8, v7}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v16, :cond_1d

    .line 163
    const-string v3, "\u041b\u0415\u0413\u0415\u041d\u0414\u042b \u0417\u041e\u041d\u042b"

    goto :goto_18

    :cond_1d
    const-string v3, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0414\u041d\u042f"

    :goto_18
    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 165
    iget-object v7, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v8

    sub-float/2addr v7, v8

    sub-float/2addr v7, v5

    .line 166
    :goto_19
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    cmpl-float v8, v8, v7

    if-lez v8, :cond_1e

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getLetterSpacing()F

    move-result v8

    const v12, 0x3ca3d70a    # 0.02f

    cmpl-float v8, v8, v12

    if-lez v8, :cond_1e

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getLetterSpacing()F

    move-result v12

    const v34, 0x3d23d70a    # 0.04f

    sub-float v12, v12, v34

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    goto :goto_19

    .line 167
    :cond_1e
    :goto_1a
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    cmpl-float v8, v8, v7

    if-lez v8, :cond_1f

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v8

    const/high16 v12, 0x40f00000    # 7.5f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v12

    cmpl-float v8, v8, v12

    if-lez v8, :cond_1f

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v12

    const v34, 0x3f70a3d7    # 0.94f

    mul-float v12, v12, v34

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_1a

    :cond_1f
    const/high16 v7, 0x41100000    # 9.0f

    .line 168
    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v7

    const v8, 0x3f3851ec    # 0.72f

    mul-float v8, v8, v17

    add-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 169
    iget-object v7, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, v5

    if-eqz v21, :cond_20

    .line 170
    const-string v7, "\u0412\u041a\u041b\u042e\u0427\u0415\u041d\u042b"

    goto :goto_1b

    :cond_20
    const-string v7, "\u0412\u042b\u041a\u041b\u042e\u0427\u0415\u041d\u042b"

    :goto_1b
    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v16, :cond_22

    if-eqz v21, :cond_21

    .line 171
    const-string v7, "\u0412\u041a\u041b\u042e\u0427\u0415\u041d\u0410"

    goto :goto_1c

    :cond_21
    const-string v7, "\u0412\u042b\u041a\u041b\u042e\u0427\u0415\u041d\u0410"

    :goto_1c
    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 172
    :cond_22
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x41080000    # 8.5f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v12

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 173
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v12, 0x3dcccccd    # 0.1f

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 174
    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    const/high16 v12, 0x40a00000    # 5.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v12

    sub-float/2addr v8, v12

    iget-object v12, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v12, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    sub-float/2addr v8, v12

    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v17

    add-float v3, v3, v17

    cmpl-float v3, v8, v3

    if-lez v3, :cond_24

    .line 175
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 176
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v21, :cond_23

    const/16 v8, -0x6578

    goto :goto_1d

    :cond_23
    const v8, -0x4c5772

    :goto_1d
    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v8

    sub-float/2addr v3, v8

    iget-object v8, v0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v12

    add-float/2addr v8, v12

    iget-object v12, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v8, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 178
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 181
    :cond_24
    const-string v3, "reward"

    const/16 v7, 0x3e8

    invoke-virtual {v10, v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-eqz v36, :cond_25

    .line 182
    const-string v7, "nick"

    move-object/from16 v8, v36

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1e

    :cond_25
    move-object/from16 v8, v36

    const-string v7, "todayNick"

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 183
    :goto_1e
    invoke-static {v4}, Lru/stalker/anomaly/Legends;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v8, :cond_26

    .line 184
    const-string v6, "victims"

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    goto :goto_1f

    :cond_26
    const/4 v6, 0x0

    .line 185
    :goto_1f
    const-string v34, "\u0423\u0431\u0435\u0439 \u2014 +"

    move-object/from16 v36, v4

    const-string v4, " \u00b7 "

    const-string v41, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v44, ""

    if-eqz v16, :cond_38

    if-eqz v8, :cond_27

    .line 186
    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v65, v45

    move/from16 v45, v6

    move-object/from16 v6, v65

    goto :goto_20

    :cond_27
    move/from16 v45, v6

    move-object/from16 v6, v44

    :goto_20
    if-eqz v18, :cond_2a

    .line 188
    const-string v3, "until"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v24

    sub-long v24, v24, v22

    move/from16 v47, v15

    div-long v14, v24, v28

    move/from16 v48, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 189
    const-string v3, " \u043e\u0445\u043e\u0442\u0438\u0442\u0441\u044f \u043d\u0430 "

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 190
    const-string v7, "place"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-lez v45, :cond_28

    .line 191
    invoke-static/range {v45 .. v45}, Lru/stalker/anomaly/Legends;->victims(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    :goto_21
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_22

    :cond_28
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_29

    move-object/from16 v4, v44

    goto :goto_22

    :cond_29
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_21

    :goto_22
    const-string v7, "\u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-long v11, v5, v30

    .line 192
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    rem-long v5, v5, v30

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v11, v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%d:%02d"

    invoke-static {v8, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_23
    move-object/from16 v12, v19

    :goto_24
    const/4 v5, 0x0

    goto/16 :goto_34

    :cond_2a
    move/from16 v48, v5

    move/from16 v47, v15

    .line 193
    const-string v5, "killed"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2c

    .line 194
    const-string v4, " \u0443\u0431\u0438\u043b \u043b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u043e\u0433\u043e "

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v36 .. v36}, Lru/stalker/anomaly/Legends;->gen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 195
    const-string v5, "tokens"

    invoke-virtual {v8, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    int-to-long v5, v3

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v41 .. v41}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-lez v45, :cond_2b

    const-string v6, " \u00b7 \u0434\u043e \u0433\u0438\u0431\u0435\u043b\u0438 \u2014 "

    invoke-static {v6}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v45 .. v45}, Lru/stalker/anomaly/Legends;->victimsShort(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_25

    :cond_2b
    move-object/from16 v6, v44

    :goto_25
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "+"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_26
    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    goto :goto_23

    .line 196
    :cond_2c
    const-string v5, "won"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 197
    const-string v3, " \u0443\u0431\u0438\u043b "

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-lez v45, :cond_2d

    .line 198
    invoke-static/range {v45 .. v45}, Lru/stalker/anomaly/Legends;->victims(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_27

    :cond_2d
    move-object/from16 v4, v44

    :goto_27
    const-string v5, "\u0438\u0434\u0451\u0442 \u043a \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c\u0443"

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_23

    .line 199
    :cond_2e
    const-string v4, "escaped"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 200
    const-string v3, " \u0443\u0448\u0451\u043b \u043e\u0442 "

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 201
    const-string v4, "\u0411\u0440\u043e\u0434\u0438\u0442 \u043f\u043e \u0417\u043e\u043d\u0435 \u0438 \u0438\u0449\u0435\u0442 \u043d\u043e\u0432\u0443\u044e \u0446\u0435\u043b\u044c"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_23

    :cond_2f
    if-eqz v35, :cond_30

    .line 203
    const-string v4, "kind"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Legends;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " \u2014 \u0447\u0435\u0440\u0435\u0437 "

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v26 .. v27}, Lru/stalker/anomaly/LegendCard;->clock(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 204
    const-string v5, "\u0411\u0443\u0434\u044c \u0432 \u0438\u0433\u0440\u0435 \u2014 \u0432\u044b\u0431\u0435\u0440\u0435\u0442 \u043e\u0434\u043d\u043e\u0433\u043e \u0438\u0437 \u0432\u0430\u0441 \u00b7 +"

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    int-to-long v6, v3

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_26

    :cond_30
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 208
    :goto_28
    invoke-virtual/range {v19 .. v19}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v4, v7, :cond_32

    move-object/from16 v12, v19

    .line 209
    invoke-virtual {v12, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_31

    .line 210
    const-string v8, "alive"

    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_31

    add-int/lit8 v5, v5, 0x1

    const-string v8, "victims"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v6, v7

    :cond_31
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v19, v12

    goto :goto_28

    :cond_32
    move-object/from16 v12, v19

    if-lez v5, :cond_35

    const/4 v15, 0x1

    if-ne v5, v15, :cond_33

    .line 213
    const-string v4, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430 \u0431\u0440\u043e\u0434\u0438\u0442 \u043f\u043e \u0417\u043e\u043d\u0435"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_29

    :cond_33
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "%d \u043b\u0435\u0433\u0435\u043d\u0434\u044b \u0431\u0440\u043e\u0434\u044f\u0442 \u043f\u043e \u0417\u043e\u043d\u0435"

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :goto_29
    if-lez v6, :cond_34

    .line 214
    const-string v5, "\u041d\u0430 \u0441\u0447\u0435\u0442\u0443 "

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    int-to-long v7, v6

    const-string v11, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v14, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    const-string v15, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-static {v7, v8, v15, v11, v14}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, " \u00b7 \u0443\u0431\u0435\u0439 \u2014 +"

    invoke-static {v8}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    int-to-long v14, v3

    invoke-static {v14, v15}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2b

    .line 215
    :cond_34
    invoke-static/range {v34 .. v34}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    int-to-long v6, v3

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v41 .. v41}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2b

    :cond_35
    if-eqz v11, :cond_37

    .line 217
    const-string v4, "kind"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Legends;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->sameDay(J)Z

    move-result v5

    if-eqz v5, :cond_36

    const-string v5, " \u2014 \u0441\u0435\u0433\u043e\u0434\u043d\u044f \u0432 "

    goto :goto_2a

    :cond_36
    const-string v5, " \u2014 \u0437\u0430\u0432\u0442\u0440\u0430 \u0432 "

    :goto_2a
    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->hm(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 218
    invoke-static/range {v34 .. v34}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    int-to-long v6, v3

    invoke-static {v6, v7}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v41 .. v41}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2b
    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    goto/16 :goto_24

    .line 220
    :cond_37
    const-string v3, "\u041d\u043e\u0432\u044b\u0435 \u043b\u0435\u0433\u0435\u043d\u0434\u044b \u2014 \u0437\u0430\u0432\u0442\u0440\u0430"

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 221
    const-string v4, "\u041a\u0430\u0436\u0434\u044b\u0439 \u0432\u0435\u0447\u0435\u0440 \u0441 "

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v12, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    move-object/from16 v7, v62

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/anomaly/LegendCard;->hm(J)Ljava/lang/String;

    move-result-object v6

    const-string v7, " \u043f\u043e \u041c\u043e\u0441\u043a\u0432\u0435"

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_34

    :cond_38
    move/from16 v48, v5

    move/from16 v47, v15

    move-object/from16 v12, v19

    const/4 v5, 0x0

    const/4 v15, 0x1

    if-eqz v18, :cond_39

    move-object/from16 v6, v63

    goto :goto_2c

    :cond_39
    if-eqz v8, :cond_3a

    .line 224
    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_2c

    :cond_3a
    move-object v6, v13

    :goto_2c
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v11

    const/4 v14, -0x1

    sparse-switch v11, :sswitch_data_0

    goto :goto_2e

    :sswitch_0
    move-object/from16 v11, v63

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3b

    goto :goto_2e

    :cond_3b
    const/4 v6, 0x3

    goto :goto_2d

    :sswitch_1
    const-string v11, "won"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3c

    goto :goto_2e

    :cond_3c
    const/4 v6, 0x2

    :goto_2d
    move v14, v6

    goto :goto_2e

    :sswitch_2
    const-string v11, "killed"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3d

    goto :goto_2e

    :cond_3d
    move v14, v15

    goto :goto_2e

    :sswitch_3
    const-string v11, "escaped"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    goto :goto_2e

    :cond_3e
    move v14, v5

    :goto_2e
    packed-switch v14, :pswitch_data_0

    .line 245
    const-string v4, "canceled"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 246
    const-string v3, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u043d\u0435 \u043d\u0430\u0448\u043b\u0430 \u0446\u0435\u043b\u044c"

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 247
    const-string v4, "\u041d\u043e\u0432\u0430\u044f \u043e\u0445\u043e\u0442\u0430 \u2014 \u0437\u0430\u0432\u0442\u0440\u0430"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->atTail(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_34

    :cond_3f
    if-eqz v35, :cond_40

    .line 250
    const-string v4, "\u0412\u044b\u0439\u0434\u0435\u0442 \u043d\u0430 \u043e\u0445\u043e\u0442\u0443 \u0447\u0435\u0440\u0435\u0437 "

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v26 .. v27}, Lru/stalker/anomaly/LegendCard;->clock(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_30

    :cond_40
    const-wide/16 v32, 0x0

    cmp-long v4, v24, v32

    if-lez v4, :cond_42

    .line 251
    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->sameDay(J)Z

    move-result v4

    if-eqz v4, :cond_41

    const-string v4, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0432 "

    goto :goto_2f

    :cond_41
    const-string v4, "\u0417\u0430\u0432\u0442\u0440\u0430 \u0432 "

    :goto_2f
    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->hm(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_30

    .line 252
    :cond_42
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0441 %02d:00 \u0434\u043e %02d:00"

    invoke-static {v6}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "from"

    const/16 v8, 0xc

    invoke-virtual {v10, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "to"

    const/16 v11, 0x17

    invoke-virtual {v10, v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v4, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :goto_30
    if-eqz v35, :cond_43

    .line 253
    const-string v6, "\u0411\u0443\u0434\u044c \u0432 \u0438\u0433\u0440\u0435 \u2014 \u0432\u044b\u0431\u0435\u0440\u0435\u0442 \u043e\u0434\u043d\u043e\u0433\u043e \u0438\u0437 \u0432\u0430\u0441 \u00b7 +"

    invoke-static {v6}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    int-to-long v7, v3

    invoke-static {v7, v8}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_33

    .line 254
    :cond_43
    invoke-static/range {v34 .. v34}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    int-to-long v7, v3

    invoke-static {v7, v8}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v41 .. v41}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_33

    .line 226
    :pswitch_0
    const-string v3, "until"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    sub-long v14, v14, v22

    div-long v14, v14, v28

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 227
    const-string v3, "\u041e\u0445\u043e\u0442\u0438\u0442\u0441\u044f \u043d\u0430 "

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 228
    const-string v7, "place"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 229
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_44

    move-object/from16 v4, v44

    goto :goto_31

    :cond_44
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_31
    const-string v7, "\u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-long v14, v5, v30

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    rem-long v5, v5, v30

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v11, v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%d:%02d"

    invoke-static {v8, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_34

    .line 237
    :pswitch_1
    const-string v3, "\u0423\u0431\u0438\u043b \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 "

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 238
    const-string v4, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430 \u043f\u043e\u0431\u0435\u0434\u0438\u043b\u0430 \u00b7 \u043d\u043e\u0432\u0430\u044f \u2014 \u0437\u0430\u0432\u0442\u0440\u0430"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->atTail(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_34

    .line 233
    :pswitch_2
    const-string v4, " \u0443\u0431\u0438\u043b \u043b\u0435\u0433\u0435\u043d\u0434\u0443"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v8, :cond_45

    .line 234
    const-string v5, "tokens"

    invoke-virtual {v8, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_32

    :cond_45
    const-string v5, "todayTokens"

    invoke-virtual {v10, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    :goto_32
    int-to-long v5, v3

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    const-string v5, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u00b7 \u043d\u043e\u0432\u0430\u044f \u2014 \u0437\u0430\u0432\u0442\u0440\u0430"

    invoke-static {v5}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->atTail(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "+"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_33
    move-object/from16 v65, v4

    move-object v4, v3

    move-object/from16 v3, v65

    goto :goto_34

    .line 241
    :pswitch_3
    const-string v3, "\u0423\u0448\u0451\u043b \u043e\u0442 "

    invoke-static {v3}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 242
    const-string v4, "\u041d\u043e\u0432\u0430\u044f \u043e\u0445\u043e\u0442\u0430 \u2014 \u0437\u0430\u0432\u0442\u0440\u0430"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {v24 .. v25}, Lru/stalker/anomaly/LegendCard;->atTail(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_34
    if-nez v21, :cond_47

    .line 256
    const-string v4, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e: \u0432\u0430\u0441 \u043d\u0435 \u0432\u044b\u0431\u0435\u0440\u0443\u0442"

    invoke-static {v4}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_46
    move/from16 v8, v48

    goto/16 :goto_37

    :cond_47
    if-nez v16, :cond_46

    if-nez v18, :cond_46

    move-object/from16 v5, v64

    .line 257
    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_46

    .line 258
    const-string v5, "recent"

    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_46

    .line 259
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_46

    const/high16 v6, 0x42a00000    # 80.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    cmpl-float v6, v46, v6

    if-lez v6, :cond_46

    .line 260
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0431\u0438\u0432\u0430\u043b\u0438: "

    invoke-static {v7}, Lru/stalker/anomaly/LegendCard;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    .line 261
    :goto_35
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_49

    if-lez v7, :cond_48

    const-string v8, ", "

    goto :goto_36

    :cond_48
    move-object/from16 v8, v44

    :goto_36
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v10, "nick"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_35

    .line 262
    :cond_49
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v7, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 263
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x41180000    # 9.5f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 264
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    move/from16 v7, v40

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 265
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/16 v7, -0x5296

    const/16 v8, 0xb0

    invoke-static {v7, v8}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5, v2}, Lru/stalker/anomaly/LegendCard;->cut(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v7

    sub-float v6, v46, v7

    iget-object v7, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    move/from16 v8, v48

    invoke-virtual {v1, v5, v8, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 269
    :goto_37
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 270
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const v6, 0x3c23d70a    # 0.01f

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v5, 0x41500000    # 13.0f

    const/high16 v6, 0x41280000    # 10.5f

    .line 271
    invoke-direct {v0, v3, v2, v5, v6}, Lru/stalker/anomaly/LegendCard;->fit(Ljava/lang/String;FFF)V

    .line 272
    iget-object v5, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v21, :cond_4a

    move/from16 v6, v43

    goto :goto_38

    :cond_4a
    const/16 v6, 0x99

    :goto_38
    const v7, -0xf1934

    invoke-static {v7, v6}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 273
    invoke-direct {v0, v3, v2}, Lru/stalker/anomaly/LegendCard;->cut(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v3

    const/high16 v37, 0x3f000000    # 0.5f

    mul-float v14, v50, v37

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v5

    add-float/2addr v5, v14

    iget-object v6, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 274
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 275
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v6, 0x41280000    # 10.5f

    .line 276
    invoke-direct {v0, v4, v2, v6, v3}, Lru/stalker/anomaly/LegendCard;->fit(Ljava/lang/String;FFF)V

    .line 277
    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    if-eqz v21, :cond_4b

    goto :goto_39

    :cond_4b
    const/16 v43, 0x99

    :goto_39
    move/from16 v5, v43

    const v6, -0x4c5772

    invoke-static {v6, v5}, Lru/stalker/anomaly/LegendCard;->tint(II)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 278
    invoke-direct {v0, v4, v2}, Lru/stalker/anomaly/LegendCard;->cut(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41980000    # 19.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v3

    add-float/2addr v14, v3

    iget-object v3, v0, Lru/stalker/anomaly/LegendCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move-object v2, v12

    if-eqz v16, :cond_4c

    move/from16 v6, v21

    move/from16 v5, v42

    move/from16 v4, v47

    move/from16 v3, v50

    move-wide/from16 v7, v53

    .line 279
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/LegendCard;->drawSlots(Landroid/graphics/Canvas;Lorg/json/JSONArray;FFIZJ)V

    .line 280
    :cond_4c
    iget v1, v0, Lru/stalker/anomaly/LegendCard;->swAnim:F

    cmpl-float v1, v1, v9

    if-eqz v1, :cond_4d

    invoke-virtual {v0}, Lru/stalker/anomaly/LegendCard;->postInvalidateOnAnimation()V

    return-void

    :cond_4d
    if-nez v18, :cond_4f

    if-nez v35, :cond_4f

    if-eqz v16, :cond_4e

    .line 281
    invoke-static {v2}, Lru/stalker/anomaly/LegendCard;->hasAlive(Lorg/json/JSONArray;)Z

    move-result v1

    if-eqz v1, :cond_4e

    goto :goto_3b

    :cond_4e
    :goto_3a
    return-void

    :cond_4f
    :goto_3b
    if-eqz v35, :cond_50

    const-wide/16 v1, 0xfa

    goto :goto_3c

    :cond_50
    const-wide/16 v1, 0x64

    :goto_3c
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/LegendCard;->postInvalidateDelayed(J)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x574c6ffd -> :sswitch_3
        -0x436f1783 -> :sswitch_2
        0x1cc96 -> :sswitch_1
        0x4b737f6f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 66
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 67
    iget-object v2, p0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v4

    sub-float/2addr v2, v4

    cmpl-float v2, v0, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ltz v2, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, v6}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v6

    add-float/2addr v2, v6

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v2

    sub-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LegendCard;->sw:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LegendCard;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v4

    .line 68
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_4

    if-eq p1, v5, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    return v5

    .line 83
    :cond_1
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/LegendCard;->setPressed(Z)V

    return v5

    .line 73
    :cond_2
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/LegendCard;->setPressed(Z)V

    if-eqz v0, :cond_3

    .line 75
    iget-object p1, p0, Lru/stalker/anomaly/LegendCard;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-direct {p0}, Lru/stalker/anomaly/LegendCard;->on()Z

    move-result v0

    xor-int/2addr v0, v5

    const-string v1, "legend_on"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/LegendCard;->performHapticFeedback(I)Z

    .line 77
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendCard;->invalidate()V

    goto :goto_1

    .line 79
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendCard;->performClick()Z

    :goto_1
    return v5

    :cond_4
    xor-int/lit8 p1, v0, 0x1

    .line 70
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LegendCard;->setPressed(Z)V

    return v5
.end method

.method public performClick()Z
    .locals 1

    .line 89
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method set(Lorg/json/JSONObject;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lru/stalker/anomaly/LegendCard;->day:Lorg/json/JSONObject;

    .line 56
    invoke-virtual {p0}, Lru/stalker/anomaly/LegendCard;->invalidate()V

    return-void
.end method
