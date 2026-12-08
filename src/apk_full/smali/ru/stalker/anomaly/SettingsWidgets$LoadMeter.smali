.class final Lru/stalker/anomaly/SettingsWidgets$LoadMeter;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LoadMeter"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final cap:Landroid/graphics/Paint;

.field private final cell:Landroid/graphics/Paint;

.field private name:Ljava/lang/String;

.field private shown:F

.field private final txt:Landroid/graphics/Paint;

.field private v:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 411
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 405
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->name:Ljava/lang/String;

    .line 406
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cell:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->txt:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cap:Landroid/graphics/Paint;

    .line 412
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 413
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, 0x3e23d70a    # 0.16f

    .line 414
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    return-void
.end method


# virtual methods
.method synthetic lambda$set$0$ru-stalker-anomaly-SettingsWidgets$LoadMeter(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 425
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->shown:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 434
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 435
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cap:Landroid/graphics/Paint;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 436
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cap:Landroid/graphics/Paint;

    const v4, -0x72655f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 437
    const-string v3, "\u041d\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u041d\u0410 \u0422\u0415\u041b\u0415\u0424\u041e\u041d"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cap:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    neg-float v4, v4

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cap:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v3, 0x41880000    # 17.0f

    .line 439
    invoke-static {v2, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v4

    const/high16 v5, 0x40200000    # 2.5f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v5

    const/high16 v6, 0x42b80000    # 92.0f

    .line 440
    invoke-static {v2, v6}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    .line 441
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v6

    const/16 v8, 0xb

    int-to-float v8, v8

    mul-float v9, v5, v8

    sub-float/2addr v7, v9

    const/16 v9, 0xc

    int-to-float v10, v9

    div-float/2addr v7, v10

    .line 442
    iget v11, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->shown:F

    mul-float/2addr v11, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/4 v11, 0x0

    :goto_0
    const/high16 v12, 0x40000000    # 2.0f

    if-ge v11, v9, :cond_1

    int-to-float v13, v11

    add-float v14, v7, v5

    mul-float/2addr v14, v13

    div-float/2addr v13, v8

    .line 445
    invoke-static {v13}, Lru/stalker/anomaly/SettingsWidgets;->loadColor(F)I

    move-result v13

    .line 446
    iget-object v15, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cell:Landroid/graphics/Paint;

    if-ge v11, v10, :cond_0

    goto :goto_1

    :cond_0
    const v9, 0x3e23d70a    # 0.16f

    invoke-static {v13, v9}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v13

    :goto_1
    invoke-virtual {v15, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 447
    new-instance v9, Landroid/graphics/RectF;

    add-float v13, v14, v7

    add-float v15, v3, v4

    invoke-direct {v9, v14, v3, v13, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v2, v12}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v13

    invoke-static {v2, v12}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v12

    iget-object v14, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->cell:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v13, v12, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    const/16 v9, 0xc

    goto :goto_0

    .line 449
    :cond_1
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->txt:Landroid/graphics/Paint;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 450
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->txt:Landroid/graphics/Paint;

    iget v7, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->shown:F

    invoke-static {v7}, Lru/stalker/anomaly/SettingsWidgets;->loadColor(F)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 451
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->name:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v6

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v7, v2

    div-float/2addr v4, v12

    add-float/2addr v3, v4

    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->txt:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    add-float/2addr v2, v4

    div-float/2addr v2, v12

    sub-float/2addr v3, v2

    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 430
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x436c0000    # 236.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x42180000    # 38.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->setMeasuredDimension(II)V

    return-void
.end method

.method set(FLjava/lang/String;Z)V
    .locals 1

    .line 418
    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->v:F

    .line 419
    iput-object p2, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->name:Ljava/lang/String;

    .line 420
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->anim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    if-nez p3, :cond_1

    .line 421
    iget p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->v:F

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->shown:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->invalidate()V

    return-void

    .line 422
    :cond_1
    iget p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->shown:F

    iget p2, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->v:F

    const/4 p3, 0x2

    new-array p3, p3, [F

    const/4 v0, 0x0

    aput p1, p3, v0

    const/4 p1, 0x1

    aput p2, p3, p1

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 p2, 0x104

    .line 423
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 424
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 425
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lru/stalker/anomaly/SettingsWidgets$LoadMeter$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SettingsWidgets$LoadMeter;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 426
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
