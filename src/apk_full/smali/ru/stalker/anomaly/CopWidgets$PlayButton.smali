.class final Lru/stalker/anomaly/CopWidgets$PlayButton;
.super Landroid/widget/TextView;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PlayButton"
.end annotation


# instance fields
.field private final body:Landroid/graphics/Paint;

.field private final born:J

.field private final edge:Landroid/graphics/Paint;

.field private final halo:Landroid/graphics/Paint;

.field private press:F

.field private final r:Landroid/graphics/RectF;

.field private final shape:Landroid/graphics/Path;

.field private final shine:Landroid/graphics/Paint;

.field private final stripe:Landroid/graphics/Paint;

.field private final stripes:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->body:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->edge:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->halo:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripe:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    .line 33
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    .line 34
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    .line 35
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->born:J

    const/16 v2, 0x11

    .line 40
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setGravity(I)V

    .line 41
    sget-object v2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41c80000    # 25.0f

    const/4 v3, 0x2

    .line 42
    invoke-virtual {p0, v3, v2}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setTextSize(IF)V

    const v2, 0x3ea3d70a    # 0.32f

    .line 43
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setLetterSpacing(F)V

    .line 44
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setAllCaps(Z)V

    const v2, -0xfbf2ec    # -1.75526E38f

    .line 45
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setTextColor(I)V

    .line 46
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setClickable(Z)V

    .line 47
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setFocusable(Z)V

    .line 48
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 49
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x0

    .line 50
    invoke-virtual {p0, v3, p1}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 91
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 92
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x5a

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x104

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 93
    new-instance p1, Lru/stalker/anomaly/CopWidgets$PlayButton$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CopWidgets$PlayButton$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CopWidgets$PlayButton;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 99
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$PlayButton(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 94
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->press:F

    const v0, 0x3ccccccd    # 0.025f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    .line 95
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setScaleX(F)V

    .line 96
    iget p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->press:F

    const v1, 0x3d23d70a    # 0.04f

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->setScaleY(F)V

    .line 97
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 104
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->getHeight()I

    move-result v1

    .line 105
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->born:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    float-to-double v3, v2

    const-wide v5, 0x400199999999999aL    # 2.2

    mul-double/2addr v3, v5

    .line 106
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float/2addr v3, v4

    .line 107
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 108
    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->halo:Landroid/graphics/Paint;

    const v5, -0x1776c4

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 109
    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->halo:Landroid/graphics/Paint;

    const/high16 v5, 0x42700000    # 60.0f

    mul-float/2addr v3, v5

    const/high16 v5, 0x42200000    # 40.0f

    add-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 110
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->halo:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 112
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->body:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 113
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 114
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 115
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 116
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    int-to-float v1, v1

    const v6, 0x3f733333    # 0.95f

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 117
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripe:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 118
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 119
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 120
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    iget-object v5, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget-object v7, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v3, v5, v6, v7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 121
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v4

    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 122
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    iget-object v5, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripe:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const v3, 0x40866666    # 4.2f

    rem-float/2addr v2, v3

    const v3, 0x3f8ccccd    # 1.1f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1

    .line 125
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    neg-int v3, v0

    int-to-float v3, v3

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v5

    int-to-float v0, v0

    mul-float/2addr v2, v0

    const v0, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v0

    add-float/2addr v3, v2

    .line 127
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    sub-float v6, v3, v1

    add-float v8, v3, v1

    const v1, 0x66ffffff

    const v2, 0xffffff

    filled-new-array {v2, v1, v2}, [I

    move-result-object v10

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 128
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 130
    :cond_1
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->press:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_2

    .line 131
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 132
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    const/high16 v1, 0x425c0000    # 55.0f

    iget v2, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->press:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 134
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shine:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 136
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 137
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 138
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 139
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->postInvalidateOnAnimation()V

    :cond_3
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    int-to-float p3, p2

    const p4, 0x3e8f5c29    # 0.28f

    mul-float/2addr p4, p3

    .line 55
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    .line 56
    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    int-to-float p1, p1

    sub-float/2addr p1, v0

    sub-float v2, p3, v0

    invoke-virtual {v1, v0, v0, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 57
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 58
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, p4

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 59
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 60
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, p4

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 61
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, p4

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 62
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 63
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, p4

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 64
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->shape:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 65
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->body:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v2, p4, Landroid/graphics/RectF;->top:F

    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v4, p4, Landroid/graphics/RectF;->bottom:F

    const p4, -0x1776c4

    const v1, -0x4ea2e7

    const v3, -0x54981

    filled-new-array {v3, p4, v1}, [I

    move-result-object v5

    const/4 p4, 0x3

    new-array v6, p4, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 66
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const p1, 0x3e6147ae    # 0.22f

    mul-float/2addr p1, p3

    neg-int p2, p2

    int-to-float p2, p2

    :goto_0
    const p4, 0x3f99999a    # 1.2f

    mul-float/2addr p4, p3

    cmpg-float p4, p2, p4

    if-gez p4, :cond_0

    .line 69
    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, p2

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p4, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 70
    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, p2

    add-float/2addr v0, p1

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p4, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 71
    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, p2

    add-float/2addr v0, p1

    add-float/2addr v0, p3

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p4, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 72
    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, p2

    add-float/2addr v0, p3

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p4, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 73
    iget-object p4, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripes:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->close()V

    const/high16 p4, 0x40000000    # 2.0f

    mul-float/2addr p4, p1

    add-float/2addr p2, p4

    goto :goto_0

    .line 75
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->stripe:Landroid/graphics/Paint;

    const p2, -0x2ff9f2ee

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->edge:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x3fb33333    # 1.4f

    invoke-static {p2, p3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 77
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->edge:Landroid/graphics/Paint;

    const p2, -0x43156

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$PlayButton;->halo:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p2, p3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 83
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 84
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->animatePress(F)V

    goto :goto_0

    .line 85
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$PlayButton;->animatePress(F)V

    .line 87
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
