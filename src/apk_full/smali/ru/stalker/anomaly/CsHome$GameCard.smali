.class final Lru/stalker/anomaly/CsHome$GameCard;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GameCard"
.end annotation


# instance fields
.field private final add:Landroid/graphics/Paint;

.field private final art:Landroid/graphics/Bitmap;

.field private final clip:Landroid/graphics/Path;

.field private note:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private press:F

.field private final r:Landroid/graphics/RectF;

.field private final sp:Landroid/text/TextPaint;

.field private final title:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 637
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 627
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GameCard;->add:Landroid/graphics/Paint;

    .line 628
    new-instance v2, Landroid/text/TextPaint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$GameCard;->tp:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/CsHome$GameCard;->sp:Landroid/text/TextPaint;

    .line 629
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    .line 630
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CsHome$GameCard;->clip:Landroid/graphics/Path;

    .line 638
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/CsHome$GameCard;->art:Landroid/graphics/Bitmap;

    .line 639
    iput-object p3, p0, Lru/stalker/anomaly/CsHome$GameCard;->title:Ljava/lang/String;

    .line 640
    iput-object p4, p0, Lru/stalker/anomaly/CsHome$GameCard;->note:Ljava/lang/String;

    .line 641
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/CsHome$GameCard;->setClickable(Z)V

    .line 642
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/CsHome$GameCard;->setFocusable(Z)V

    .line 643
    sget-object p2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p2, -0x90f07

    .line 644
    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 645
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    const/high16 p3, 0x41480000    # 12.5f

    invoke-static {v1, p3, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3e23d70a    # 0.16f

    .line 646
    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 647
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p4

    const/4 v3, 0x0

    const/high16 v5, -0x10000000

    invoke-virtual {v2, p2, v3, p4, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 648
    sget-object p2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p2, -0x84273

    .line 649
    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 650
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    const/high16 p4, 0x41180000    # 9.5f

    invoke-static {v1, p4, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3e6147ae    # 0.22f

    .line 651
    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 652
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p1, p3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v4, p2, v3, p1, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 653
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 p1, 0x0

    .line 654
    invoke-virtual {p0, v1, p1}, Lru/stalker/anomaly/CsHome$GameCard;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 667
    iget v0, p0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 668
    iget v1, p0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x5a

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1a4

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 669
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 670
    new-instance p1, Lru/stalker/anomaly/CsHome$GameCard$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CsHome$GameCard$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CsHome$GameCard;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 671
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CsHome$GameCard(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 670
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GameCard;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 676
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GameCard;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GameCard;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GameCard;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v8, v7, v4

    .line 677
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    sub-float v5, v2, v7

    sub-float/2addr v3, v7

    invoke-virtual {v4, v7, v7, v5, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 678
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 679
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->clip:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v8, v8, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 680
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 681
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const v3, 0x3d23d70a    # 0.04f

    .line 682
    iget v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    mul-float/2addr v4, v3

    const v3, 0x3f851eb8    # 1.04f

    add-float/2addr v4, v3

    .line 683
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v3, v4

    .line 684
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    .line 685
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->art:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v4, v10

    sub-float/2addr v9, v4

    iget-object v11, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    div-float/2addr v5, v10

    sub-float/2addr v11, v5

    iget-object v12, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    add-float/2addr v12, v4

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v5

    invoke-direct {v6, v9, v11, v12, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 686
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    const v9, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    add-float v13, v4, v6

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v15, v4, Landroid/graphics/RectF;->bottom:F

    const v17, -0x19f8fcf7

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const v16, 0x70309

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 687
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 688
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 689
    iget v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    .line 690
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GameCard;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/CsHome;->sel(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 691
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->add:Landroid/graphics/Paint;

    const/high16 v6, 0x43480000    # 200.0f

    iget v9, v0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v2

    .line 692
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v6, v9

    .line 693
    new-instance v9, Landroid/graphics/RectF;

    sub-float v11, v2, v4

    div-float/2addr v11, v10

    iget-object v12, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    const v13, 0x3f1eb852    # 0.62f

    mul-float/2addr v13, v6

    sub-float/2addr v12, v13

    add-float/2addr v2, v4

    div-float/2addr v2, v10

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    const v13, 0x3ec28f5c    # 0.38f

    mul-float/2addr v6, v13

    add-float/2addr v4, v6

    invoke-direct {v9, v11, v12, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->add:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v9, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 695
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 696
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 697
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 698
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v4

    const v4, 0x66ee974f

    const/4 v5, -0x1

    invoke-static {v4, v5, v3}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 699
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v8, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 700
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v7

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 701
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    const v3, -0x331168b1

    iget v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->press:F

    invoke-static {v3, v5, v4}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v9, v7, v2

    .line 703
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v8

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v9

    add-float/2addr v4, v8

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 704
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v2, v1, v8

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v9

    sub-float v4, v1, v8

    iget-object v1, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 705
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v7, v2

    .line 707
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->title:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 708
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v10, v7

    sub-float/2addr v4, v10

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    cmpl-float v6, v5, v4

    if-lez v6, :cond_1

    .line 709
    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->tp:Landroid/text/TextPaint;

    mul-float/2addr v4, v3

    div-float/2addr v4, v5

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 710
    :cond_1
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v7

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v7

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->sp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    sub-float/2addr v5, v6

    sub-float/2addr v5, v8

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GameCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 711
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 712
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GameCard;->note:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  \u203a"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v7

    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GameCard;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v7

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$GameCard;->sp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 661
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$GameCard;->animatePress(F)V

    goto :goto_0

    .line 662
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$GameCard;->animatePress(F)V

    .line 663
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setNote(Ljava/lang/String;)V
    .locals 0

    .line 657
    iput-object p1, p0, Lru/stalker/anomaly/CsHome$GameCard;->note:Ljava/lang/String;

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GameCard;->invalidate()V

    return-void
.end method
