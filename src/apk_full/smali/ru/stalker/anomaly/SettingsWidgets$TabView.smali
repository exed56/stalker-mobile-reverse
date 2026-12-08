.class final Lru/stalker/anomaly/SettingsWidgets$TabView;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TabView"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final bar:Landroid/graphics/Paint;

.field private final bg:Landroid/graphics/Paint;

.field private final ic:Landroid/graphics/Paint;

.field private final icon:I

.field private final label:Ljava/lang/String;

.field private final path:Landroid/graphics/Path;

.field private sel:Z

.field private t:F

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .locals 4

    .line 471
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 465
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->txt:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->bar:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->bg:Landroid/graphics/Paint;

    .line 467
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    .line 472
    iput p2, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->icon:I

    .line 473
    iput-object p3, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->label:Ljava/lang/String;

    .line 474
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p2, 0x3fd9999a    # 1.7f

    .line 475
    invoke-static {p1, p2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 476
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 477
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 478
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, 0x3d75c28f    # 0.06f

    .line 479
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 480
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SettingsWidgets$TabView;->setClickable(Z)V

    return-void
.end method

.method private drawIcon(Landroid/graphics/Canvas;IFFF)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, p5, v3

    add-float v7, p3, v3

    add-float v8, p4, v3

    .line 517
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    const v9, 0x3ea8f5c3    # 0.33f

    const v10, 0x3ee147ae    # 0.44f

    const v3, 0x3ecccccd    # 0.4f

    const v4, 0x3d75c28f    # 0.06f

    if-eqz v2, :cond_6

    const-wide/high16 v11, 0x4010000000000000L    # 4.0

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    const/16 v15, 0x8

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v2, v6, :cond_4

    const/4 v6, 0x2

    const v9, 0x3da3d70a    # 0.08f

    if-eq v2, v6, :cond_3

    const/4 v6, 0x3

    if-eq v2, v6, :cond_2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_1

    const v2, 0x3e19999a    # 0.15f

    mul-float v2, v2, p5

    .line 561
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move v9, v5

    :goto_0
    if-ge v9, v15, :cond_0

    int-to-double v2, v9

    mul-double/2addr v2, v13

    div-double/2addr v2, v11

    const v4, 0x3e8f5c29    # 0.28f

    mul-float v4, v4, p5

    mul-float v5, p5, v10

    move/from16 v16, v10

    move-wide/from16 v17, v11

    .line 565
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v6, v10

    mul-float/2addr v6, v4

    add-float/2addr v6, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v10, v4

    add-float/2addr v10, v8

    .line 566
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v4, v11

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v5

    add-float v5, v8, v2

    move v2, v6

    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    move v3, v10

    .line 565
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    move/from16 v10, v16

    move-wide/from16 v11, v17

    goto :goto_0

    :cond_0
    const v2, 0x3e99999a    # 0.3f

    mul-float v2, v2, p5

    .line 568
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    const v2, 0x3ed70a3d    # 0.42f

    mul-float v2, v2, p5

    .line 556
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v9, v9, p5

    add-float/2addr v7, v9

    mul-float v4, v4, p5

    sub-float/2addr v8, v4

    const v2, 0x3e2e147b    # 0.17f

    mul-float v2, v2, p5

    .line 557
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_2
    mul-float v2, p5, v3

    .line 547
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 548
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v7, v2

    sub-float v6, v8, v2

    add-float/2addr v7, v2

    add-float/2addr v8, v2

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, -0x3d4c0000    # -90.0f

    const/high16 v5, 0x43340000    # 180.0f

    invoke-virtual {v3, v4, v2, v5}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 549
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 550
    new-instance v2, Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 551
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 552
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_3
    mul-float v9, v9, p5

    sub-float/2addr v7, v9

    mul-float v4, v4, p5

    add-float/2addr v8, v4

    const v2, 0x3eb851ec    # 0.36f

    mul-float v2, v2, p5

    .line 541
    invoke-direct {v0, v7, v8, v2}, Lru/stalker/anomaly/SettingsWidgets$TabView;->star(FFF)V

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    const v3, 0x3e6147ae    # 0.22f

    mul-float v3, v3, p5

    add-float v3, p4, v3

    const v4, 0x3e23d70a    # 0.16f

    mul-float v4, v4, p5

    .line 542
    invoke-direct {v0, v2, v3, v4}, Lru/stalker/anomaly/SettingsWidgets$TabView;->star(FFF)V

    .line 543
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_4
    move-wide/from16 v17, v11

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v2, v2, p5

    .line 531
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move v10, v5

    :goto_1
    if-ge v10, v15, :cond_5

    int-to-double v2, v10

    mul-double/2addr v2, v13

    div-double v2, v2, v17

    mul-float v4, p5, v9

    const v5, 0x3eeb851f    # 0.46f

    mul-float v5, v5, p5

    .line 535
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v6, v11

    mul-float/2addr v6, v4

    add-float/2addr v6, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v11, v4

    add-float/2addr v11, v8

    move v12, v9

    move/from16 v16, v10

    .line 536
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v4, v9

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v5

    add-float v5, v8, v2

    move v2, v6

    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    move v3, v11

    .line 535
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v16, 0x1

    move v9, v12

    goto :goto_1

    :cond_5
    return-void

    :cond_6
    move v12, v9

    move/from16 v16, v10

    .line 520
    new-instance v2, Landroid/graphics/RectF;

    const v5, 0x3d23d70a    # 0.04f

    mul-float v5, v5, p5

    add-float v5, p3, v5

    const v6, 0x3e0f5c29    # 0.14f

    mul-float v6, v6, p5

    add-float v7, p4, v6

    const v8, 0x3f75c28f    # 0.96f

    mul-float v8, v8, p5

    add-float v8, p3, v8

    const v9, 0x3f5c28f6    # 0.86f

    mul-float v9, v9, p5

    add-float v10, p4, v9

    invoke-direct {v2, v5, v7, v8, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v5, 0x3dcccccd    # 0.1f

    mul-float v5, v5, p5

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 521
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    add-float v6, p3, v6

    const v5, 0x3f3d70a4    # 0.74f

    mul-float v5, v5, p5

    add-float v5, p4, v5

    invoke-virtual {v2, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 522
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    mul-float v3, v3, p5

    add-float v3, p3, v3

    mul-float v10, p5, v16

    add-float v10, p4, v10

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 523
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    const v3, 0x3f147ae1    # 0.58f

    mul-float v3, v3, p5

    add-float v3, p3, v3

    const v6, 0x3f1eb852    # 0.62f

    mul-float v6, v6, p5

    add-float v6, p4, v6

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 524
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    const v3, 0x3f333333    # 0.7f

    mul-float v3, v3, p5

    add-float v3, p3, v3

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v6, v6, p5

    add-float v6, p4, v6

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 525
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    add-float v9, p3, v9

    invoke-virtual {v2, v9, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 526
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, 0x3f3851ec    # 0.72f

    mul-float v2, v2, p5

    add-float v2, p3, v2

    mul-float v9, p5, v12

    add-float v3, p4, v9

    mul-float v4, v4, p5

    .line 527
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private star(FFF)V
    .locals 7

    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, p3

    .line 576
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    sub-float v2, p2, p3

    invoke-virtual {v1, p1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 577
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v3

    add-float v3, p1, v0

    sub-float v4, p2, v0

    add-float v5, p1, p3

    invoke-virtual {v1, v3, v4, v5, p2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 578
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    add-float v5, p2, v0

    add-float v6, p2, p3

    invoke-virtual {v1, v3, v5, p1, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 579
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    sub-float v0, p1, v0

    sub-float p3, p1, p3

    invoke-virtual {v1, v0, v5, p3, p2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 580
    iget-object p2, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v0, v4, p1, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 581
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-SettingsWidgets$TabView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 489
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$TabView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 498
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$TabView;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 499
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$TabView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$TabView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 500
    iget v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    const v5, -0x1361a2

    if-lez v2, :cond_0

    .line 501
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->bg:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    const v6, 0x3e6147ae    # 0.22f

    iget v9, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    mul-float/2addr v9, v6

    const v6, -0x267fc9

    invoke-static {v6, v9}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v13

    invoke-static {v6, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v14

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    move v11, v4

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v8, 0x40400000    # 3.0f

    move v2, v3

    .line 502
    invoke-static {v7, v8}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v7, v8}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    sub-float v6, v1, v6

    move v9, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->bg:Landroid/graphics/Paint;

    move v10, v2

    const/4 v2, 0x0

    move v11, v10

    move v10, v9

    move v9, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 503
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->bar:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    invoke-static {v10, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 504
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v8}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v7, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float v3, v9, v3

    invoke-direct {v2, v11, v4, v5, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v7, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v7, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->bar:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move v9, v1

    move v10, v5

    move-object/from16 v1, p1

    :goto_0
    const v2, -0x474f66

    .line 506
    iget v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    invoke-static {v2, v10, v3}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v2

    .line 507
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->ic:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 508
    invoke-static {v7, v2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v5

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v7, v2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float v2, v9, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v4, v2, v6

    .line 509
    iget v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->icon:I

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/SettingsWidgets$TabView;->drawIcon(Landroid/graphics/Canvas;IFFF)V

    .line 510
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->txt:Landroid/graphics/Paint;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 511
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->txt:Landroid/graphics/Paint;

    const v4, -0x324629

    iget v8, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    invoke-static {v4, v10, v8}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 512
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->label:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    add-float/2addr v3, v5

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v7, v4}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v3, v4

    div-float v4, v9, v6

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->ascent()F

    move-result v7

    add-float/2addr v5, v7

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$TabView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 494
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$TabView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x42280000    # 42.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$TabView;->setMeasuredDimension(II)V

    return-void
.end method

.method setSel(Z)V
    .locals 3

    .line 484
    iget-boolean v0, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->sel:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 485
    :cond_0
    iput-boolean p1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->sel:Z

    .line 486
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 487
    :cond_1
    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->t:F

    if-eqz p1, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xb4

    .line 488
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 489
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lru/stalker/anomaly/SettingsWidgets$TabView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/SettingsWidgets$TabView$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SettingsWidgets$TabView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 490
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$TabView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
