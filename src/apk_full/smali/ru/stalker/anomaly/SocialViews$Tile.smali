.class final Lru/stalker/anomaly/SocialViews$Tile;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tile"
.end annotation


# instance fields
.field count:I

.field icon:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 617
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 612
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    .line 613
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    .line 614
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Tile;->r:Landroid/graphics/RectF;

    .line 618
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$Tile;->icon:Landroid/graphics/Bitmap;

    .line 619
    iput p3, p0, Lru/stalker/anomaly/SocialViews$Tile;->count:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 623
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 624
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 625
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 626
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 627
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Tile;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Tile;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 628
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Tile;->r:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 629
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Tile;->getContext()Landroid/content/Context;

    move-result-object v3

    const v5, 0x7f0102f0

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$Tile;->r:Landroid/graphics/RectF;

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 630
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v12, 0x40000000    # 2.0f

    div-float v6, v0, v12

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v2

    const v8, 0x3ee66666    # 0.45f

    mul-float/2addr v8, v0

    const v10, 0xe8893c

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v9, 0x33e8893c

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 631
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Tile;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 632
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 633
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->icon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 634
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->r:Landroid/graphics/RectF;

    const v3, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, v0

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v5, v2

    const v6, 0x3f5eb852    # 0.87f

    mul-float/2addr v6, v0

    const v7, 0x3f59999a    # 0.85f

    mul-float/2addr v7, v2

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 635
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->icon:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Tile;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$Tile;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v3, v5}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 637
    :cond_0
    iget v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->count:I

    const/4 v3, 0x1

    if-le v1, v3, :cond_1

    .line 638
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 639
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Tile;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v5, 0x41180000    # 9.5f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 640
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    const v3, -0x1c2c14

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 641
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 642
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v5, -0x1000000

    invoke-virtual {v1, v12, v4, v3, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 643
    iget v1, p0, Lru/stalker/anomaly/SocialViews$Tile;->count:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u00d7"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v3, 0x3df5c28f    # 0.12f

    mul-float v4, v0, v3

    sub-float/2addr v0, v4

    mul-float/2addr v3, v2

    sub-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 644
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Tile;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    :cond_1
    return-void
.end method
