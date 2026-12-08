.class final Lru/stalker/anomaly/CsHome$GlowButton;
.super Landroid/widget/TextView;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GlowButton"
.end annotation


# instance fields
.field private final add:Landroid/graphics/Paint;

.field private final born:J

.field private final inner:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private press:F

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 544
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 538
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GlowButton;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GlowButton;->add:Landroid/graphics/Paint;

    .line 539
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$GlowButton;->r:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    .line 540
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lru/stalker/anomaly/CsHome$GlowButton;->born:J

    .line 545
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setText(Ljava/lang/CharSequence;)V

    .line 546
    sget-object p2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p2, 0x41a00000    # 20.0f

    .line 547
    invoke-virtual {p0, v1, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setTextSize(IF)V

    const p2, 0x3ea3d70a    # 0.32f

    .line 548
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setLetterSpacing(F)V

    const p2, -0x84273

    .line 549
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setTextColor(I)V

    const/16 p2, 0x11

    .line 550
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setGravity(I)V

    const/4 p2, 0x0

    .line 551
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setIncludeFontPadding(Z)V

    const/4 p2, 0x1

    .line 552
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setMaxLines(I)V

    .line 553
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setAllCaps(Z)V

    .line 554
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setClickable(Z)V

    .line 555
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowButton;->setFocusable(Z)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 556
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    const/4 p2, 0x0

    const v2, -0x221f83d6

    invoke-virtual {p0, p1, p2, p2, v2}, Lru/stalker/anomaly/CsHome$GlowButton;->setShadowLayer(FFFI)V

    .line 557
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 p1, 0x0

    .line 558
    invoke-virtual {p0, v1, p1}, Lru/stalker/anomaly/CsHome$GlowButton;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 571
    iget v0, p0, Lru/stalker/anomaly/CsHome$GlowButton;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 572
    iget v1, p0, Lru/stalker/anomaly/CsHome$GlowButton;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x5a

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1a4

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 573
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 574
    new-instance p1, Lru/stalker/anomaly/CsHome$GlowButton$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CsHome$GlowButton$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CsHome$GlowButton;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 579
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CsHome$GlowButton(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 575
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CsHome$GlowButton;->press:F

    const v0, -0x84273

    const v1, -0x91901

    .line 576
    invoke-static {v0, v1, p1}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result p1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CsHome$GlowButton;->setTextColor(I)V

    .line 577
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowButton;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 584
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GlowButton;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GlowButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 585
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, Lru/stalker/anomaly/CsHome$GlowButton;->born:J

    sub-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    .line 586
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GlowButton;->isEnabled()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    float-to-double v7, v4

    const-wide v9, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v7, v9

    .line 587
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    add-float/2addr v7, v8

    goto :goto_0

    :cond_0
    move v7, v6

    .line 588
    :goto_0
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GlowButton;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/anomaly/CsHome;->btn(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 589
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$GlowButton;->p:Landroid/graphics/Paint;

    const/16 v10, 0xff

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 590
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$GlowButton;->p:Landroid/graphics/Paint;

    invoke-static {v1, v8, v2, v3, v9}, Lru/stalker/anomaly/CsHome;->slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 591
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$GlowButton;->add:Landroid/graphics/Paint;

    const/high16 v10, 0x428c0000    # 70.0f

    mul-float/2addr v7, v10

    const/high16 v10, 0x42200000    # 40.0f

    add-float/2addr v7, v10

    const/high16 v10, 0x42f00000    # 120.0f

    iget v11, v0, Lru/stalker/anomaly/CsHome$GlowButton;->press:F

    mul-float/2addr v11, v10

    add-float/2addr v7, v11

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 592
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$GlowButton;->add:Landroid/graphics/Paint;

    invoke-static {v1, v8, v2, v3, v7}, Lru/stalker/anomaly/CsHome;->slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 593
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    const v8, 0x3d0f5c29    # 0.035f

    mul-float/2addr v8, v2

    const v9, 0x3e4ccccd    # 0.2f

    mul-float/2addr v9, v3

    const v10, 0x3f770a3d    # 0.965f

    mul-float/2addr v10, v2

    const v11, 0x3f4ccccd    # 0.8f

    mul-float/2addr v11, v3

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    const v7, 0x40a66666    # 5.2f

    rem-float/2addr v4, v7

    const v7, 0x3fa66666    # 1.3f

    div-float/2addr v4, v7

    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v7, v4, v7

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    if-gez v7, :cond_1

    if-eqz v5, :cond_1

    .line 596
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v10, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v10

    mul-float/2addr v10, v9

    sub-float/2addr v7, v10

    iget-object v10, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v10

    iget-object v11, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    mul-float/2addr v4, v10

    add-float/2addr v7, v4

    .line 597
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GlowButton;->p:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget-object v11, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    const/high16 v12, 0x3fc00000    # 1.5f

    mul-float/2addr v11, v12

    sub-float v11, v7, v11

    iget-object v13, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    mul-float/2addr v13, v12

    add-float/2addr v13, v7

    const v7, 0x38ffffff

    const v12, 0xffffff

    filled-new-array {v12, v7, v12}, [I

    move-result-object v15

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 599
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GlowButton;->inner:Landroid/graphics/RectF;

    iget-object v7, v0, Lru/stalker/anomaly/CsHome$GlowButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 600
    iget-object v4, v0, Lru/stalker/anomaly/CsHome$GlowButton;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 602
    :cond_1
    iget v4, v0, Lru/stalker/anomaly/CsHome$GlowButton;->press:F

    cmpl-float v4, v4, v6

    if-lez v4, :cond_2

    .line 603
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GlowButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/CsHome;->sel(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 604
    iget-object v6, v0, Lru/stalker/anomaly/CsHome$GlowButton;->add:Landroid/graphics/Paint;

    const/high16 v7, 0x43480000    # 200.0f

    iget v10, v0, Lru/stalker/anomaly/CsHome$GlowButton;->press:F

    mul-float/2addr v10, v7

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v2

    .line 605
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v7, v10

    .line 606
    new-instance v10, Landroid/graphics/RectF;

    sub-float v11, v2, v6

    div-float/2addr v11, v9

    div-float/2addr v3, v9

    div-float/2addr v7, v9

    sub-float v12, v3, v7

    add-float/2addr v2, v6

    div-float/2addr v2, v9

    add-float/2addr v3, v7

    invoke-direct {v10, v11, v12, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/anomaly/CsHome$GlowButton;->add:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v8, v10, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 608
    :cond_2
    invoke-super/range {p0 .. p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    if-eqz v5, :cond_3

    const-wide/16 v1, 0x1e

    .line 609
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/CsHome$GlowButton;->postInvalidateDelayed(J)V

    :cond_3
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 563
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 564
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$GlowButton;->animatePress(F)V

    goto :goto_0

    .line 565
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CsHome$GlowButton;->animatePress(F)V

    .line 567
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
