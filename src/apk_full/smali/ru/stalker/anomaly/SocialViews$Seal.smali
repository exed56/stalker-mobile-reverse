.class final Lru/stalker/anomaly/SocialViews$Seal;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Seal"
.end annotation


# instance fields
.field final label:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;

.field final value:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 577
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 572
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Seal;->p:Landroid/graphics/Paint;

    .line 573
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    .line 574
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Seal;->r:Landroid/graphics/RectF;

    .line 578
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$Seal;->value:Ljava/lang/String;

    .line 579
    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$Seal;->label:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 583
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Seal;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 584
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Seal;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 585
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Seal;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 586
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Seal;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 587
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Seal;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Seal;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 588
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->r:Landroid/graphics/RectF;

    sub-float v4, v0, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float v6, v1, v2

    div-float/2addr v6, v5

    add-float v7, v0, v2

    div-float/2addr v7, v5

    add-float v8, v1, v2

    div-float/2addr v8, v5

    invoke-virtual {v3, v4, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 589
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Seal;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0102ee

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$Seal;->r:Landroid/graphics/RectF;

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$Seal;->p:Landroid/graphics/Paint;

    invoke-static {p1, v3, v4, v6}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 590
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 591
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 592
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const v4, 0x3e8a3d71    # 0.27f

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 593
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const v4, -0x54981

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 594
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v2

    const v6, -0x551776c4

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v7, v7, v6}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 595
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->value:Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    div-float/2addr v0, v5

    div-float/2addr v1, v5

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v2

    add-float/2addr v4, v1

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v0, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 596
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 597
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const v4, 0x3deb851f    # 0.115f

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 598
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const v4, 0x3df5c28f    # 0.12f

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 599
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const v4, -0x324429

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 600
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v6, -0x1000000

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 601
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Seal;->label:Ljava/lang/String;

    sget-object v4, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 602
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 603
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Seal;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v7}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void
.end method
