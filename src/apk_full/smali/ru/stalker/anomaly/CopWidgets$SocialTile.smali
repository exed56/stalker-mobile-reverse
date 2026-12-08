.class final Lru/stalker/anomaly/CopWidgets$SocialTile;
.super Landroid/view/View;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SocialTile"
.end annotation


# instance fields
.field private badge:I

.field private final badgeText:Landroid/graphics/Paint;

.field private final born:J

.field private final br:Landroid/graphics/RectF;

.field private final fill:Landroid/graphics/Paint;

.field private label:Ljava/lang/String;

.field private note:Ljava/lang/String;

.field private online:I

.field private final path:Landroid/graphics/Path;

.field private press:F

.field private final r:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;

.field private final sub:Landroid/graphics/Paint;

.field private final title:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 10

    .line 441
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 431
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badgeText:Landroid/graphics/Paint;

    .line 433
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    .line 434
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    .line 435
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->born:J

    .line 436
    const-string v5, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u042b"

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->label:Ljava/lang/String;

    const-string v5, "\u0421\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e \u0417\u043e\u043d\u044b"

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->note:Ljava/lang/String;

    const/4 v5, -0x1

    .line 437
    iput v5, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->online:I

    .line 442
    sget-object v6, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v6, 0x3e4ccccd    # 0.2f

    .line 443
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/high16 v6, 0x41880000    # 17.0f

    .line 444
    invoke-static {p1, v6}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v6, 0x40400000    # 3.0f

    .line 445
    invoke-static {p1, v6}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {p1, v7}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    const/high16 v8, -0x34000000    # -3.3554432E7f

    const/4 v9, 0x0

    invoke-virtual {v2, v6, v9, v7, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 446
    sget-object v2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v2, 0x41380000    # 11.5f

    .line 447
    invoke-static {p1, v2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    const v6, 0x3d75c28f    # 0.06f

    .line 448
    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 449
    sget-object v3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 450
    invoke-static {p1, v2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 451
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 452
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 453
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 454
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$SocialTile;->setClickable(Z)V

    .line 455
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$SocialTile;->setFocusable(Z)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 471
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 472
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x46

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x12c

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 473
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 474
    new-instance p1, Lru/stalker/anomaly/CopWidgets$SocialTile$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CopWidgets$SocialTile$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CopWidgets$SocialTile;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 481
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private shape(F)V
    .locals 3

    .line 485
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 486
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 487
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, p1

    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 488
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 489
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 490
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, p1

    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 491
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 492
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$SocialTile(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 475
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->press:F

    const v0, 0x3d0f5c29    # 0.035f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 477
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->setScaleX(F)V

    .line 478
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->setScaleY(F)V

    .line 479
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 497
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v8

    .line 498
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->getWidth()I

    move-result v2

    int-to-float v12, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->getHeight()I

    move-result v2

    int-to-float v13, v2

    .line 499
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->born:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v17, v2, v3

    const v2, 0x3ff33333    # 1.9f

    mul-float v2, v2, v17

    float-to-double v2, v2

    .line 500
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float v18, v2, v3

    .line 501
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    sub-float v3, v12, v8

    sub-float v4, v13, v8

    invoke-virtual {v2, v8, v8, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v13

    .line 503
    invoke-direct {v0, v2}, Lru/stalker/anomaly/CopWidgets$SocialTile;->shape(F)V

    .line 504
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    const v4, -0xfe3cbe0

    iget v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->press:F

    const v6, -0xfeddfea

    invoke-static {v6, v4, v5}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v4

    const v5, -0xff4ebf3

    const v6, -0xff7f5f8

    filled-new-array {v4, v5, v6}, [I

    move-result-object v14

    const/4 v15, 0x0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 505
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 506
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 507
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 508
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 509
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const v4, 0xc9cffb0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 510
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    :goto_0
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    cmpg-float v4, v3, v4

    const/high16 v10, 0x40400000    # 3.0f

    if-gez v4, :cond_0

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v8

    add-float/2addr v6, v3

    move v11, v2

    move v2, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v10, v8

    add-float/2addr v3, v10

    move v2, v11

    goto :goto_0

    :cond_0
    move v11, v2

    .line 511
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v3, v13

    add-float/2addr v2, v3

    const/high16 v12, 0x40000000    # 2.0f

    div-float v3, v13, v12

    const v14, 0x3e99999a    # 0.3f

    mul-float v15, v13, v14

    .line 512
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/RadialGradient;

    const v5, 0x3f666666    # 0.9f

    mul-float v22, v13, v5

    const v5, 0x4058d26a

    const v6, 0x58d26a

    filled-new-array {v5, v6}, [I

    move-result-object v23

    const/16 v24, 0x0

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v20, v2

    move/from16 v21, v3

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v19

    move/from16 v6, v22

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 513
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v6, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 514
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 515
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 516
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v5, v8

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 517
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    iget v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->press:F

    const v6, 0x3ecccccd    # 0.4f

    mul-float v6, v6, v18

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const v6, -0x6fa72d96

    move/from16 v19, v7

    const v7, -0x570f4c

    invoke-static {v6, v7, v5}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 518
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 520
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    const v5, 0x3fb33333    # 1.4f

    mul-float/2addr v5, v8

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 521
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    const v5, -0x33801f74    # -6.7076656E7f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 522
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v15, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 523
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    const v5, 0x667fe08c

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v7, 0x3f0ccccd    # 0.55f

    mul-float v4, v15, v7

    .line 524
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v2, v20, v15

    add-float v4, v20, v15

    .line 525
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    move v5, v3

    move/from16 v16, v7

    const v7, 0x58d26a

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v1, v3, v15

    add-float v5, v3, v15

    .line 526
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->stroke:Landroid/graphics/Paint;

    move/from16 v4, v20

    move/from16 v21, v10

    move/from16 v2, v20

    move v10, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v17, v17, v16

    rem-float v17, v17, v19

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float v4, v17, v3

    .line 528
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/SweepGradient;

    move/from16 v17, v3

    const v3, -0x4fa72d96

    filled-new-array {v7, v7, v3}, [I

    move-result-object v3

    const/4 v7, 0x3

    move/from16 v20, v12

    new-array v12, v7, [F

    fill-array-data v12, :array_0

    invoke-direct {v6, v2, v10, v3, v12}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 529
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 530
    invoke-virtual {v1, v4, v2, v10}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 531
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v15, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 532
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 533
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 534
    new-array v3, v7, [F

    fill-array-data v3, :array_1

    new-array v5, v7, [F

    fill-array-data v5, :array_2

    new-array v6, v7, [F

    fill-array-data v6, :array_3

    filled-new-array {v3, v5, v6}, [[F

    move-result-object v3

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v7, :cond_1

    .line 535
    aget-object v12, v3, v6

    const/16 v22, 0x1

    const/16 v23, 0x0

    .line 536
    aget v5, v12, v22

    move/from16 v24, v8

    float-to-double v7, v5

    aget v5, v12, v23

    move/from16 v26, v10

    const/high16 v27, 0x437f0000    # 255.0f

    float-to-double v9, v5

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v7

    const-wide v9, 0x4066800000000000L    # 180.0

    mul-double/2addr v7, v9

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v7, v9

    float-to-double v9, v4

    sub-double/2addr v9, v7

    const-wide v7, 0x4076800000000000L    # 360.0

    rem-double/2addr v9, v7

    add-double/2addr v9, v7

    rem-double/2addr v9, v7

    double-to-float v5, v9

    div-float v5, v5, v17

    .line 538
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    mul-float v10, v5, v21

    sub-float v8, v19, v10

    const/4 v9, 0x0

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const v10, -0xa72d96

    move/from16 v28, v14

    const v14, -0x170020

    invoke-static {v10, v14, v8}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 539
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float/2addr v5, v8

    sub-float v5, v19, v5

    invoke-static {v9, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float v5, v5, v16

    const v8, 0x3ee66666    # 0.45f

    add-float/2addr v5, v8

    mul-float v5, v5, v27

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 540
    aget v5, v12, v23

    mul-float/2addr v5, v15

    add-float/2addr v5, v2

    aget v7, v12, v22

    mul-float/2addr v7, v15

    add-float v7, v26, v7

    const v8, 0x40066666    # 2.1f

    mul-float v8, v8, v24

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    move/from16 v8, v24

    move/from16 v10, v26

    move/from16 v14, v28

    const/4 v7, 0x3

    goto/16 :goto_1

    :cond_1
    move/from16 v24, v8

    move/from16 v28, v14

    const/high16 v27, 0x437f0000    # 255.0f

    .line 542
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 544
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const v4, 0x3f8a3d71    # 1.08f

    mul-float/2addr v4, v13

    add-float/2addr v2, v4

    .line 545
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v2

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v8, v24, v5

    sub-float/2addr v4, v8

    .line 546
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    const v5, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v13, v5

    .line 548
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    const v6, -0x370030

    iget v7, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->press:F

    const v9, -0x141b11

    invoke-static {v9, v6, v7}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 549
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->label:Ljava/lang/String;

    .line 550
    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getTextSize()F

    move-result v6

    .line 551
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    cmpl-float v7, v7, v4

    if-lez v7, :cond_2

    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    mul-float/2addr v4, v6

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    div-float/2addr v4, v9

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 552
    :cond_2
    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v13, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 553
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->title:Landroid/graphics/Paint;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 554
    iget v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->online:I

    if-ltz v4, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0432 \u0441\u0435\u0442\u0438"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_3
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->note:Ljava/lang/String;

    .line 556
    :goto_2
    iget v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->online:I

    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v7, 0x3fa00000    # 1.25f

    if-ltz v5, :cond_4

    .line 557
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const v9, -0xa42da5

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 558
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    mul-float/2addr v5, v7

    add-float/2addr v5, v13

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    const v10, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v9, v10

    sub-float/2addr v5, v9

    .line 559
    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    mul-float v14, v18, v28

    add-float v14, v14, v28

    mul-float v14, v14, v27

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v9, 0x40600000    # 3.5f

    mul-float v9, v9, v24

    add-float/2addr v9, v2

    mul-float v12, v18, v20

    add-float/2addr v12, v6

    mul-float v10, v24, v12

    .line 560
    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v5, v10, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 561
    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    mul-float v3, v24, v21

    .line 562
    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v5, v3, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41300000    # 11.0f

    mul-float v3, v3, v24

    add-float/2addr v2, v3

    .line 565
    :cond_4
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    iget v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->online:I

    if-ltz v5, :cond_5

    const v5, -0x711766

    goto :goto_3

    :cond_5
    const v5, -0x33473750    # -9.688E7f

    :goto_3
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 566
    new-instance v3, Landroid/text/TextPaint;

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    invoke-direct {v3, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, v24

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v9, v2

    sub-float/2addr v9, v8

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v3, v8, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 568
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getTextSize()F

    move-result v4

    mul-float/2addr v4, v7

    add-float/2addr v13, v4

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->sub:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v13, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 570
    iget v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badge:I

    if-lez v2, :cond_7

    const/16 v3, 0x63

    if-le v2, v3, :cond_6

    .line 571
    const-string v2, "99+"

    goto :goto_4

    :cond_6
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_4
    move-object v9, v2

    const/high16 v2, 0x41980000    # 19.0f

    mul-float v8, v24, v2

    .line 572
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v2, v5

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 573
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    mul-float v4, v11, v16

    sub-float/2addr v3, v4

    div-float v2, v2, v20

    sub-float/2addr v3, v2

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    mul-float v5, v24, v6

    add-float/2addr v4, v5

    .line 574
    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    sub-float v6, v3, v2

    add-float/2addr v3, v2

    add-float v2, v4, v8

    invoke-virtual {v5, v6, v4, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 575
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const v3, 0x66d2483c

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 576
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    mul-float v3, v24, v20

    mul-float v3, v3, v18

    sub-float/2addr v2, v3

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v3

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v3

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v6, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v8

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 577
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    const v3, -0x2db7c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 578
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    div-float v8, v6, v20

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v8, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 579
    invoke-static {v9}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->br:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float v5, v5, v20

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_7
    const-wide/16 v1, 0x21

    .line 581
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/CopWidgets$SocialTile;->postInvalidateDelayed(J)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3ed70a3d    # 0.42f
        -0x414ccccd    # -0.35f
        0x3e19999a    # 0.15f
    .end array-data

    :array_2
    .array-data 4
        -0x41000000    # -0.5f
        0x3e8f5c29    # 0.28f
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_3
    .array-data 4
        0x3e19999a    # 0.15f
        0x3f19999a    # 0.6f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 465
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->animatePress(F)V

    goto :goto_0

    .line 466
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->animatePress(F)V

    .line 467
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setBadge(I)V
    .locals 0

    .line 459
    iput p1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->badge:I

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->invalidate()V

    return-void
.end method

.method setLabel(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 460
    const-string p1, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->label:Ljava/lang/String;

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->invalidate()V

    return-void
.end method

.method setNote(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 461
    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->note:Ljava/lang/String;

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->invalidate()V

    return-void
.end method

.method setOnline(I)V
    .locals 0

    .line 458
    iput p1, p0, Lru/stalker/anomaly/CopWidgets$SocialTile;->online:I

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$SocialTile;->invalidate()V

    return-void
.end method
