.class final Lru/stalker/anomaly/SocialViews$LevelChip;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LevelChip"
.end annotation


# instance fields
.field final level:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 2139
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2134
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->p:Landroid/graphics/Paint;

    .line 2135
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    .line 2136
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->r:Landroid/graphics/RectF;

    .line 2140
    iput p2, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->level:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 2150
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2151
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2152
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2153
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2154
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 2155
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->r:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2156
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->level:I

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialArt;->rank(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v2, v3}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2157
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2158
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2159
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    const v2, -0x54981

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 2160
    iget v1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->level:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v2, v0

    div-float/2addr v0, v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v3

    sub-float/2addr v0, v4

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 2144
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    sget-object p2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2145
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x41280000    # 10.5f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2146
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p1

    iget-object p2, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->tp:Landroid/text/TextPaint;

    iget v0, p0, Lru/stalker/anomaly/SocialViews$LevelChip;->level:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p2

    add-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$LevelChip;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SocialViews$LevelChip;->setMeasuredDimension(II)V

    return-void
.end method
