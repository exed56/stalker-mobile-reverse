.class final Lru/stalker/anomaly/MpHq$TopStrip;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TopStrip"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field top:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 265
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 263
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$TopStrip;->p:Landroid/graphics/Paint;

    const/4 p1, 0x1

    .line 265
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpHq$TopStrip;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 268
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$TopStrip;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 269
    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$TopStrip;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/MpHq$TopStrip;->getHeight()I

    move-result v4

    int-to-float v9, v4

    .line 270
    sget-object v4, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$TopStrip;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v9, v4, v6}, Lru/stalker/anomaly/MpHq;->plate(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;)V

    .line 271
    sget-object v4, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    aget v4, v4, v5

    const/high16 v6, 0x41080000    # 8.5f

    const/4 v10, 0x1

    invoke-static {v2, v6, v4, v10}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    const v7, 0x3e23d70a    # 0.16f

    .line 272
    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 273
    invoke-static {v2, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v7

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v2, v8}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v12

    const-string v13, "\u041b\u0423\u0427\u0428\u0418\u0415 \u041d\u0415\u0414\u0415\u041b\u0418"

    invoke-virtual {v1, v13, v7, v12, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v4, -0x655852

    .line 274
    invoke-static {v2, v6, v4, v10}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 275
    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 276
    invoke-static {v2, v11}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    sub-float v6, v3, v6

    invoke-static {v2, v8}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v7

    const-string v8, "\u0412\u0415\u0421\u042c \u0420\u0415\u0419\u0422\u0418\u041d\u0413  \u203a"

    invoke-virtual {v1, v8, v6, v7, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 277
    iget-object v4, v0, Lru/stalker/anomaly/MpHq$TopStrip;->top:Lorg/json/JSONArray;

    if-nez v4, :cond_0

    move v12, v5

    goto :goto_0

    :cond_0
    const/4 v6, 0x3

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v12, v4

    :goto_0
    const v13, -0x17110e

    if-nez v12, :cond_1

    const/high16 v4, 0x41280000    # 10.5f

    .line 279
    invoke-static {v2, v4, v13, v10}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v2

    .line 280
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v9, v4

    .line 281
    const-string v4, "\u041d\u0410 \u042d\u0422\u041e\u0419 \u041d\u0415\u0414\u0415\u041b\u0415 \u0415\u0429\u0401 \u041d\u0418\u041a\u0422\u041e \u2014 \u0421\u0422\u0410\u041d\u042c \u041f\u0415\u0420\u0412\u042b\u041c"

    invoke-virtual {v1, v4, v3, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    const/high16 v4, 0x40400000    # 3.0f

    div-float v14, v3, v4

    move v15, v5

    :goto_1
    if-ge v15, v12, :cond_5

    .line 286
    iget-object v3, v0, Lru/stalker/anomaly/MpHq$TopStrip;->top:Lorg/json/JSONArray;

    invoke-virtual {v3, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    const-string v4, "profile"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    :goto_2
    if-nez v4, :cond_3

    move-object v7, v2

    move v6, v10

    goto/16 :goto_4

    :cond_3
    int-to-float v5, v15

    mul-float/2addr v5, v14

    const/high16 v6, 0x41d00000    # 26.0f

    .line 288
    invoke-static {v2, v6}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v5, v6

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v9

    const/high16 v7, 0x41700000    # 15.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v7

    .line 289
    sget-object v8, Lru/stalker/anomaly/MpHq;->MEDALS:[I

    add-int/lit8 v11, v15, 0x1

    const-string v13, "place"

    invoke-virtual {v3, v13, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    move/from16 v17, v10

    add-int/lit8 v10, v16, -0x1

    const/4 v1, 0x2

    invoke-static {v1, v10}, Ljava/lang/Math;->min(II)I

    move-result v1

    aget v1, v8, v1

    .line 290
    iget-object v8, v0, Lru/stalker/anomaly/MpHq$TopStrip;->p:Landroid/graphics/Paint;

    move-object v10, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v8}, Lru/stalker/anomaly/MpHq;->drawAvatar(Landroid/graphics/Canvas;Landroid/content/Context;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    move v8, v7

    move-object v7, v2

    move v2, v8

    move-object v8, v3

    move/from16 v16, v4

    move/from16 v18, v5

    move/from16 v19, v6

    const v3, -0xe5edf8

    const/high16 v4, 0x41100000    # 9.0f

    move/from16 v5, v17

    .line 291
    invoke-static {v7, v4, v3, v5}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 292
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 293
    iget-object v5, v0, Lru/stalker/anomaly/MpHq$TopStrip;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x3f51eb85    # 0.82f

    mul-float v5, v5, v19

    sub-float v6, v16, v5

    sub-float v5, v18, v5

    const/high16 v4, 0x40d00000    # 6.5f

    move/from16 v20, v2

    .line 294
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/MpHq$TopStrip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v5, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 295
    invoke-virtual {v10, v13, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const v4, 0x404ccccd    # 3.2f

    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v5, v4

    invoke-virtual {v1, v2, v6, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 296
    invoke-static {v8}, Lru/stalker/anomaly/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v5

    if-ltz v5, :cond_4

    const v2, 0x3f59999a    # 0.85f

    mul-float v2, v2, v19

    add-float v2, v16, v2

    const v3, 0x3f333333    # 0.7f

    mul-float v3, v3, v19

    add-float v3, v18, v3

    const/high16 v4, 0x40d00000    # 6.5f

    .line 297
    invoke-static {v7, v4}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/MpHq$TopStrip;->p:Landroid/graphics/Paint;

    move/from16 v13, v20

    const/high16 v0, 0x41100000    # 9.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    goto :goto_3

    :cond_4
    move/from16 v13, v20

    const/high16 v0, 0x41100000    # 9.0f

    :goto_3
    add-float v5, v16, v19

    const/high16 v2, 0x40e00000    # 7.0f

    .line 298
    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v5, v2

    int-to-float v2, v11

    mul-float/2addr v2, v14

    sub-float/2addr v2, v5

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float/2addr v2, v3

    const v3, -0x17110e

    .line 299
    invoke-static {v8, v3}, Lru/stalker/anomaly/HubViews;->nickColor(Lorg/json/JSONObject;I)I

    move-result v4

    const/4 v6, 0x1

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v7, v11, v4, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v4

    .line 300
    const-string v3, "nick"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 301
    invoke-static {v4, v3, v2}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v8, 0x3f800000    # 1.0f

    .line 302
    invoke-static {v7, v8}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v8

    sub-float v8, v18, v8

    invoke-virtual {v1, v3, v5, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 303
    invoke-static {v7, v0, v13, v6}, Lru/stalker/anomaly/MpHq;->text(Landroid/content/Context;FIZ)Landroid/graphics/Paint;

    move-result-object v0

    .line 304
    const-string v3, "v"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lru/stalker/anomaly/MpHq;->num(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u041e\u0427\u041a."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 305
    invoke-static {v0, v3, v2}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    const/high16 v2, 0x41300000    # 11.0f

    .line 306
    invoke-static {v7, v2}, Lru/stalker/anomaly/MpHq;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float v2, v18, v2

    invoke-virtual {v1, v3, v5, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move v10, v6

    move-object v2, v7

    const v13, -0x17110e

    goto/16 :goto_1

    :cond_5
    return-void
.end method
