.class final Lru/stalker/anomaly/LiveArt$Poster;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Poster"
.end annotation


# instance fields
.field legend:Z

.field private final p:Landroid/graphics/Paint;

.field sum:I

.field private final tp:Landroid/text/TextPaint;

.field who:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 275
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 271
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Poster;->p:Landroid/graphics/Paint;

    .line 272
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    .line 276
    sget-object v1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 277
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LiveArt$Poster;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 281
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getWidth()I

    move-result v1

    int-to-float v7, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getHeight()I

    move-result v1

    int-to-float v8, v1

    .line 282
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "poster"

    invoke-static {v1, v2}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 283
    new-instance v10, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v10, v1, v1, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 284
    iget-boolean v1, v0, Lru/stalker/anomaly/LiveArt$Poster;->legend:Z

    const/4 v11, 0x1

    if-eqz v1, :cond_0

    .line 285
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v11}, Landroid/graphics/Paint;-><init>(I)V

    const v1, -0xd3eb2

    .line 286
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v1, 0x6e

    .line 287
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 288
    new-instance v1, Landroid/graphics/BlurMaskFilter;

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v2

    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v1, v2, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 289
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v4

    sub-float v4, v7, v4

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v2

    sub-float v5, v8, v2

    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :goto_0
    const/4 v2, 0x0

    if-eqz v9, :cond_1

    .line 291
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$Poster;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v2, v10, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 293
    :cond_1
    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x3de147ae    # 0.11f

    mul-float/2addr v4, v7

    const v5, 0x3d99999a    # 0.075f

    mul-float/2addr v5, v8

    const v6, 0x3f63d70a    # 0.89f

    mul-float/2addr v6, v7

    const v9, 0x3f133333    # 0.575f

    mul-float/2addr v9, v8

    invoke-direct {v3, v4, v5, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 294
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Poster;->who:Lorg/json/JSONObject;

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    const-string v9, "portrait"

    invoke-virtual {v6, v9, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    :goto_1
    invoke-static {v4, v11}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 295
    new-instance v6, Landroid/graphics/Paint;

    const/4 v9, 0x2

    invoke-direct {v6, v9}, Landroid/graphics/Paint;-><init>(I)V

    .line 296
    new-instance v9, Landroid/graphics/ColorMatrix;

    invoke-direct {v9}, Landroid/graphics/ColorMatrix;-><init>()V

    const v10, 0x3eb33333    # 0.35f

    .line 297
    invoke-virtual {v9, v10}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 298
    new-instance v10, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v10, v9}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    if-eqz v4, :cond_3

    const v9, 0x3e19999a    # 0.15f

    .line 299
    invoke-static {v1, v4, v3, v9, v6}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 300
    :cond_3
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 301
    new-instance v9, Landroid/graphics/LinearGradient;

    iget v11, v3, Landroid/graphics/RectF;->top:F

    iget v13, v3, Landroid/graphics/RectF;->bottom:F

    const v15, 0x77301a08

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/high16 v14, 0x22000000

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 302
    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 303
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    const v4, -0xd5e4f2

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 304
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 305
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 306
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$Poster;->who:Lorg/json/JSONObject;

    const-string v4, ""

    if-nez v3, :cond_4

    move-object v3, v4

    goto :goto_2

    :cond_4
    const-string v6, "nick"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 307
    :goto_2
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    const v9, 0x3f570a3d    # 0.84f

    mul-float/2addr v9, v7

    cmpl-float v6, v6, v9

    if-lez v6, :cond_5

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    const v9, 0x3d23d70a    # 0.04f

    mul-float/2addr v9, v8

    cmpl-float v6, v6, v9

    if-lez v6, :cond_5

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v9

    const v10, 0x3f6b851f    # 0.92f

    mul-float/2addr v9, v10

    invoke-virtual {v6, v9}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_2

    :cond_5
    const/high16 v6, 0x40000000    # 2.0f

    div-float v9, v7, v6

    const v10, 0x3f251eb8    # 0.645f

    mul-float/2addr v10, v8

    .line 308
    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v9, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 309
    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$Poster;->who:Lorg/json/JSONObject;

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    const-string v10, "tag"

    invoke-virtual {v3, v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 310
    :goto_3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "null"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 311
    new-instance v3, Landroid/text/TextPaint;

    iget-object v10, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-direct {v3, v10}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v10, 0x3d3851ec    # 0.045f

    mul-float/2addr v10, v8

    .line 312
    invoke-virtual {v3, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    const v10, -0x95b8d6

    .line 313
    invoke-virtual {v3, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 314
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "["

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v10, 0x3f30a3d7    # 0.69f

    mul-float/2addr v10, v8

    invoke-virtual {v1, v4, v9, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 316
    :cond_7
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "coin"

    invoke-static {v3, v4}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 317
    new-instance v4, Landroid/text/TextPaint;

    iget-object v10, v0, Lru/stalker/anomaly/LiveArt$Poster;->tp:Landroid/text/TextPaint;

    invoke-direct {v4, v10}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v10, 0x3dae147b    # 0.085f

    mul-float/2addr v10, v8

    .line 318
    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    const v10, -0x85ebf0

    .line 319
    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 320
    iget v10, v0, Lru/stalker/anomaly/LiveArt$Poster;->sum:I

    int-to-long v10, v10

    invoke-static {v10, v11}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v10

    .line 321
    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v11

    const v12, 0x3f933333    # 1.15f

    mul-float/2addr v12, v5

    add-float/2addr v11, v12

    div-float/2addr v11, v6

    sub-float/2addr v9, v11

    if-eqz v3, :cond_8

    .line 323
    new-instance v11, Landroid/graphics/RectF;

    const v13, 0x3f333333    # 0.7f

    mul-float/2addr v13, v8

    add-float v14, v9, v5

    add-float/2addr v5, v13

    invoke-direct {v11, v9, v13, v14, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$Poster;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 324
    :cond_8
    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    add-float/2addr v9, v12

    const v3, 0x3f451eb8    # 0.77f

    mul-float/2addr v3, v8

    .line 325
    invoke-virtual {v1, v10, v9, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 326
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$Poster;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "stamp_wanted"

    invoke-static {v3, v4}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_9

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v7

    .line 328
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v5, v9

    sub-float v9, v8, v5

    const v10, 0x3cf5c28f    # 0.03f

    mul-float/2addr v8, v10

    sub-float/2addr v9, v8

    .line 330
    new-instance v8, Landroid/graphics/RectF;

    sub-float v10, v7, v4

    div-float/2addr v10, v6

    add-float/2addr v7, v4

    div-float/2addr v7, v6

    add-float/2addr v5, v9

    invoke-direct {v8, v10, v9, v7, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lru/stalker/anomaly/LiveArt$Poster;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v8, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_9
    return-void
.end method
