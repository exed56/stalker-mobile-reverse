.class final Lru/stalker/anomaly/SocialViews$XpBar;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "XpBar"
.end annotation


# instance fields
.field from:J

.field level:I

.field private final p:Landroid/graphics/Paint;

.field place:Ljava/lang/String;

.field private final r:Landroid/graphics/RectF;

.field title:Ljava/lang/String;

.field to:J

.field private final tp:Landroid/text/TextPaint;

.field xp:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 2060
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 2053
    iput p1, p0, Lru/stalker/anomaly/SocialViews$XpBar;->level:I

    .line 2056
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    .line 2057
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, p1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    .line 2058
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2073
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2074
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2075
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2076
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2077
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$XpBar;->getContext()Landroid/content/Context;

    move-result-object v10

    .line 2078
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$XpBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$XpBar;->getHeight()I

    move-result v4

    int-to-float v11, v4

    .line 2079
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    const/4 v12, 0x0

    invoke-virtual {v4, v12, v12, v11, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2080
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2081
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/BlurMaskFilter;

    const v5, 0x3df5c28f    # 0.12f

    mul-float/2addr v5, v11

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v4, v5, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2082
    iget v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->level:I

    invoke-static {v10, v3}, Lru/stalker/anomaly/SocialArt;->rank(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    const v6, -0x771776c4

    invoke-static {v1, v3, v4, v6, v5}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 2083
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2084
    iget v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->level:I

    invoke-static {v10, v3}, Lru/stalker/anomaly/SocialArt;->rank(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v4, v5}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 2085
    invoke-static {v10, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    add-float v13, v11, v3

    .line 2086
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2087
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41980000    # 19.0f

    invoke-static {v10, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2088
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const v4, 0x3d23d70a    # 0.04f

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2089
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const v4, -0x54981

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2090
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v10, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4, v12, v12, v6}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 2091
    iget v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->level:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0423\u0420. "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2092
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v11

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v13, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2093
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 2094
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 2095
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41380000    # 11.5f

    invoke-static {v10, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2096
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const v6, 0x3e3851ec    # 0.18f

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2097
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const v6, -0x1c2c14

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2098
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->title:Ljava/lang/String;

    if-nez v4, :cond_0

    const-string v4, ""

    goto :goto_0

    :cond_0
    sget-object v6, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    add-float/2addr v3, v13

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v10, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    add-float/2addr v3, v7

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v3, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2099
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->place:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 2100
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2101
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const v4, -0xad2738

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2102
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->place:Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2103
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_1
    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v11

    .line 2105
    invoke-static {v10, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    .line 2106
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    add-float v6, v3, v4

    invoke-virtual {v5, v13, v3, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2107
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    const v3, -0xf4f5f8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2108
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    div-float v6, v4, v3

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v6, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2109
    iget-wide v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->to:J

    iget-wide v7, v0, Lru/stalker/anomaly/SocialViews$XpBar;->from:J

    cmp-long v5, v2, v7

    const/high16 v14, 0x3f800000    # 1.0f

    move-object/from16 v16, v10

    if-lez v5, :cond_2

    iget-wide v9, v0, Lru/stalker/anomaly/SocialViews$XpBar;->xp:J

    sub-long/2addr v9, v7

    long-to-float v5, v9

    sub-long/2addr v2, v7

    long-to-float v2, v2

    div-float/2addr v5, v2

    invoke-static {v14, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v12, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v14

    :goto_1
    cmpl-float v3, v2, v12

    if-lez v3, :cond_3

    .line 2111
    new-instance v3, Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v9

    mul-float/2addr v9, v2

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float/2addr v8, v2

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v3, v5, v7, v8, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2112
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    iget v5, v3, Landroid/graphics/RectF;->right:F

    const v23, -0x54981

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v21, 0x0

    const v22, -0x4ea2e7

    move/from16 v18, v4

    move/from16 v20, v5

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v17

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2113
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2114
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    iget v4, v3, Landroid/graphics/RectF;->top:F

    iget v5, v3, Landroid/graphics/RectF;->bottom:F

    const v23, 0xffffff

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const v22, 0x55ffffff    # 3.518437E13f

    move/from16 v19, v4

    move/from16 v21, v5

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v17

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2115
    iget v2, v3, Landroid/graphics/RectF;->left:F

    iget v4, v3, Landroid/graphics/RectF;->top:F

    move v5, v4

    iget v4, v3, Landroid/graphics/RectF;->right:F

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    move v7, v6

    move/from16 v25, v5

    move v5, v3

    move/from16 v3, v25

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 2116
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2118
    :cond_3
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2119
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    move-object/from16 v3, v16

    invoke-static {v3, v14}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2120
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    const v4, 0x66e8893c

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2121
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2122
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2123
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2124
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v12}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2125
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41280000    # 10.5f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2126
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    const v3, -0x73798c

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2127
    iget-wide v2, v0, Lru/stalker/anomaly/SocialViews$XpBar;->xp:J

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->to:J

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043e\u043f\u044b\u0442\u0430"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x3f7ae148    # 0.98f

    mul-float/2addr v11, v3

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$XpBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v11, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method set(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 4

    .line 2063
    const-string v0, "level"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/SocialViews$XpBar;->level:I

    .line 2064
    const-string v0, "xp"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SocialViews$XpBar;->xp:J

    .line 2065
    const-string v0, "from"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SocialViews$XpBar;->from:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    .line 2066
    const-string v2, "to"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SocialViews$XpBar;->to:J

    .line 2067
    sget-object v0, Lru/stalker/anomaly/SocialArt;->RANK_NAMES:[Ljava/lang/String;

    iget v1, p0, Lru/stalker/anomaly/SocialViews$XpBar;->level:I

    invoke-static {v1}, Lru/stalker/anomaly/SocialArt;->rankIdx(I)I

    move-result v1

    aget-object v0, v0, v1

    const-string v1, "title"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$XpBar;->title:Ljava/lang/String;

    .line 2068
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$XpBar;->place:Ljava/lang/String;

    .line 2069
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$XpBar;->invalidate()V

    return-void
.end method
