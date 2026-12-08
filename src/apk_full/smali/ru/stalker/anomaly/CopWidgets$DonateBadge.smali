.class final Lru/stalker/anomaly/CopWidgets$DonateBadge;
.super Landroid/view/View;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DonateBadge"
.end annotation


# instance fields
.field private final body:Landroid/graphics/Paint;

.field private final born:J

.field private final edge:Landroid/graphics/Paint;

.field private final heart:Landroid/graphics/Paint;

.field private final heartPath:Landroid/graphics/Path;

.field private line1:Ljava/lang/String;

.field private line2:Ljava/lang/String;

.field private press:F

.field private final pulse:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private final shape:Landroid/graphics/Path;

.field private final stripe:Landroid/graphics/Paint;

.field private final sub:Landroid/graphics/Paint;

.field private final title:Landroid/graphics/Paint;

.field private final wave:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 603
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 586
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->body:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->edge:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->wave:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heart:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->title:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->sub:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->ring:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->stripe:Landroid/graphics/Paint;

    .line 589
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    .line 590
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    .line 591
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->born:J

    .line 604
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line1:Ljava/lang/String;

    .line 605
    iput-object p3, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line2:Ljava/lang/String;

    .line 606
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41780000    # 15.5f

    .line 607
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    const p2, 0x3e0f5c29    # 0.14f

    .line 608
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const p2, -0xc2202

    .line 609
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 610
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p3

    const/high16 v6, -0x34000000    # -3.3554432E7f

    const/4 v7, 0x0

    invoke-virtual {v3, p2, v7, p3, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 611
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 612
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const p1, 0x3d4ccccd    # 0.05f

    .line 613
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const p1, -0x54981

    .line 614
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 615
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 616
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 617
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 618
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 619
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 620
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->setClickable(Z)V

    .line 621
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->setFocusable(Z)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 639
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 640
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x50

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x118

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 641
    new-instance p1, Lru/stalker/anomaly/CopWidgets$DonateBadge$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CopWidgets$DonateBadge$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CopWidgets$DonateBadge;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 647
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$DonateBadge(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 642
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->press:F

    const v0, 0x3cf5c28f    # 0.03f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    .line 643
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->setScaleX(F)V

    const p1, 0x3d4ccccd    # 0.05f

    .line 644
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->press:F

    mul-float/2addr v1, p1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->setScaleY(F)V

    .line 645
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 671
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    .line 672
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->getHeight()I

    move-result v5

    .line 673
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->born:J

    sub-long/2addr v6, v8

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    const v7, 0x404ccccd    # 3.2f

    rem-float v8, v6, v7

    div-float/2addr v8, v7

    const v7, 0x3ee66666    # 0.45f

    cmpg-float v9, v8, v7

    const/high16 v10, 0x3f000000    # 0.5f

    const/high16 v11, 0x40000000    # 2.0f

    if-gez v9, :cond_0

    div-float/2addr v8, v7

    .line 678
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->ring:Landroid/graphics/Paint;

    mul-float v9, v2, v11

    sub-float v12, v3, v8

    mul-float/2addr v9, v12

    mul-float v13, v2, v10

    add-float/2addr v9, v13

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 679
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->ring:Landroid/graphics/Paint;

    const v9, -0x95b0

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 680
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->ring:Landroid/graphics/Paint;

    const/high16 v9, 0x43480000    # 200.0f

    mul-float/2addr v12, v9

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 681
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v7, 0x3da3d70a    # 0.08f

    mul-float/2addr v7, v8

    add-float/2addr v7, v3

    const v9, 0x3eb33333    # 0.35f

    mul-float/2addr v8, v9

    add-float/2addr v8, v3

    int-to-float v9, v4

    div-float/2addr v9, v11

    int-to-float v12, v5

    div-float/2addr v12, v11

    .line 683
    invoke-virtual {v1, v7, v8, v9, v12}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 684
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 685
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 688
    :cond_0
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->body:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 689
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 690
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 691
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v5, v5

    sub-float/2addr v7, v5

    :goto_0
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    cmpg-float v8, v7, v8

    if-gez v8, :cond_1

    .line 692
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->reset()V

    .line 693
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v7, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 694
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v9, v2

    add-float/2addr v9, v7

    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v8, v9, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 695
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    add-float/2addr v9, v5

    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v9, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 696
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    add-float v9, v7, v5

    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8, v9, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 697
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 698
    iget-object v8, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->stripe:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    goto :goto_0

    :cond_1
    mul-float v7, v5, v10

    int-to-float v15, v4

    mul-float v4, v6, v15

    const v8, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, v8

    rem-float/2addr v4, v15

    .line 702
    iget-object v9, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    invoke-virtual {v9}, Landroid/graphics/Path;->reset()V

    const/4 v9, 0x0

    const/4 v12, 0x1

    move v13, v9

    :goto_1
    cmpg-float v14, v13, v15

    const v20, 0x3df5c28f    # 0.12f

    const v21, 0x3f051eb8    # 0.52f

    const v22, 0x3e99999a    # 0.3f

    if-gtz v14, :cond_7

    add-float v14, v13, v4

    rem-float/2addr v14, v15

    div-float/2addr v14, v15

    const/high16 v16, 0x40400000    # 3.0f

    mul-float v14, v14, v16

    rem-float/2addr v14, v3

    cmpl-float v16, v14, v22

    const v17, 0x3d23d70a    # 0.04f

    const v18, 0x3e3851ec    # 0.18f

    const v19, 0x3eae147b    # 0.34f

    if-lez v16, :cond_2

    cmpg-float v16, v14, v19

    if-gez v16, :cond_2

    mul-float v18, v18, v5

    sub-float v14, v14, v22

    div-float v14, v14, v17

    mul-float v18, v18, v14

    add-float v18, v7, v18

    :goto_2
    move/from16 v14, v18

    goto :goto_3

    :cond_2
    cmpl-float v16, v14, v19

    const v22, 0x3d75c28f    # 0.06f

    const v23, 0x3ecccccd    # 0.4f

    if-ltz v16, :cond_3

    cmpg-float v16, v14, v23

    if-gez v16, :cond_3

    mul-float v18, v18, v5

    add-float v18, v7, v18

    const v16, 0x3f147ae1    # 0.58f

    mul-float v16, v16, v5

    sub-float v14, v14, v19

    div-float v14, v14, v22

    mul-float v16, v16, v14

    sub-float v18, v18, v16

    goto :goto_2

    :cond_3
    cmpl-float v16, v14, v23

    const v18, 0x3eeb851f    # 0.46f

    if-ltz v16, :cond_4

    cmpg-float v16, v14, v18

    if-gez v16, :cond_4

    mul-float v16, v5, v23

    sub-float v16, v7, v16

    mul-float v21, v21, v5

    sub-float v14, v14, v23

    div-float v14, v14, v22

    mul-float v21, v21, v14

    add-float v18, v16, v21

    goto :goto_2

    :cond_4
    cmpl-float v16, v14, v18

    if-ltz v16, :cond_5

    cmpg-float v16, v14, v10

    if-gez v16, :cond_5

    mul-float v20, v20, v5

    add-float v16, v7, v20

    sub-float v14, v14, v18

    div-float v14, v14, v17

    mul-float v20, v20, v14

    sub-float v18, v16, v20

    goto :goto_2

    :cond_5
    move v14, v7

    :goto_3
    if-eqz v12, :cond_6

    .line 714
    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    invoke-virtual {v12, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v12, 0x0

    move/from16 v23, v3

    goto :goto_4

    :cond_6
    move/from16 v23, v3

    .line 715
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    invoke-virtual {v3, v13, v14}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_4
    mul-float v3, v2, v11

    add-float/2addr v13, v3

    move/from16 v3, v23

    goto/16 :goto_1

    :cond_7
    move/from16 v23, v3

    .line 717
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->wave:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const v4, -0x77007596

    const v7, 0x55ffb09a

    const v10, 0xff8a6a

    filled-new-array {v10, v4, v7, v10}, [I

    move-result-object v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 718
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->pulse:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->wave:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 719
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 721
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->edge:Landroid/graphics/Paint;

    const/16 v4, -0x1f30

    iget v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->press:F

    const/16 v10, -0x7596

    invoke-static {v10, v4, v7}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 722
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v3, 0x3fa66666    # 1.3f

    rem-float/2addr v6, v3

    div-float/2addr v6, v3

    const v4, 0x3dcccccd    # 0.1f

    cmpg-float v7, v6, v4

    const v10, 0x3e4ccccd    # 0.2f

    if-gez v7, :cond_8

    div-float/2addr v6, v4

    mul-float v6, v6, v22

    :goto_5
    add-float v3, v6, v23

    goto :goto_7

    :cond_8
    cmpg-float v7, v6, v10

    if-gez v7, :cond_9

    sub-float/2addr v6, v4

    div-float/2addr v6, v4

    mul-float v6, v6, v22

    :goto_6
    sub-float/2addr v3, v6

    goto :goto_7

    :cond_9
    cmpg-float v3, v6, v22

    if-gez v3, :cond_a

    sub-float/2addr v6, v10

    div-float/2addr v6, v4

    mul-float/2addr v6, v10

    goto :goto_5

    :cond_a
    cmpg-float v3, v6, v8

    if-gez v3, :cond_b

    sub-float v6, v6, v22

    div-float v6, v6, v20

    mul-float/2addr v6, v10

    const v3, 0x3f99999a    # 1.2f

    goto :goto_6

    :cond_b
    move/from16 v3, v23

    .line 730
    :goto_7
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const v6, 0x3f1eb852    # 0.62f

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    mul-float v21, v21, v5

    mul-float v6, v5, v10

    mul-float/2addr v6, v3

    .line 731
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    .line 732
    iget-object v7, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    const v8, 0x3f866666    # 1.05f

    mul-float/2addr v8, v6

    add-float v8, v21, v8

    invoke-virtual {v7, v4, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 733
    iget-object v11, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    const v7, 0x40066666    # 2.1f

    mul-float/2addr v7, v6

    sub-float v12, v4, v7

    mul-float/2addr v10, v6

    sub-float v15, v21, v10

    const v10, 0x3f8ccccd    # 1.1f

    mul-float/2addr v10, v6

    sub-float v14, v4, v10

    const v13, 0x3fcccccd    # 1.6f

    mul-float/2addr v13, v6

    sub-float v13, v21, v13

    const v16, 0x3f0ccccd    # 0.55f

    mul-float v6, v6, v16

    sub-float v17, v21, v6

    move/from16 v16, v15

    move v15, v13

    move/from16 v13, v16

    move/from16 v16, v4

    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move/from16 v24, v15

    move v15, v13

    move/from16 v13, v24

    .line 734
    iget-object v11, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    add-float v12, v16, v10

    add-float v14, v16, v7

    move/from16 v17, v8

    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 735
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 736
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heart:Landroid/graphics/Paint;

    const/16 v6, -0x1622

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 737
    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heart:Landroid/graphics/Paint;

    const/high16 v6, 0x40c00000    # 6.0f

    mul-float/2addr v2, v6

    mul-float/2addr v2, v3

    const v3, -0x3300b5d0

    invoke-virtual {v4, v2, v9, v9, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 738
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heartPath:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->heart:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 740
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const v3, 0x3f8f5c29    # 1.12f

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 741
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line1:Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v5, v4

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->title:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 742
    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line2:Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->sub:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getTextSize()F

    move-result v4

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    iget-object v4, v0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->sub:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 743
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->postInvalidateOnAnimation()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 626
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    .line 627
    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->title:Landroid/graphics/Paint;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line1:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->sub:Landroid/graphics/Paint;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/high16 v0, 0x42580000    # 54.0f

    mul-float/2addr v0, p1

    add-float/2addr v0, p2

    const/high16 p2, 0x41a00000    # 20.0f

    mul-float/2addr p2, p1

    add-float/2addr v0, p2

    .line 628
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/high16 v0, 0x42300000    # 44.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    .line 652
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p3

    int-to-float p2, p2

    const p4, 0x3e99999a    # 0.3f

    mul-float/2addr p4, p2

    .line 654
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p3

    int-to-float p1, p1

    sub-float/2addr p1, v1

    sub-float/2addr p2, v1

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 655
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 656
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p4

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 657
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 658
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, p4

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 659
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr p2, p4

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 660
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 661
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, p4

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 662
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->shape:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 663
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->body:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->r:Landroid/graphics/RectF;

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    const p2, -0x81ebf4

    const p4, -0xbdf7fa

    const v1, -0x4cd9e6

    filled-new-array {v1, p2, p4}, [I

    move-result-object v5

    const/4 p2, 0x3

    new-array v6, p2, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 664
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->edge:Landroid/graphics/Paint;

    const p2, 0x3fa66666    # 1.3f

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 665
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->wave:Landroid/graphics/Paint;

    const p2, 0x3fcccccd    # 1.6f

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 666
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->stripe:Landroid/graphics/Paint;

    const/high16 p2, 0x16000000

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 633
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->animatePress(F)V

    goto :goto_0

    .line 634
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->animatePress(F)V

    .line 635
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setLines(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 596
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line1:Ljava/lang/String;

    .line 597
    iput-object p2, p0, Lru/stalker/anomaly/CopWidgets$DonateBadge;->line2:Ljava/lang/String;

    .line 598
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->requestLayout()V

    .line 599
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->invalidate()V

    return-void
.end method
