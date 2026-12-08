.class final Lru/stalker/anomaly/CopWidgets$MenuLink;
.super Landroid/widget/TextView;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MenuLink"
.end annotation


# instance fields
.field private final bar:Landroid/graphics/Paint;

.field private press:F


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 148
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 144
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->bar:Landroid/graphics/Paint;

    .line 149
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setText(Ljava/lang/CharSequence;)V

    .line 150
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x2

    const/high16 v0, 0x41780000    # 15.5f

    .line 151
    invoke-virtual {p0, p2, v0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setTextSize(IF)V

    const p2, 0x3e6147ae    # 0.22f

    .line 152
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setLetterSpacing(F)V

    .line 153
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setAllCaps(Z)V

    const p2, -0x141b11

    .line 154
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setTextColor(I)V

    const/16 p2, 0x10

    .line 155
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setGravity(I)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 156
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    const/high16 v2, -0x12000000

    const/4 v3, 0x0

    invoke-virtual {p0, p2, v3, v0, v2}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setShadowLayer(FFFI)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 157
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v2, 0x41600000    # 14.0f

    .line 158
    invoke-static {p1, v2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, v2, v0, p1, v0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setPadding(IIII)V

    .line 159
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setClickable(Z)V

    .line 160
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setFocusable(Z)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 171
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 172
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x50

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x140

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 173
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 174
    new-instance p1, Lru/stalker/anomaly/CopWidgets$MenuLink$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CopWidgets$MenuLink$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CopWidgets$MenuLink;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 180
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$MenuLink(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 175
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->press:F

    .line 176
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    mul-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setTranslationX(F)V

    const p1, -0x54981

    .line 177
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->press:F

    const v1, -0x141b11

    invoke-static {v1, p1, v0}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result p1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CopWidgets$MenuLink;->setTextColor(I)V

    .line 178
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 185
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    .line 186
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 187
    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->bar:Landroid/graphics/Paint;

    const v3, -0x1776c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 188
    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->bar:Landroid/graphics/Paint;

    const/high16 v3, 0x42d20000    # 105.0f

    iget v4, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->press:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x43160000    # 150.0f

    add-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const v2, 0x3e99999a    # 0.3f

    .line 189
    iget v3, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->press:F

    mul-float/2addr v3, v2

    const v2, 0x3eae147b    # 0.34f

    add-float/2addr v3, v2

    mul-float/2addr v3, v1

    sub-float v2, v1, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v7, v2, v4

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v8, v0, v2

    add-float/2addr v1, v3

    div-float v9, v1, v4

    .line 190
    iget-object v10, p0, Lru/stalker/anomaly/CopWidgets$MenuLink;->bar:Landroid/graphics/Paint;

    const/4 v6, 0x0

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 191
    invoke-super {p0, v5}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 165
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->animatePress(F)V

    goto :goto_0

    .line 166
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$MenuLink;->animatePress(F)V

    .line 167
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
