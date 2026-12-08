.class final Lru/stalker/anomaly/MpHq$FighterPlate;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FighterPlate"
.end annotation


# instance fields
.field me:Lorg/json/JSONObject;

.field private final p:Landroid/graphics/Paint;

.field private final t0:J

.field week:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 202
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 199
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    .line 200
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/MpHq$FighterPlate;->t0:J

    const/4 p1, 0x1

    .line 202
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpHq$FighterPlate;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 205
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$FighterPlate;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 206
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$FighterPlate;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$FighterPlate;->getHeight()I

    move-result v2

    int-to-float v9, v2

    .line 207
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    const/4 v11, 0x0

    goto :goto_0

    :cond_0
    const-string v3, "mp"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    move-object v11, v2

    :goto_0
    if-nez v11, :cond_1

    const-wide/16 v2, 0x0

    goto :goto_1

    .line 208
    :cond_1
    const-string v2, "points"

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    :goto_1
    move-wide v12, v2

    .line 209
    invoke-static {v12, v13}, Lru/stalker/anomaly/MpHq;->rankOf(J)I

    move-result v5

    invoke-static {v5}, Lru/stalker/anomaly/MpHq;->rankColor(I)I

    move-result v14

    .line 210
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    invoke-static {v1, v8, v9, v14, v2}, Lru/stalker/anomaly/MpHq;->plate(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;)V

    const/high16 v15, 0x41080000    # 8.5f

    const v2, -0x655852

    const/4 v3, 0x1

    .line 211
    invoke-static {v7, v15, v2, v3}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    const v6, 0x3e23d70a    # 0.16f

    .line 212
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v6, 0x41200000    # 10.0f

    .line 213
    invoke-static {v7, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    const-string v6, "\u0422\u0412\u041e\u0419 \u0411\u041e\u0415\u0426"

    invoke-virtual {v1, v6, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 214
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    move-object/from16 v22, v11

    iget-wide v10, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->t0:J

    sub-long/2addr v2, v10

    long-to-double v2, v2

    const-wide v10, 0x4082c00000000000L    # 600.0

    div-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v10

    add-double/2addr v2, v10

    double-to-float v2, v2

    const/high16 v3, 0x42080000    # 34.0f

    .line 215
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v24

    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v9

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    .line 216
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    new-instance v23, Landroid/graphics/RadialGradient;

    const v10, 0x3fd9999a    # 1.7f

    mul-float v26, v4, v10

    const/high16 v10, 0x42400000    # 48.0f

    mul-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/lit8 v2, v2, 0x30

    invoke-static {v14, v2}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v27

    const/4 v10, 0x0

    invoke-static {v14, v10}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v28

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v25, v3

    invoke-direct/range {v23 .. v29}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v11, v23

    move/from16 v2, v24

    move/from16 v15, v26

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 217
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v15, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 218
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v6, 0x5

    if-lt v5, v6, :cond_2

    const v6, 0x3f47ae14    # 0.78f

    goto :goto_2

    :cond_2
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_2
    mul-float/2addr v4, v6

    .line 219
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    const/4 v10, 0x1

    const/high16 v15, 0x41200000    # 10.0f

    const v16, -0x655852

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    const/high16 v2, 0x42840000    # 66.0f

    .line 220
    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v7, v15}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float v17, v8, v3

    const/high16 v3, 0x41680000    # 14.5f

    .line 221
    invoke-static {v7, v3, v14, v10}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 222
    invoke-static {v5}, Lru/stalker/anomaly/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    sub-float v6, v17, v2

    .line 223
    invoke-static {v3, v4, v6}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v15, 0x42140000    # 37.0f

    .line 224
    invoke-static {v7, v15}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v15

    invoke-virtual {v1, v4, v2, v15, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41300000    # 11.0f

    const v15, -0x17110e

    .line 225
    invoke-static {v7, v3, v15, v10}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 226
    invoke-static {v12, v13}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v4

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u041e\u0427\u041a."

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/high16 v10, 0x42540000    # 53.0f

    invoke-static {v7, v10}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v1, v15, v2, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x42700000    # 60.0f

    .line 227
    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v7, v10}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v10

    .line 228
    iget-object v15, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    const v11, 0x40ffffff    # 7.9999995f

    invoke-virtual {v15, v11}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v10, v3

    move v11, v6

    .line 229
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    move v15, v10

    move v10, v5

    move v5, v15

    move-object v15, v4

    move/from16 v4, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v10, 0x1

    .line 230
    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v4, v4

    if-ge v1, v4, :cond_3

    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v4, v4, v10

    move/from16 v26, v1

    move v6, v2

    int-to-long v1, v4

    sub-long v1, v12, v1

    long-to-float v1, v1

    sget-object v2, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v2, v2, v26

    sget-object v4, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v4, v4, v10

    sub-int/2addr v2, v4

    int-to-float v2, v2

    div-float/2addr v1, v2

    goto :goto_3

    :cond_3
    move/from16 v26, v1

    move v6, v2

    const/high16 v1, 0x3f800000    # 1.0f

    .line 231
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    move/from16 v27, v3

    const v3, 0x3f19999a    # 0.6f

    move-object/from16 v21, v4

    const/16 v4, 0xff

    invoke-static {v14, v3, v4}, Lru/stalker/anomaly/MpLobby;->shade(IFI)I

    move-result v3

    move/from16 v20, v14

    move-object/from16 v14, v21

    const v4, -0x17110e

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v28, v16

    const/16 v16, 0x0

    const/high16 v29, 0x41200000    # 10.0f

    const/16 v18, 0x0

    move/from16 v19, v28

    move/from16 v28, v8

    move/from16 v8, v19

    move/from16 v19, v3

    move-object v3, v15

    move v15, v6

    const/high16 v6, 0x41080000    # 8.5f

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v2, 0x3ca3d70a    # 0.02f

    const/high16 v14, 0x3f800000    # 1.0f

    .line 232
    invoke-static {v14, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v1, v11

    add-float v2, v15, v1

    move/from16 v19, v6

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v2

    move/from16 v16, v9

    move v2, v15

    move/from16 v9, v19

    move/from16 v14, v26

    move-object v15, v3

    move/from16 v3, v27

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 233
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 234
    invoke-static {v7, v9, v8, v3}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 235
    sget-object v3, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    array-length v3, v3

    if-ge v14, v3, :cond_4

    .line 236
    invoke-static {v14}, Lru/stalker/anomaly/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lru/stalker/anomaly/MpHq;->RANK_FROM:[I

    aget v5, v5, v14

    int-to-long v5, v5

    sub-long/2addr v5, v12

    invoke-static {v5, v6}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u0414\u041e \u00ab"

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u00bb "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 237
    :cond_4
    const-string v3, "\u0412\u042b\u0421\u0428\u0415\u0415 \u0417\u0412\u0410\u041d\u0418\u0415"

    .line 238
    :goto_4
    invoke-static {v4, v3, v11}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v5, 0x42960000    # 75.0f

    .line 239
    invoke-static {v7, v5}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x41180000    # 9.5f

    const/4 v3, 0x1

    const v4, -0x17110e

    .line 240
    invoke-static {v7, v2, v4, v3}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 242
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    if-nez v3, :cond_5

    const-string v3, "\u0417\u0410\u0412\u0415\u0414\u0418\u0422\u0415 \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    goto :goto_6

    :cond_5
    if-eqz v22, :cond_7

    .line 243
    const-string v3, "matches"

    move-object/from16 v4, v22

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_6

    goto :goto_5

    .line 244
    :cond_6
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string v5, "wins"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "kills"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v11

    const-string v6, "deaths"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    invoke-static {v11, v12, v13, v14}, Lru/stalker/anomaly/MpHq;->kd(JJ)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u0411\u041e\u0401\u0412 "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  \u041f\u041e\u0411\u0415\u0414 "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  \u0423/\u0421 "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    .line 243
    :cond_7
    :goto_5
    const-string v3, "\u0421\u042b\u0413\u0420\u0410\u0419 \u0411\u041e\u0419 \u2014 \u041f\u041e\u041b\u0423\u0427\u0418 \u0417\u0412\u0410\u041d\u0418\u0415"

    :goto_6
    const/high16 v4, 0x41a00000    # 20.0f

    .line 245
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v28, v5

    invoke-static {v2, v3, v5}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 246
    invoke-static {v7, v5}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-static {v7, v9}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v9

    sub-float v9, v16, v9

    invoke-virtual {v1, v3, v6, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 247
    iget-object v2, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->week:Lorg/json/JSONObject;

    const/high16 v3, 0x41100000    # 9.0f

    if-eqz v2, :cond_8

    .line 248
    sget-object v2, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    const/16 v23, 0x0

    aget v2, v2, v23

    const/4 v6, 0x1

    invoke-static {v7, v3, v2, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 249
    iget-object v6, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->week:Lorg/json/JSONObject;

    const-string v8, "place"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/MpHq$FighterPlate;->week:Lorg/json/JSONObject;

    const-string v9, "v"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "\u041d\u0415\u0414\u0415\u041b\u042f: #"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 250
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    sub-float v8, v28, v4

    invoke-static {v2, v6, v8}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 251
    invoke-static {v7, v5}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float v9, v16, v3

    invoke-virtual {v1, v6, v4, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_8
    const/4 v2, 0x0

    .line 253
    invoke-static {v7, v3, v8, v2}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 254
    invoke-static {v7, v5}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float v9, v16, v3

    const-string v3, "\u041d\u0415\u0414\u0415\u041b\u042f: \u0415\u0429\u0401 \u041d\u0415 \u0412 \u0422\u0410\u0411\u041b\u0418\u0426\u0415"

    invoke-virtual {v1, v3, v4, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_7
    const/4 v1, 0x4

    if-lt v10, v1, :cond_9

    const-wide/16 v1, 0x32

    .line 256
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/MpHq$FighterPlate;->postInvalidateDelayed(J)V

    :cond_9
    return-void
.end method
