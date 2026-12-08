.class final Lru/stalker/anomaly/SocialViews$InfluenceBar;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "InfluenceBar"
.end annotation


# instance fields
.field final color:I

.field final label:Ljava/lang/String;

.field final max:J

.field final mine:Z

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;

.field final value:J


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;JJIZ)V
    .locals 1

    .line 2010
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2005
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    .line 2006
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    .line 2007
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    .line 2011
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->label:Ljava/lang/String;

    .line 2012
    iput-wide p3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->value:J

    const-wide/16 p1, 0x1

    .line 2013
    invoke-static {p1, p2, p5, p6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->max:J

    .line 2014
    iput p7, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->color:I

    .line 2015
    iput-boolean p8, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->mine:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 2019
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$InfluenceBar;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2020
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$InfluenceBar;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$InfluenceBar;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 2021
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2022
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    const v5, -0xf4f5f8

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2023
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2024
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    iget-wide v7, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->value:J

    long-to-float v7, v7

    mul-float/2addr v7, v1

    iget-wide v8, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->max:J

    long-to-float v8, v8

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v3, v4, v4, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2025
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    iget v9, v7, Landroid/graphics/RectF;->right:F

    iget v12, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->color:I

    const v7, 0xffffff

    and-int/2addr v7, v12

    const/high16 v8, 0x66000000

    or-int v11, v7, v8

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2026
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2027
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2028
    iget-boolean v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->mine:Z

    if-eqz v3, :cond_0

    .line 2029
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v4, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2030
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2031
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    const v6, 0x3fb33333    # 1.4f

    invoke-static {v0, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2032
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    const v6, -0x1c2c14

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2033
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->r:Landroid/graphics/RectF;

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2034
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2036
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2037
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v0, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2038
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    invoke-static {v0, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    const/high16 v6, -0x1000000

    invoke-virtual {v3, v5, v4, v4, v6}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 2039
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 2040
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v3

    sub-float/2addr v2, v4

    .line 2041
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->label:Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v5, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2042
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2043
    iget-wide v5, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->value:J

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v0

    sub-float/2addr v1, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2044
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2045
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$InfluenceBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    return-void
.end method
