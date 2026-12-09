.class final Lru/stalker/anomaly/SettingsWidgets$SwitchView;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SwitchView"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final edge:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private final knob:Landroid/graphics/Paint;

.field private listener:Lru/stalker/anomaly/SettingsWidgets$OnToggle;

.field private on:Z

.field private final rect:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private t:F

.field private final track:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 218
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 212
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->track:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->edge:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->knob:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->glow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->ring:Landroid/graphics/Paint;

    .line 214
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    .line 219
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 220
    invoke-static {p1, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 221
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 222
    invoke-static {p1, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 p1, 0x66000000

    .line 223
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setClickable(Z)V

    .line 225
    new-instance p1, Lru/stalker/anomaly/SettingsWidgets$SwitchView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/SettingsWidgets$SwitchView;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method isOn()Z
    .locals 1

    .line 233
    iget-boolean v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->on:Z

    return v0
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-SettingsWidgets$SwitchView(Landroid/view/View;)V
    .locals 1

    .line 0
    const/4 p1, 0x4

    .line 226
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->performHapticFeedback(I)Z

    .line 227
    iget-boolean p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->on:Z

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 228
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnToggle;

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->on:Z

    invoke-interface {p1, v0}, Lru/stalker/anomaly/SettingsWidgets$OnToggle;->toggled(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$setOn$1$ru-stalker-anomaly-SettingsWidgets$SwitchView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 242
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 251
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    .line 252
    iget-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    sub-float/2addr v1, v2

    sub-float/2addr v0, v2

    invoke-virtual {v4, v2, v2, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 253
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v0, v3

    .line 254
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->track:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    iget v6, v2, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    iget v8, v2, Landroid/graphics/RectF;->bottom:F

    const v2, -0x536d52

    iget v5, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    const v7, -0x292e2b

    .line 255
    invoke-static {v7, v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v9

    const v2, -0x536d52

    iget v5, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    const v7, -0x292e2b

    invoke-static {v7, v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v10

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 254
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 256
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->track:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 257
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->edge:Landroid/graphics/Paint;

    iget v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    const v4, -0x414a40

    const v5, -0x536d52

    invoke-static {v4, v5, v2}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
    iget-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 259
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v1

    sub-float v1, v0, v1

    .line 260
    iget-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget-object v6, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v0, v3

    sub-float/2addr v6, v0

    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    mul-float/2addr v6, v0

    add-float/2addr v4, v6

    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    .line 261
    iget v3, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    const/4 v6, 0x0

    cmpl-float v6, v3, v6

    if-lez v6, :cond_0

    goto :cond_0

    .line 262
    iget-object v6, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->glow:Landroid/graphics/Paint;

    const v7, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v7

    invoke-static {v5, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 263
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v2, v1

    iget-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->glow:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 265
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->knob:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    sub-float v7, v0, v1

    add-float v9, v0, v1

    const v3, -0xdce8d7

    iget v6, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    const v8, -0x89918a

    invoke-static {v8, v3, v6}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v10

    const v3, -0xdce8d7

    iget v6, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    const v8, -0x89918a

    invoke-static {v8, v3, v6}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v11

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 266
    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->knob:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 267
    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 247
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x42580000    # 54.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setMeasuredDimension(II)V

    return-void
.end method

.method setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V
    .locals 0

    .line 232
    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnToggle;

    return-void
.end method

.method setOn(ZZ)V
    .locals 2

    .line 236
    iput-boolean p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->on:Z

    .line 237
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->anim:Landroid/animation/ValueAnimator;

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

    .line 238
    :goto_0
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->invalidate()V

    return-void

    .line 239
    :cond_2
    iget p2, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->t:F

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

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xa0

    .line 240
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 241
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 242
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lru/stalker/anomaly/SettingsWidgets$SwitchView$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SettingsWidgets$SwitchView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 243
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
