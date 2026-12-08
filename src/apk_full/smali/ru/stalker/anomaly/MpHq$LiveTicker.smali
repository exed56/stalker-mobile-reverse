.class final Lru/stalker/anomaly/MpHq$LiveTicker;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LiveTicker"
.end annotation


# instance fields
.field fighting:I

.field live:Lorg/json/JSONArray;

.field private final p:Landroid/graphics/Paint;

.field private final t0:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 318
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 315
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$LiveTicker;->p:Landroid/graphics/Paint;

    .line 316
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/anomaly/MpHq$LiveTicker;->t0:J

    .line 318
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MpHq$LiveTicker;->setClickable(Z)V

    return-void
.end method

.method static leaderName(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 1

    .line 357
    const-string v0, "profile"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 358
    const-string p0, "nick"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string v0, "n"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    sget-object v0, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 321
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$LiveTicker;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 322
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$LiveTicker;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$LiveTicker;->getHeight()I

    move-result v4

    int-to-float v4, v4

    .line 323
    iget-object v5, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->live:Lorg/json/JSONArray;

    const/4 v6, 0x0

    if-nez v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    :goto_0
    const v7, -0x1168b1

    .line 324
    iget-object v8, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v4, v7, v8}, Lru/stalker/anomaly/MpHq;->plate(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;)V

    .line 325
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    iget-wide v9, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->t0:J

    sub-long/2addr v7, v9

    long-to-double v9, v7

    const-wide v11, 0x4070400000000000L    # 260.0

    div-double/2addr v9, v11

    .line 326
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v9, v11

    add-double/2addr v9, v11

    double-to-float v9, v9

    .line 327
    iget-object v10, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->p:Landroid/graphics/Paint;

    if-lez v5, :cond_1

    const/high16 v11, 0x42fe0000    # 127.0f

    mul-float/2addr v9, v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/lit16 v9, v9, 0x80

    goto :goto_1

    :cond_1
    const/16 v9, 0x60

    :goto_1
    const/16 v11, -0x4076

    invoke-static {v11, v9}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v9

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v9, 0x41600000    # 14.0f

    .line 328
    invoke-static {v2, v9}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v9

    const v10, 0x3eb851ec    # 0.36f

    mul-float/2addr v10, v4

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v2, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v9, 0x41280000    # 10.5f

    const v12, -0x17110e

    const/4 v13, 0x1

    .line 329
    invoke-static {v2, v9, v12, v13}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v9

    const v12, 0x3dcccccd    # 0.1f

    .line 330
    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const v14, -0x655852

    const/high16 v15, 0x41100000    # 9.0f

    const v16, 0x3f428f5c    # 0.76f

    const/high16 v12, 0x41c00000    # 24.0f

    if-nez v5, :cond_2

    .line 332
    invoke-static {v2, v12}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v2, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v10, v5

    const-string v5, "\u0421\u0415\u0419\u0427\u0410\u0421 \u0411\u041e\u0401\u0412 \u041d\u0415\u0422"

    invoke-virtual {v1, v5, v3, v10, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 333
    invoke-static {v2, v15, v14, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 334
    invoke-static {v2, v12}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    mul-float v4, v4, v16

    const-string v5, "\u041d\u0410\u0416\u041c\u0418 \u00ab\u0412 \u0411\u041e\u0419\u00bb \u2014 \u0421\u041e\u041f\u0415\u0420\u041d\u0418\u041a\u0418 \u041f\u041e\u0414\u0422\u042f\u041d\u0423\u0422\u0421\u042f"

    invoke-virtual {v1, v5, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    .line 337
    :cond_2
    iget-object v14, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->live:Lorg/json/JSONArray;

    const-wide/16 v17, 0xfa0

    div-long v7, v7, v17

    move-wide/from16 v18, v7

    int-to-long v6, v5

    rem-long v7, v18, v6

    long-to-int v5, v7

    invoke-virtual {v14, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_3

    return-void

    .line 339
    :cond_3
    const-string v6, "mapName"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0418\u0414\u0401\u0422 \u0411\u041e\u0419 \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, 0x3f28f5c3    # 0.66f

    mul-float/2addr v7, v3

    .line 340
    invoke-static {v9, v6, v7}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 341
    invoke-static {v2, v12}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v2, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v8

    add-float/2addr v8, v10

    invoke-virtual {v1, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v6, -0x1d3b0b

    .line 342
    invoke-static {v2, v15, v6, v13}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v6

    .line 343
    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 344
    iget v7, v0, Lru/stalker/anomaly/MpHq$LiveTicker;->fighting:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0412 \u0411\u041e\u042f\u0425"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v2, v8}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v8

    sub-float v8, v3, v8

    invoke-static {v2, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v9

    add-float/2addr v10, v9

    invoke-virtual {v1, v7, v8, v10, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 345
    const-string v6, "board"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 346
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-nez v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 347
    :goto_3
    const-string v9, ""

    if-nez v8, :cond_6

    move-object v8, v9

    goto :goto_4

    :cond_6
    invoke-static {v8}, Lru/stalker/anomaly/MpHq$LiveTicker;->leaderName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "k"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v14, "\u041b\u0418\u0414\u0415\u0420: "

    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " \u2014 "

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " \u0423\u0411."

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 348
    :goto_4
    const-string v10, "modeName"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v10, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    if-nez v6, :cond_7

    move v10, v7

    goto :goto_5

    :cond_7
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v10

    :goto_5
    if-nez v6, :cond_8

    move v6, v7

    goto :goto_6

    :cond_8
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    :goto_6
    invoke-static {v6}, Lru/stalker/anomaly/MpLobby;->players(I)Ljava/lang/String;

    move-result-object v6

    .line 349
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const-string v11, " \u00b7 "

    if-eqz v7, :cond_9

    goto :goto_7

    :cond_9
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v6, -0x655852

    .line 350
    invoke-static {v2, v15, v6, v13}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v6

    const/high16 v7, 0x42080000    # 34.0f

    .line 351
    invoke-static {v2, v7}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v7

    sub-float/2addr v3, v7

    invoke-static {v6, v5, v3}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 352
    invoke-static {v2, v12}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    mul-float v4, v4, v16

    invoke-virtual {v1, v5, v2, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-wide/16 v1, 0x3c

    .line 353
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/MpHq$LiveTicker;->postInvalidateDelayed(J)V

    return-void
.end method
