.class final Lru/stalker/anomaly/SocialViews$DogTag;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DogTag"
.end annotation


# instance fields
.field nick:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field sub:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 658
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 653
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->p:Landroid/graphics/Paint;

    .line 654
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    .line 655
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->r:Landroid/graphics/RectF;

    .line 659
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$DogTag;->nick:Ljava/lang/String;

    .line 660
    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$DogTag;->sub:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 664
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$DogTag;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 665
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$DogTag;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 666
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$DogTag;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 667
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$DogTag;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 668
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$DogTag;->getContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f0102e9

    invoke-static {v0, v2}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 669
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$DogTag;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$DogTag;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 670
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v2, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v3, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 671
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    sub-float/2addr v2, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    sub-float/2addr v3, v6

    div-float/2addr v3, v4

    .line 672
    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$DogTag;->r:Landroid/graphics/RectF;

    add-float v8, v2, v5

    add-float v9, v3, v6

    invoke-virtual {v7, v2, v3, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 673
    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$DogTag;->r:Landroid/graphics/RectF;

    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$DogTag;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v5

    add-float/2addr v0, v2

    const v1, 0x3f733333    # 0.95f

    mul-float/2addr v5, v1

    add-float/2addr v2, v5

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v6

    add-float/2addr v3, v1

    .line 675
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 676
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 677
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v5, 0x3e23d70a    # 0.16f

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 678
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v5, 0x3e75c28f    # 0.24f

    mul-float/2addr v5, v6

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 679
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->nick:Ljava/lang/String;

    sget-object v7, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 680
    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    sub-float v8, v2, v0

    cmpl-float v9, v7, v8

    if-lez v9, :cond_0

    .line 682
    iget-object v9, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v10, 0x3ee66666    # 0.45f

    mul-float/2addr v10, v5

    mul-float/2addr v5, v8

    div-float/2addr v5, v7

    invoke-static {v10, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v9, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 683
    :cond_0
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v5, v8, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 684
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v7, 0x66ffffff

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 685
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    add-float/2addr v0, v2

    div-float/2addr v0, v4

    const v2, 0x3ca3d70a    # 0.02f

    mul-float/2addr v2, v6

    add-float/2addr v2, v3

    const v4, 0x3f99999a    # 1.2f

    add-float/2addr v4, v2

    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v5, v0, v4, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 686
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v5, -0xd5d5da

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 687
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 688
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->sub:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 689
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v6

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 690
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const v2, -0xc5c5cc

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 691
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->sub:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v2

    add-float/2addr v3, v6

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 693
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$DogTag;->tp:Landroid/text/TextPaint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void
.end method
