.class final Lru/stalker/anomaly/SocialViews$StatTile;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StatTile"
.end annotation


# instance fields
.field final color:I

.field final icon:Landroid/graphics/Bitmap;

.field final label:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;

.field final value:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 2176
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2171
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    .line 2172
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    .line 2173
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    .line 2177
    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialArt;->stat(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$StatTile;->icon:Landroid/graphics/Bitmap;

    .line 2178
    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$StatTile;->value:Ljava/lang/String;

    .line 2179
    iput-object p4, p0, Lru/stalker/anomaly/SocialViews$StatTile;->label:Ljava/lang/String;

    .line 2180
    iput p5, p0, Lru/stalker/anomaly/SocialViews$StatTile;->color:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 2184
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2185
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2186
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2187
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2188
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$StatTile;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 2189
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$StatTile;->getWidth()I

    move-result v1

    int-to-float v9, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$StatTile;->getHeight()I

    move-result v1

    int-to-float v10, v1

    .line 2190
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2191
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2192
    sget-object v1, Lru/stalker/anomaly/SocialArt;->CARD:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {v8, v1}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Lru/stalker/anomaly/SocialArt;->CARD:[I

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    const v1, 0x3e0f5c29    # 0.14f

    invoke-static {v8, v1}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 2193
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/RadialGradient;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v12, v10, v2

    const/high16 v18, 0x40000000    # 2.0f

    div-float v13, v10, v18

    const v2, 0x3f666666    # 0.9f

    mul-float v14, v10, v2

    iget v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->color:I

    const v19, 0xffffff

    and-int v2, v2, v19

    const/high16 v3, 0x26000000

    or-int v15, v2, v3

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v11, 0x40800000    # 4.0f

    .line 2194
    invoke-static {v8, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v8, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v8, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v1

    sub-float v4, v9, v1

    invoke-static {v8, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v1

    sub-float v5, v10, v1

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2195
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v10

    .line 2197
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v8, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    div-float v6, v2, v18

    sub-float v12, v13, v6

    invoke-static {v8, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v4, v2

    add-float/2addr v13, v6

    invoke-virtual {v3, v5, v12, v4, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2198
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->icon:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 2199
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    invoke-static {v8, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2200
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->icon:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/SocialViews$StatTile;->color:I

    and-int v4, v4, v19

    const/high16 v5, -0x67000000

    or-int/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4, v5}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 2201
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2202
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->icon:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/SocialViews$StatTile;->color:I

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$StatTile;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v4, v5}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 2204
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$StatTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v8, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v2, v3

    .line 2205
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2206
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41980000    # 19.0f

    invoke-static {v8, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2207
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    const v4, -0x1c2c14

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2208
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->value:Ljava/lang/String;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    sub-float/2addr v9, v2

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v8, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    sub-float v6, v9, v6

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v6, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v10

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2209
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2210
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41280000    # 10.5f

    invoke-static {v8, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2211
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    const v4, -0x73798c

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2212
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$StatTile;->label:Ljava/lang/String;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    invoke-static {v8, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sub-float/2addr v9, v5

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v9, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v10, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$StatTile;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v10, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
