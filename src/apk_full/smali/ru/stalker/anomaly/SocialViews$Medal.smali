.class final Lru/stalker/anomaly/SocialViews$Medal;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Medal"
.end annotation


# instance fields
.field final done:Z

.field final goal:J

.field final id:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final title:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;

.field final value:J


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 2

    .line 2226
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2221
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    .line 2222
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    .line 2223
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    .line 2227
    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->id:Ljava/lang/String;

    .line 2228
    const-string p1, "title"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->title:Ljava/lang/String;

    .line 2229
    const-string p1, "done"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->done:Z

    .line 2230
    const-string p1, "value"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SocialViews$Medal;->value:J

    .line 2231
    const-string p1, "goal"

    const-wide/16 v0, 0x1

    invoke-virtual {p2, p1, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/SocialViews$Medal;->goal:J

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2235
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2236
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2237
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2238
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2239
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Medal;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2240
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Medal;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Medal;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v6, v7

    .line 2241
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 2242
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v5, v9

    div-float v11, v6, v9

    sub-float v12, v10, v11

    add-float/2addr v11, v10

    const/4 v13, 0x0

    invoke-virtual {v8, v12, v13, v11, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2243
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Medal;->id:Ljava/lang/String;

    invoke-static {v2, v8}, Lru/stalker/anomaly/SocialArt;->medal(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 2245
    iget-boolean v11, v0, Lru/stalker/anomaly/SocialViews$Medal;->done:Z

    if-nez v11, :cond_0

    .line 2246
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 2247
    invoke-virtual {v3, v13}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 2248
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v12, v3}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2249
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    const/16 v11, 0x5a

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_0

    .line 2251
    :cond_0
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2252
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/RadialGradient;

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    const v14, 0x3f19999a    # 0.6f

    mul-float/2addr v14, v6

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v15, 0x44f0a934

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2253
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v11, v14, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2254
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2256
    :goto_0
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->r:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-static {v1, v8, v3, v11}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2257
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2258
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2260
    :cond_1
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2261
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2262
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41280000    # 10.5f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2263
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    iget-boolean v4, v0, Lru/stalker/anomaly/SocialViews$Medal;->done:Z

    if-eqz v4, :cond_2

    const v4, -0x1c2c14

    goto :goto_1

    :cond_2
    const v4, -0x73798c

    :goto_1
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2264
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->title:Ljava/lang/String;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    invoke-static {v2, v9}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    sub-float v8, v5, v8

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v8, v11}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v4, v6

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v10, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2265
    iget-boolean v3, v0, Lru/stalker/anomaly/SocialViews$Medal;->done:Z

    if-nez v3, :cond_3

    mul-float/2addr v7, v5

    sub-float/2addr v5, v7

    div-float/2addr v5, v9

    const/high16 v3, 0x41880000    # 17.0f

    .line 2266
    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v3, v6

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    .line 2267
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    const v6, -0xe5e7ed

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    add-float v4, v5, v7

    add-float/2addr v2, v3

    .line 2268
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    move/from16 v18, v5

    move v5, v2

    move/from16 v2, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2269
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    const v4, -0x1776c4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2270
    iget-wide v8, v0, Lru/stalker/anomaly/SocialViews$Medal;->value:J

    long-to-float v1, v8

    iget-wide v8, v0, Lru/stalker/anomaly/SocialViews$Medal;->goal:J

    long-to-float v4, v8

    div-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v7, v1

    add-float v4, v2, v7

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Medal;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2272
    :cond_3
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Medal;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method
