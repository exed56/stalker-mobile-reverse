.class final Lru/stalker/anomaly/SocialViews$MutantCard;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MutantCard"
.end annotation


# instance fields
.field private final clip:Landroid/graphics/Path;

.field final n:J

.field final name:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final species:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    .line 2286
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2280
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    .line 2281
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    .line 2282
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    .line 2283
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->clip:Landroid/graphics/Path;

    .line 2287
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->species:Ljava/lang/String;

    .line 2288
    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->name:Ljava/lang/String;

    .line 2289
    iput-wide p4, p0, Lru/stalker/anomaly/SocialViews$MutantCard;->n:J

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2293
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2294
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2295
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2296
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2297
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$MutantCard;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 2298
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$MutantCard;->getWidth()I

    move-result v2

    int-to-float v9, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$MutantCard;->getHeight()I

    move-result v2

    int-to-float v10, v2

    const/high16 v2, 0x41800000    # 16.0f

    .line 2299
    invoke-static {v8, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    sub-float v2, v10, v2

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 2300
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    sub-float v4, v9, v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v4, v12

    add-float v5, v9, v11

    div-float/2addr v5, v12

    const/4 v13, 0x0

    invoke-virtual {v2, v4, v13, v5, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2301
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2302
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->clip:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v8, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v8, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    sget-object v15, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v4, v5, v6, v15}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2303
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2304
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2305
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2306
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->species:Ljava/lang/String;

    invoke-static {v8, v2}, Lru/stalker/anomaly/SocialArt;->mutant(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    const v5, 0x3ecccccd    # 0.4f

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2307
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v4

    add-float v17, v3, v11

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v21, -0x23000000

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    move/from16 v19, v3

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2308
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2309
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2310
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2311
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2312
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v8, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2313
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    const v3, 0x55e8893c

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2314
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    invoke-static {v8, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v8, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2315
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2316
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2317
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2318
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v8, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2319
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    const v3, -0x54981

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2320
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v8, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    const/high16 v4, -0x1000000

    invoke-virtual {v2, v3, v13, v13, v4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 2321
    iget-wide v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->n:J

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u00d7"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v8, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2322
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 2323
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v8, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2324
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2325
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->name:Ljava/lang/String;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v9, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    div-float/2addr v9, v12

    invoke-static {v8, v12}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    sub-float/2addr v10, v3

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v9, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2326
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$MutantCard;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method
