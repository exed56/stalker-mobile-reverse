.class final Lru/stalker/hub/PromoBadge;
.super Landroid/view/View;
.source "PromoBadge.java"


# static fields
.field static final BOUNCE:I = 0x2

.field static final NONE:I = 0x3

.field static final PULSE:I = 0x0

.field static final SHINE:I = 0x1


# instance fields
.field private anim:I

.field private animator:Landroid/animation/ValueAnimator;

.field private color:I

.field private final fill:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private phase:F

.field private final r:Landroid/graphics/RectF;

.field private final shine:Landroid/graphics/Paint;

.field private text:Ljava/lang/String;

.field private final txt:Landroid/graphics/Paint;

.field private final unit:F


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .locals 4

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/PromoBadge;->fill:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/PromoBadge;->glow:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/hub/PromoBadge;->shine:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/hub/PromoBadge;->txt:Landroid/graphics/Paint;

    .line 25
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    .line 27
    const-string v2, ""

    iput-object v2, p0, Lru/stalker/hub/PromoBadge;->text:Ljava/lang/String;

    const v2, -0xc4d0

    .line 28
    iput v2, p0, Lru/stalker/hub/PromoBadge;->color:I

    const/4 v2, 0x0

    iput v2, p0, Lru/stalker/hub/PromoBadge;->anim:I

    .line 35
    iput p2, p0, Lru/stalker/hub/PromoBadge;->unit:F

    .line 36
    const-string v3, "sans-serif-condensed"

    invoke-static {v3, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 37
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v0, -0x1

    .line 38
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p2, v0

    .line 39
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    const p2, 0x3d23d70a    # 0.04f

    .line 40
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 41
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 p1, 0x8

    .line 42
    invoke-virtual {p0, p1}, Lru/stalker/hub/PromoBadge;->setVisibility(I)V

    .line 43
    invoke-virtual {p0, v2}, Lru/stalker/hub/PromoBadge;->setClickable(Z)V

    return-void
.end method

.method static animOf(Ljava/lang/String;)I
    .locals 5

    if-nez p0, :cond_0

    .line 47
    const-string p0, ""

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "shine"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v4, v1

    goto :goto_0

    :sswitch_1
    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    move v4, v2

    goto :goto_0

    :sswitch_2
    const-string v0, "bounce"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    move v4, v3

    :goto_0
    packed-switch v4, :pswitch_data_0

    return v3

    :pswitch_0
    return v2

    :pswitch_1
    const/4 p0, 0x3

    return p0

    :pswitch_2
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x52720978 -> :sswitch_2
        0x33af38 -> :sswitch_1
        0x6856d6b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private restart()V
    .locals 4

    .line 129
    invoke-direct {p0}, Lru/stalker/hub/PromoBadge;->stop()V

    .line 130
    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->isShown()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Lru/stalker/hub/PromoBadge;->anim:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    .line 131
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    .line 132
    iget v2, p0, Lru/stalker/hub/PromoBadge;->anim:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    const-wide/16 v2, 0x960

    goto :goto_0

    :cond_1
    if-ne v2, v0, :cond_2

    const-wide/16 v2, 0x44c

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x578

    :goto_0
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 133
    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 134
    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 135
    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lru/stalker/hub/PromoBadge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/hub/PromoBadge$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/PromoBadge;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 147
    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_3
    :goto_1
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stop()V
    .locals 1

    .line 121
    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lru/stalker/hub/PromoBadge;->animator:Landroid/animation/ValueAnimator;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 123
    invoke-virtual {p0, v0}, Lru/stalker/hub/PromoBadge;->setScaleX(F)V

    .line 124
    invoke-virtual {p0, v0}, Lru/stalker/hub/PromoBadge;->setScaleY(F)V

    const/4 v0, 0x0

    .line 125
    invoke-virtual {p0, v0}, Lru/stalker/hub/PromoBadge;->setTranslationY(F)V

    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 67
    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    iget v0, p0, Lru/stalker/hub/PromoBadge;->color:I

    iget v1, p0, Lru/stalker/hub/PromoBadge;->anim:I

    const-string v2, ""

    invoke-virtual {p0, v2, v0, v1}, Lru/stalker/hub/PromoBadge;->set(Ljava/lang/String;II)V

    :cond_0
    return-void
.end method

.method synthetic lambda$restart$0$ru-stalker-hub-PromoBadge(Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 136
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/hub/PromoBadge;->phase:F

    .line 137
    iget v0, p0, Lru/stalker/hub/PromoBadge;->anim:I

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    if-nez v0, :cond_0

    float-to-double v3, p1

    mul-double/2addr v3, v1

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v0

    .line 138
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    add-double/2addr v0, v2

    double-to-float p1, v0

    const v0, 0x3da3d70a    # 0.08f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    .line 139
    invoke-virtual {p0, p1}, Lru/stalker/hub/PromoBadge;->setScaleX(F)V

    .line 140
    invoke-virtual {p0, p1}, Lru/stalker/hub/PromoBadge;->setScaleY(F)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    float-to-double v3, p1

    mul-double/2addr v3, v1

    .line 142
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    double-to-float p1, v0

    const/high16 v0, -0x3fa00000    # -3.5f

    .line 143
    iget v1, p0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v1, v0

    mul-float/2addr v1, p1

    invoke-virtual {p0, v1}, Lru/stalker/hub/PromoBadge;->setTranslationY(F)V

    .line 145
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->invalidate()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 104
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 105
    invoke-direct {p0}, Lru/stalker/hub/PromoBadge;->restart()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 110
    invoke-direct {p0}, Lru/stalker/hub/PromoBadge;->stop()V

    .line 111
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    const/high16 v1, 0x40800000    # 4.0f

    .line 79
    iget v2, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Lru/stalker/hub/PromoBadge;->getWidth()I

    move-result v1

    int-to-float v9, v1

    invoke-virtual {v0}, Lru/stalker/hub/PromoBadge;->getHeight()I

    move-result v1

    int-to-float v10, v1

    .line 80
    iget-object v1, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    sub-float v3, v9, v2

    sub-float v4, v10, v2

    invoke-virtual {v1, v2, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 81
    iget-object v1, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v11, 0x40000000    # 2.0f

    div-float v12, v1, v11

    .line 82
    iget v1, v0, Lru/stalker/hub/PromoBadge;->phase:F

    float-to-double v1, v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    add-double/2addr v1, v3

    double-to-float v1, v1

    .line 83
    iget v2, v0, Lru/stalker/hub/PromoBadge;->anim:I

    const v13, 0xffffff

    const/high16 v14, 0x3fc00000    # 1.5f

    if-nez v2, :cond_0

    .line 84
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->glow:Landroid/graphics/Paint;

    const/high16 v3, 0x40200000    # 2.5f

    iget v4, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 85
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->glow:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/hub/PromoBadge;->color:I

    and-int/2addr v3, v13

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v1, v4

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v1, v4

    float-to-int v1, v1

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v1, v3

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 86
    iget-object v1, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget v2, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v2, v14

    sub-float v2, v1, v2

    iget-object v1, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v3, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v3, v14

    sub-float v3, v1, v3

    iget-object v1, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget v4, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v4, v14

    add-float/2addr v4, v1

    iget-object v1, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v5, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float v6, v5, v14

    add-float/2addr v1, v6

    mul-float v6, v5, v14

    add-float/2addr v6, v12

    mul-float/2addr v5, v14

    add-float v7, v12, v5

    iget-object v8, v0, Lru/stalker/hub/PromoBadge;->glow:Landroid/graphics/Paint;

    move v5, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    .line 88
    :goto_0
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->fill:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget v5, v0, Lru/stalker/hub/PromoBadge;->color:I

    const/4 v6, -0x1

    const v7, 0x3e3851ec    # 0.18f

    invoke-static {v5, v6, v7}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v20

    iget v5, v0, Lru/stalker/hub/PromoBadge;->color:I

    const/high16 v6, -0x1000000

    const/high16 v7, 0x3e800000    # 0.25f

    invoke-static {v5, v6, v7}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v21

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    move/from16 v17, v3

    move/from16 v19, v4

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 89
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v12, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 90
    iget v2, v0, Lru/stalker/hub/PromoBadge;->anim:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 91
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    iget v4, v0, Lru/stalker/hub/PromoBadge;->phase:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 92
    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->shine:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float v16, v2, v4

    iget-object v4, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    add-float v18, v2, v4

    const v2, -0x66000001

    filled-new-array {v13, v2, v13}, [I

    move-result-object v20

    const/16 v21, 0x0

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 93
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 94
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 95
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->shine:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v12, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 96
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 98
    :cond_1
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->txt:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v14, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    const/high16 v4, -0x67000000

    const/4 v5, 0x0

    invoke-virtual {v2, v14, v5, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 99
    iget-object v2, v0, Lru/stalker/hub/PromoBadge;->text:Ljava/lang/String;

    div-float/2addr v9, v11

    div-float/2addr v10, v11

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->txt:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    iget-object v4, v0, Lru/stalker/hub/PromoBadge;->txt:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v3, v11

    sub-float/2addr v10, v3

    iget-object v3, v0, Lru/stalker/hub/PromoBadge;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    const/high16 p1, 0x41880000    # 17.0f

    .line 72
    iget p2, p0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 p2, 0x41600000    # 14.0f

    iget v0, p0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    iget v0, p0, Lru/stalker/hub/PromoBadge;->unit:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr p2, v0

    .line 73
    iget-object v0, p0, Lru/stalker/hub/PromoBadge;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/hub/PromoBadge;->text:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v0, p2

    .line 74
    iget p2, p0, Lru/stalker/hub/PromoBadge;->unit:F

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Lru/stalker/hub/PromoBadge;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 116
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 117
    invoke-direct {p0}, Lru/stalker/hub/PromoBadge;->restart()V

    return-void
.end method

.method set(Ljava/lang/String;II)V
    .locals 0

    if-nez p1, :cond_0

    .line 57
    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lru/stalker/hub/PromoBadge;->text:Ljava/lang/String;

    .line 58
    iput p2, p0, Lru/stalker/hub/PromoBadge;->color:I

    .line 59
    iput p3, p0, Lru/stalker/hub/PromoBadge;->anim:I

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lru/stalker/hub/PromoBadge;->setVisibility(I)V

    .line 61
    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->requestLayout()V

    .line 62
    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->invalidate()V

    .line 63
    invoke-direct {p0}, Lru/stalker/hub/PromoBadge;->restart()V

    return-void
.end method
