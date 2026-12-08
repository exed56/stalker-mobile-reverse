.class final Lru/stalker/anomaly/CsHome$CommunityCard;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CommunityCard"
.end annotation


# instance fields
.field private final add:Landroid/graphics/Paint;

.field private badge:I

.field private final big:Landroid/text/TextPaint;

.field private final born:J

.field private final num:Landroid/text/TextPaint;

.field private online:I

.field private final p:Landroid/graphics/Paint;

.field private press:F

.field private right:Ljava/lang/String;

.field private final small:Landroid/text/TextPaint;

.field private sub:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 9

    .line 727
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 718
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->add:Landroid/graphics/Paint;

    .line 719
    new-instance v2, Landroid/text/TextPaint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->big:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->num:Landroid/text/TextPaint;

    .line 721
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->born:J

    const/4 v6, -0x1

    .line 722
    iput v6, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->online:I

    .line 723
    const-string v6, "\u0421\u041e\u041e\u0411\u0429\u0415\u0421\u0422\u0412\u041e \u00b7 \u041a\u041b\u0410\u041d\u042b \u00b7 \u0420\u0415\u0419\u0422\u0418\u041d\u0413 \u00b7 \u041f\u041e\u0414\u0410\u0420\u041a\u0418"

    iput-object v6, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->sub:Ljava/lang/String;

    const-string v6, "\u041e\u0422\u041a\u0420\u042b\u0422\u042c"

    iput-object v6, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->right:Ljava/lang/String;

    .line 728
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/CsHome$CommunityCard;->setClickable(Z)V

    .line 729
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/CsHome$CommunityCard;->setFocusable(Z)V

    .line 730
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 731
    sget-object v6, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v6, -0x80d06

    .line 732
    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v6, 0x41b00000    # 22.0f

    .line 733
    invoke-static {v1, v6, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    const v6, 0x3e75c28f    # 0.24f

    .line 734
    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/high16 v6, 0x41100000    # 9.0f

    .line 735
    invoke-static {p1, v6}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v6

    const/4 v7, 0x0

    const v8, -0x221f83d6

    invoke-virtual {v2, v6, v7, v7, v8}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 736
    sget-object v2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v2, -0x604f47

    .line 737
    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v2, 0x41080000    # 8.5f

    .line 738
    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    const v2, 0x3e4ccccd    # 0.2f

    .line 739
    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 740
    sget-object v2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v2, -0x84273

    .line 741
    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v2, 0x41880000    # 17.0f

    .line 742
    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 743
    invoke-static {p1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v5, p1, v7, v7, v8}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 744
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 p1, 0x0

    .line 745
    invoke-virtual {p0, v1, p1}, Lru/stalker/anomaly/CsHome$CommunityCard;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 760
    iget v0, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 761
    iget v1, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x5a

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1a4

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 762
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 763
    new-instance p1, Lru/stalker/anomaly/CsHome$CommunityCard$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CsHome$CommunityCard$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CsHome$CommunityCard;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 764
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CsHome$CommunityCard(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 763
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->press:F

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$CommunityCard;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 769
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->getHeight()I

    move-result v5

    int-to-float v5, v5

    .line 770
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->born:J

    sub-long/2addr v6, v8

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    .line 771
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/anomaly/CsHome;->btn(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 772
    iget-object v8, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-static {v1, v7, v4, v5, v8}, Lru/stalker/anomaly/CsHome;->slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 773
    iget-object v8, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->add:Landroid/graphics/Paint;

    float-to-double v9, v6

    const-wide/high16 v11, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v11, v12

    add-float/2addr v11, v12

    const/high16 v13, 0x42200000    # 40.0f

    mul-float/2addr v11, v13

    const/high16 v13, 0x41f00000    # 30.0f

    add-float/2addr v11, v13

    iget v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->press:F

    const/high16 v14, 0x42f00000    # 120.0f

    mul-float/2addr v13, v14

    add-float/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 774
    iget-object v8, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->add:Landroid/graphics/Paint;

    invoke-static {v1, v7, v4, v5, v8}, Lru/stalker/anomaly/CsHome;->slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 775
    iget v7, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->press:F

    const/4 v8, 0x0

    cmpl-float v7, v7, v8

    const/4 v8, 0x0

    if-lez v7, :cond_0

    .line 776
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/anomaly/CsHome;->sel(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 777
    iget-object v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->add:Landroid/graphics/Paint;

    const/high16 v15, 0x433e0000    # 190.0f

    move/from16 v16, v3

    iget v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->press:F

    mul-float/2addr v3, v15

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v13, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v3, v4

    .line 778
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v3

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v13, v15

    .line 779
    new-instance v15, Landroid/graphics/RectF;

    sub-float v17, v4, v3

    const/high16 v18, 0x40000000    # 2.0f

    div-float v11, v17, v18

    div-float v17, v5, v18

    div-float v13, v13, v18

    move/from16 v19, v12

    sub-float v12, v17, v13

    add-float/2addr v3, v4

    div-float v3, v3, v18

    add-float v13, v17, v13

    invoke-direct {v15, v11, v12, v3, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->add:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v15, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move/from16 v16, v3

    move/from16 v19, v12

    const/high16 v18, 0x40000000    # 2.0f

    :goto_0
    const/high16 v3, 0x42000000    # 32.0f

    mul-float/2addr v3, v2

    div-float v7, v5, v18

    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v5, v11

    .line 782
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 783
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const v12, 0x3fb33333    # 1.4f

    mul-float/2addr v12, v2

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 784
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const v13, -0x551168b1

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 785
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v7, v5, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v11, 0x3f0ccccd    # 0.55f

    mul-float/2addr v11, v5

    .line 786
    iget-object v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v7, v11, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 787
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v11, 0x430c0000    # 140.0f

    mul-float/2addr v6, v11

    const/high16 v11, 0x43b40000    # 360.0f

    rem-float/2addr v6, v11

    .line 789
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/SweepGradient;

    const v15, -0x661168b1

    move/from16 v17, v14

    const v14, 0xffffff

    filled-new-array {v14, v15, v14}, [I

    move-result-object v14

    const/4 v15, 0x3

    new-array v15, v15, [F

    fill-array-data v15, :array_0

    invoke-direct {v13, v3, v7, v14, v15}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 791
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 792
    invoke-virtual {v1, v6, v3, v7}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 793
    iget-object v6, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v7, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 794
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 795
    iget-object v6, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 796
    iget-object v6, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v5

    add-float/2addr v6, v3

    const v11, 0x3e99999a    # 0.3f

    mul-float/2addr v11, v5

    sub-float v11, v7, v11

    const v13, 0x3fe66666    # 1.8f

    mul-float/2addr v13, v2

    .line 797
    iget-object v14, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v11, v13, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v5

    sub-float/2addr v3, v6

    const v6, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v6

    add-float/2addr v5, v7

    .line 798
    iget-object v6, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v12, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v3, 0x42680000    # 58.0f

    mul-float/2addr v3, v2

    .line 800
    const-string v5, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u042b"

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->big:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    const v11, 0x3e19999a    # 0.15f

    mul-float/2addr v6, v11

    add-float/2addr v6, v7

    iget-object v12, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->big:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v6, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 801
    iget v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->online:I

    if-ltz v5, :cond_1

    const-string v5, "\u041a\u041b\u0410\u041d\u042b \u00b7 \u0420\u0415\u0419\u0422\u0418\u041d\u0413 \u00b7 \u041f\u041e\u0414\u0410\u0420\u041a\u0418"

    goto :goto_1

    :cond_1
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->sub:Ljava/lang/String;

    :goto_1
    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->big:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    mul-float/2addr v6, v11

    add-float/2addr v6, v7

    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v11}, Landroid/text/TextPaint;->getTextSize()F

    move-result v11

    const v12, 0x3fcccccd    # 1.6f

    mul-float/2addr v11, v12

    add-float/2addr v6, v11

    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v6, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, v2

    sub-float v3, v4, v3

    .line 803
    iget v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->online:I

    const v6, -0x604f47

    if-ltz v5, :cond_2

    .line 804
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 805
    iget-object v11, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->num:Landroid/text/TextPaint;

    invoke-virtual {v11, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v11

    .line 806
    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sub-float v11, v3, v11

    mul-float v12, v2, v16

    add-float/2addr v12, v7

    iget-object v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->num:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v11, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 807
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 808
    const-string v5, "\u0412 \u0417\u041e\u041d\u0415"

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 809
    iget-object v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v13, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v13

    .line 810
    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sub-float/2addr v3, v13

    iget-object v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v13}, Landroid/text/TextPaint;->getTextSize()F

    move-result v13

    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    iget-object v13, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    mul-double/2addr v9, v12

    .line 811
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v3, v9

    mul-float v3, v3, v19

    add-float v3, v3, v19

    .line 812
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const v9, -0x911f86

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 813
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x43070000    # 135.0f

    mul-float/2addr v3, v9

    add-float v3, v3, v17

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v2

    sub-float/2addr v11, v3

    .line 814
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->num:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v5, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v5

    sub-float/2addr v7, v3

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v3, v2

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v7, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 815
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_2

    .line 817
    :cond_2
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    const v9, -0x84273

    invoke-virtual {v5, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 818
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->right:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u203a"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 819
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v9, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v9

    .line 820
    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sub-float/2addr v3, v9

    iget-object v9, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v9}, Landroid/text/TextPaint;->getTextSize()F

    move-result v9

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v9, v10

    add-float/2addr v7, v9

    iget-object v9, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v7, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 821
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 823
    :goto_2
    iget v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->badge:I

    if-lez v3, :cond_4

    const/16 v5, 0x63

    if-le v3, v5, :cond_3

    .line 824
    const-string v3, "99+"

    goto :goto_3

    :cond_3
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_3
    const/high16 v5, 0x41100000    # 9.0f

    mul-float/2addr v5, v2

    .line 826
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    const v9, -0x1ab7c6

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x41600000    # 14.0f

    mul-float/2addr v2, v7

    sub-float/2addr v4, v2

    .line 827
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 828
    iget-object v5, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v5, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 829
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v7, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v7, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    div-float v3, v3, v18

    sub-float/2addr v4, v3

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v4, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 830
    iget-object v1, v0, Lru/stalker/anomaly/CsHome$CommunityCard;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v6}, Landroid/text/TextPaint;->setColor(I)V

    :cond_4
    const-wide/16 v1, 0x28

    .line 832
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/CsHome$CommunityCard;->postInvalidateDelayed(J)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3df5c28f    # 0.12f
        0x3e051eb8    # 0.13f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 754
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->animatePress(F)V

    goto :goto_0

    .line 755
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$CommunityCard;->animatePress(F)V

    .line 756
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setBadge(I)V
    .locals 0

    .line 749
    iput p1, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->badge:I

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$CommunityCard;->invalidate()V

    return-void
.end method

.method setLines(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 750
    iput-object p1, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->sub:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->right:Ljava/lang/String;

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$CommunityCard;->invalidate()V

    return-void
.end method

.method setOnline(I)V
    .locals 0

    .line 748
    iput p1, p0, Lru/stalker/anomaly/CsHome$CommunityCard;->online:I

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$CommunityCard;->invalidate()V

    return-void
.end method
