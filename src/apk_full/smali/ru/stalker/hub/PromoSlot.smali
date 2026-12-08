.class final Lru/stalker/hub/PromoSlot;
.super Landroid/widget/FrameLayout;
.source "PromoSlot.java"


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private breath:F

.field private final clip:Landroid/graphics/Path;

.field private color:I

.field private final fill:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private final item:Landroid/widget/LinearLayout;

.field private final label:Landroid/widget/TextView;

.field private final padNormal:I

.field private final padPromo:I

.field private promo:Z

.field private final r:Landroid/graphics/RectF;

.field private final shine:Landroid/graphics/Paint;

.field private final stroke:Landroid/graphics/Paint;

.field private sweep:F

.field private final tag:Landroid/widget/TextView;

.field private final tagBg:Landroid/graphics/drawable/GradientDrawable;

.field private final unit:F


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;F)V
    .locals 7

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/hub/PromoSlot;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/hub/PromoSlot;->stroke:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/hub/PromoSlot;->glow:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/hub/PromoSlot;->shine:Landroid/graphics/Paint;

    .line 34
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    .line 35
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Lru/stalker/hub/PromoSlot;->clip:Landroid/graphics/Path;

    .line 36
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v3, p0, Lru/stalker/hub/PromoSlot;->tagBg:Landroid/graphics/drawable/GradientDrawable;

    const v4, -0xc4d0

    .line 38
    iput v4, p0, Lru/stalker/hub/PromoSlot;->color:I

    .line 45
    iput-object p2, p0, Lru/stalker/hub/PromoSlot;->item:Landroid/widget/LinearLayout;

    .line 46
    iput-object p3, p0, Lru/stalker/hub/PromoSlot;->label:Landroid/widget/TextView;

    .line 47
    iput p4, p0, Lru/stalker/hub/PromoSlot;->unit:F

    .line 48
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result p3

    iput p3, p0, Lru/stalker/hub/PromoSlot;->padNormal:I

    const/high16 p3, 0x41400000    # 12.0f

    mul-float/2addr p3, p4

    .line 49
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p0, Lru/stalker/hub/PromoSlot;->padPromo:I

    const/4 p3, 0x0

    .line 50
    invoke-virtual {p0, p3}, Lru/stalker/hub/PromoSlot;->setWillNotDraw(Z)V

    .line 51
    invoke-virtual {p0, p3}, Lru/stalker/hub/PromoSlot;->setClipChildren(Z)V

    .line 52
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v4}, Lru/stalker/hub/PromoSlot;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    .line 54
    const-string p1, "sans-serif-condensed"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41380000    # 11.5f

    mul-float/2addr p1, p4

    .line 55
    invoke-virtual {v4, p3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p1, -0xeeeeef

    .line 56
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const p1, 0x3cf5c28f    # 0.03f

    .line 57
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 58
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 p1, 0x11

    .line 59
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 60
    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 p1, 0x40e00000    # 7.0f

    mul-float/2addr p1, p4

    .line 61
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, p4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v4, p3, v5, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p1, 0x40a00000    # 5.0f

    mul-float/2addr p1, p4

    .line 62
    invoke-virtual {v3, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 63
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x8

    .line 64
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 65
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p3, 0x41000000    # 8.0f

    mul-float/2addr p4, p3

    .line 66
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 67
    invoke-virtual {p2, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 69
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private restart()V
    .locals 3

    .line 159
    invoke-direct {p0}, Lru/stalker/hub/PromoSlot;->stop()V

    .line 160
    iget-boolean v0, p0, Lru/stalker/hub/PromoSlot;->promo:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/hub/PromoSlot;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/hub/PromoSlot;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 161
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xaf0

    .line 162
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 163
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 164
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 165
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lru/stalker/hub/PromoSlot$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/hub/PromoSlot$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/PromoSlot;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 174
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stop()V
    .locals 2

    .line 151
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 152
    iput-object v0, p0, Lru/stalker/hub/PromoSlot;->animator:Landroid/animation/ValueAnimator;

    .line 153
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 154
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleY(F)V

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 118
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 119
    iget-boolean v0, p0, Lru/stalker/hub/PromoSlot;->promo:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lru/stalker/hub/PromoSlot;->sweep:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-lez v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 122
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->clip:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v3

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 123
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v0

    iget-object v2, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lru/stalker/hub/PromoSlot;->sweep:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 124
    iget-object v2, p0, Lru/stalker/hub/PromoSlot;->shine:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    sub-float v4, v1, v0

    iget-object v5, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    add-float v6, v1, v0

    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    const v0, 0x66ffffff

    const v1, 0xffffff

    filled-new-array {v1, v0, v1}, [I

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 126
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 127
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 128
    iget-object v0, p0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/hub/PromoSlot;->shine:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 129
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$restart$0$ru-stalker-hub-PromoSlot(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 166
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double/2addr v0, v2

    .line 167
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    sub-double/2addr v2, v0

    double-to-float v0, v2

    iput v0, p0, Lru/stalker/hub/PromoSlot;->breath:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    div-float/2addr p1, v1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 168
    :goto_0
    iput p1, p0, Lru/stalker/hub/PromoSlot;->sweep:F

    const p1, 0x3d8f5c29    # 0.07f

    mul-float/2addr v0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    add-float/2addr v0, p1

    .line 170
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleX(F)V

    .line 171
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    .line 172
    invoke-virtual {p0}, Lru/stalker/hub/PromoSlot;->invalidate()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 134
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 135
    invoke-direct {p0}, Lru/stalker/hub/PromoSlot;->restart()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 140
    invoke-direct {p0}, Lru/stalker/hub/PromoSlot;->stop()V

    .line 141
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 96
    iget-boolean v1, v0, Lru/stalker/hub/PromoSlot;->promo:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/high16 v1, 0x40800000    # 4.0f

    .line 97
    iget v2, v0, Lru/stalker/hub/PromoSlot;->unit:F

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Lru/stalker/hub/PromoSlot;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lru/stalker/hub/PromoSlot;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 98
    iget-object v4, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v5, v0, Lru/stalker/hub/PromoSlot;->unit:F

    add-float v6, v2, v5

    sub-float/2addr v1, v2

    sub-float/2addr v3, v2

    sub-float/2addr v3, v5

    invoke-virtual {v4, v2, v6, v1, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 99
    iget-object v1, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v1, v9

    const/4 v1, 0x3

    move v11, v1

    :goto_0
    const/4 v1, 0x1

    if-lt v11, v1, :cond_1

    int-to-float v1, v11

    const v2, 0x3fb33333    # 1.4f

    .line 102
    iget v3, v0, Lru/stalker/hub/PromoSlot;->breath:F

    mul-float/2addr v3, v2

    const v2, 0x3f99999a    # 1.2f

    add-float/2addr v3, v2

    mul-float/2addr v3, v1

    iget v2, v0, Lru/stalker/hub/PromoSlot;->unit:F

    mul-float/2addr v3, v2

    .line 103
    iget-object v4, v0, Lru/stalker/hub/PromoSlot;->glow:Landroid/graphics/Paint;

    mul-float/2addr v2, v9

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 104
    iget-object v2, v0, Lru/stalker/hub/PromoSlot;->glow:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/hub/PromoSlot;->color:I

    const v5, 0xffffff

    and-int/2addr v4, v5

    const/high16 v5, 0x42380000    # 46.0f

    iget v6, v0, Lru/stalker/hub/PromoSlot;->breath:F

    mul-float/2addr v6, v5

    const/high16 v5, 0x41d00000    # 26.0f

    add-float/2addr v6, v5

    div-float/2addr v6, v1

    float-to-int v1, v6

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    iget-object v1, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float v2, v1, v3

    iget-object v1, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v3

    iget-object v4, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v3

    iget-object v5, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v3

    add-float v6, v10, v3

    iget-object v8, v0, Lru/stalker/hub/PromoSlot;->glow:Landroid/graphics/Paint;

    move v7, v6

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, -0x1

    goto :goto_0

    :cond_1
    move-object/from16 v1, p1

    .line 108
    iget-object v2, v0, Lru/stalker/hub/PromoSlot;->fill:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v13, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget v15, v3, Landroid/graphics/RectF;->bottom:F

    iget v3, v0, Lru/stalker/hub/PromoSlot;->color:I

    const v4, 0x3dcccccd    # 0.1f

    iget v5, v0, Lru/stalker/hub/PromoSlot;->breath:F

    mul-float/2addr v5, v4

    const v4, 0x3ed70a3d    # 0.42f

    add-float/2addr v5, v4

    const v4, -0x19efeff0

    .line 109
    invoke-static {v4, v3, v5}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v16

    iget v3, v0, Lru/stalker/hub/PromoSlot;->color:I

    const v4, 0x3e23d70a    # 0.16f

    const v5, -0xff5f5f6

    invoke-static {v5, v3, v4}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v17

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 108
    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 110
    iget-object v2, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/hub/PromoSlot;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v10, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 111
    iget-object v2, v0, Lru/stalker/hub/PromoSlot;->stroke:Landroid/graphics/Paint;

    const v3, 0x3fcccccd    # 1.6f

    iget v4, v0, Lru/stalker/hub/PromoSlot;->unit:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 112
    iget-object v2, v0, Lru/stalker/hub/PromoSlot;->stroke:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/hub/PromoSlot;->color:I

    const v4, 0x3e19999a    # 0.15f

    iget v5, v0, Lru/stalker/hub/PromoSlot;->breath:F

    mul-float/2addr v5, v4

    const/4 v4, -0x1

    invoke-static {v3, v4, v5}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 113
    iget-object v2, v0, Lru/stalker/hub/PromoSlot;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/hub/PromoSlot;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v10, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 146
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 147
    invoke-direct {p0}, Lru/stalker/hub/PromoSlot;->restart()V

    return-void
.end method

.method setPromo(Ljava/lang/String;I)V
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 74
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 75
    :goto_0
    iput p2, p0, Lru/stalker/hub/PromoSlot;->color:I

    .line 76
    iput-boolean v1, p0, Lru/stalker/hub/PromoSlot;->promo:Z

    .line 77
    iget-object v2, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    move-object v3, p1

    goto :goto_1

    :cond_1
    const-string v3, ""

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object v2, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    move v3, v0

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v2, 0x41380000    # 11.5f

    .line 80
    iget v3, p0, Lru/stalker/hub/PromoSlot;->unit:F

    mul-float/2addr v3, v2

    .line 81
    iget-object v2, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    if-eqz v1, :cond_3

    .line 82
    iget-object v2, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p1

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    :goto_3
    iget v2, p0, Lru/stalker/hub/PromoSlot;->unit:F

    const/high16 v4, 0x42800000    # 64.0f

    mul-float/2addr v4, v2

    .line 83
    iget-object v5, p0, Lru/stalker/hub/PromoSlot;->tag:Landroid/widget/TextView;

    cmpl-float v6, p1, v4

    if-lez v6, :cond_4

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v2, v6

    mul-float/2addr v3, v4

    div-float/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    :cond_4
    invoke-virtual {v5, v0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 84
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->tagBg:Landroid/graphics/drawable/GradientDrawable;

    const v2, 0x3eb33333    # 0.35f

    const/4 v3, -0x1

    invoke-static {p2, v3, v2}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v2

    filled-new-array {v2, p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 85
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->tagBg:Landroid/graphics/drawable/GradientDrawable;

    sget-object p2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 86
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->label:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    const v3, -0x171b28

    :goto_4
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->label:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 88
    iget-object p1, p0, Lru/stalker/hub/PromoSlot;->item:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    iget p2, p0, Lru/stalker/hub/PromoSlot;->padPromo:I

    goto :goto_5

    :cond_6
    iget p2, p0, Lru/stalker/hub/PromoSlot;->padNormal:I

    :goto_5
    if-eqz v1, :cond_7

    iget v1, p0, Lru/stalker/hub/PromoSlot;->padPromo:I

    goto :goto_6

    :cond_7
    iget v1, p0, Lru/stalker/hub/PromoSlot;->padNormal:I

    :goto_6
    invoke-virtual {p1, p2, v0, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    invoke-virtual {p0}, Lru/stalker/hub/PromoSlot;->requestLayout()V

    .line 90
    invoke-virtual {p0}, Lru/stalker/hub/PromoSlot;->invalidate()V

    .line 91
    invoke-direct {p0}, Lru/stalker/hub/PromoSlot;->restart()V

    return-void
.end method
