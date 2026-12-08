.class final Lru/stalker/anomaly/SettingsWidgets$PresetCard;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PresetCard"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final bg:Landroid/graphics/Paint;

.field private final cell:Landroid/graphics/Paint;

.field private final edge:Landroid/graphics/Paint;

.field private final load:F

.field private final name:Ljava/lang/String;

.field private final note:Ljava/lang/String;

.field private final rect:Landroid/graphics/RectF;

.field private sel:Z

.field private final small:Landroid/graphics/Paint;

.field private t:F

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)V
    .locals 5

    .line 599
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 593
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->bg:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->edge:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->small:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->cell:Landroid/graphics/Paint;

    .line 595
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    .line 600
    iput-object p2, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->name:Ljava/lang/String;

    .line 601
    iput-object p3, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->note:Ljava/lang/String;

    .line 602
    iput p4, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->load:F

    .line 603
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 604
    invoke-static {p1, p2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 605
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 606
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 607
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-SettingsWidgets$PresetCard(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 616
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 625
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40e00000    # 7.0f

    .line 626
    invoke-static {v2, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->edge:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    .line 627
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v4

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->getHeight()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v4

    invoke-virtual {v5, v4, v4, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 628
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->bg:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/LinearGradient;

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    iget v11, v5, Landroid/graphics/RectF;->bottom:F

    const v5, -0xe2e3ea

    const v8, 0x3f70a3d7    # 0.94f

    .line 629
    invoke-static {v5, v8}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    const v10, -0x1361a2

    iget v12, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    invoke-static {v5, v10, v12}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v12

    const v5, -0xf6f1ee

    invoke-static {v5, v8}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    const v8, -0x55a1e0

    iget v10, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    invoke-static {v5, v8, v10}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v13

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 628
    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 630
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->bg:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 631
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->edge:Landroid/graphics/Paint;

    const v5, -0x54071

    iget v7, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    const v8, -0xcbcdd6

    invoke-static {v8, v5, v7}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 632
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 633
    invoke-static {v2, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    .line 634
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 635
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    iget v7, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    const v8, -0x161d13

    const v9, -0xefe8e4

    invoke-static {v8, v9, v7}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 636
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float v7, v3, v6

    sub-float/2addr v4, v7

    .line 637
    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->name:Ljava/lang/String;

    .line 638
    iget-object v8, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    cmpl-float v8, v8, v4

    if-lez v8, :cond_0

    iget-object v8, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v5

    mul-float/2addr v5, v4

    iget-object v10, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    div-float/2addr v5, v10

    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 639
    :cond_0
    invoke-static {v7}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->ascent()F

    move-result v8

    sub-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 640
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->small:Landroid/graphics/Paint;

    const/high16 v7, 0x41280000    # 10.5f

    invoke-static {v2, v7}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 641
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->small:Landroid/graphics/Paint;

    const v7, -0x33e5e5ec    # -4.039688E7f

    iget v8, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    const v10, -0x72655f

    invoke-static {v10, v7, v8}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 642
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->note:Ljava/lang/String;

    .line 643
    :goto_0
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x3

    const/4 v10, 0x0

    if-le v7, v8, :cond_1

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->small:Landroid/graphics/Paint;

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    cmpl-float v7, v7, v4

    if-lez v7, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x2

    invoke-virtual {v5, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u2026"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 644
    :cond_1
    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v5

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->small:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->ascent()F

    move-result v7

    sub-float/2addr v5, v7

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->small:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 646
    iget v4, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->load:F

    const/4 v5, 0x5

    int-to-float v7, v5

    mul-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v7, 0x1

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/high16 v7, 0x41100000    # 9.0f

    .line 647
    invoke-static {v2, v7}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    const/high16 v8, 0x40200000    # 2.5f

    invoke-static {v2, v8}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v8

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v2, v11}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v11

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->getHeight()I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x41300000    # 11.0f

    invoke-static {v2, v13}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    sub-float/2addr v12, v2

    :goto_1
    if-ge v10, v5, :cond_5

    int-to-float v2, v10

    const/4 v13, 0x4

    int-to-float v13, v13

    div-float v13, v2, v13

    .line 649
    invoke-static {v13}, Lru/stalker/anomaly/SettingsWidgets;->loadColor(F)I

    move-result v13

    .line 650
    iget-object v14, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->cell:Landroid/graphics/Paint;

    const/high16 v15, 0x3f000000    # 0.5f

    iget v5, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    cmpl-float v5, v5, v15

    if-ge v10, v4, :cond_2

    if-lez v5, :cond_4

    const v5, 0x3eb33333    # 0.35f

    invoke-static {v13, v9, v5}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v13

    goto :goto_2

    :cond_2
    if-lez v5, :cond_3

    const v13, 0x331a1a14

    goto :goto_2

    :cond_3
    const v13, 0x22ffffff

    :cond_4
    :goto_2
    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->setColor(I)V

    add-float v5, v7, v8

    mul-float/2addr v2, v5

    add-float/2addr v2, v3

    .line 652
    new-instance v5, Landroid/graphics/RectF;

    add-float v13, v2, v7

    add-float v14, v12, v11

    invoke-direct {v5, v2, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    div-float v2, v11, v6

    iget-object v13, v0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->cell:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2, v2, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v5, 0x5

    goto :goto_1

    :cond_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 621
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x42800000    # 64.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->setMeasuredDimension(II)V

    return-void
.end method

.method setSel(ZZ)V
    .locals 2

    .line 611
    iput-boolean p1, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->sel:Z

    .line 612
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-nez p2, :cond_2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 613
    :goto_0
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->invalidate()V

    return-void

    .line 614
    :cond_2
    iget p2, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->t:F

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    const/4 p1, 0x2

    new-array p1, p1, [F

    const/4 v1, 0x0

    aput p2, p1, v1

    const/4 p2, 0x1

    aput v0, p1, p2

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xc8

    .line 615
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 616
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lru/stalker/anomaly/SettingsWidgets$PresetCard$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/SettingsWidgets$PresetCard$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SettingsWidgets$PresetCard;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 617
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
