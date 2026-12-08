.class final Lru/stalker/anomaly/SettingsWidgets$SliderView;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SliderView"
.end annotation


# instance fields
.field private dragging:Z

.field private final fill:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private final knob:Landroid/graphics/Paint;

.field private lastStep:I

.field private listener:Lru/stalker/anomaly/SettingsWidgets$OnSlide;

.field private final rect:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private steps:I

.field private t:F

.field private final tick:Landroid/graphics/Paint;

.field private final track:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 288
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 281
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->track:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->fill:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->knob:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->glow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->tick:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->ring:Landroid/graphics/Paint;

    .line 284
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->rect:Landroid/graphics/RectF;

    const/4 v4, -0x1

    .line 285
    iput v4, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->lastStep:I

    const v4, -0xeaebf1

    .line 289
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v0, -0xb5b8c6

    .line 290
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 291
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3f99999a    # 1.2f

    .line 292
    invoke-static {p1, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p1, -0xeee1d7

    .line 293
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 294
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setClickable(Z)V

    return-void
.end method

.method private pad()F
    .locals 2

    .line 312
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v0

    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 315
    invoke-direct {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->pad()F

    move-result v3

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float v10, v2, v4

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    .line 316
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    .line 317
    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->rect:Landroid/graphics/RectF;

    div-float v11, v2, v4

    sub-float v2, v10, v11

    add-float v4, v10, v11

    invoke-virtual {v6, v3, v2, v5, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 318
    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->rect:Landroid/graphics/RectF;

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->track:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v11, v11, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 319
    iget v6, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    const/4 v7, 0x1

    if-le v6, v7, :cond_0

    const/4 v6, 0x0

    .line 320
    :goto_0
    iget v7, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    if-ge v6, v7, :cond_0

    sub-float v8, v5, v3

    int-to-float v9, v6

    mul-float/2addr v8, v9

    add-int/lit8 v7, v7, -0x1

    int-to-float v7, v7

    div-float/2addr v8, v7

    add-float/2addr v8, v3

    .line 322
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getContext()Landroid/content/Context;

    move-result-object v7

    const v9, 0x3fcccccd    # 1.6f

    invoke-static {v7, v9}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->tick:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v10, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    sub-float/2addr v5, v3

    .line 325
    iget v6, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    mul-float/2addr v5, v6

    add-float v12, v3, v5

    .line 326
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5, v3, v2, v12, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 327
    iget-object v13, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->fill:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v4, v3

    invoke-static {v4, v12}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const v8, -0x1361a2

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v7, -0x55a1e0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 328
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 329
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-boolean v3, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->dragging:Z

    if-eqz v3, :cond_1

    const/high16 v3, 0x41280000    # 10.5f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x41100000    # 9.0f

    :goto_1
    invoke-static {v2, v3}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v2

    .line 330
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->glow:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->dragging:Z

    if-eqz v4, :cond_2

    const v4, 0x3e99999a    # 0.3f

    goto :goto_2

    :cond_2
    const v4, 0x3e23d70a    # 0.16f

    :goto_2
    const v5, -0x1361a2

    invoke-static {v5, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 331
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-boolean v4, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->dragging:Z

    if-eqz v4, :cond_3

    const/high16 v4, 0x40e00000    # 7.0f

    goto :goto_3

    :cond_3
    const/high16 v4, 0x40800000    # 4.0f

    :goto_3
    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v3, v2

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v10, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 332
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->knob:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    sub-float v15, v10, v2

    add-float v17, v10, v2

    const v19, -0x267fc9

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const v18, -0x112d03

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 333
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->knob:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 334
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 309
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x42080000    # 34.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 338
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->pad()F

    move-result v0

    .line 339
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    const/4 v2, 0x0

    .line 340
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 341
    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 342
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    if-eq v1, v2, :cond_1

    const/4 v4, 0x2

    if-eq v1, v4, :cond_6

    const/4 v4, 0x3

    if-eq v1, v4, :cond_1

    .line 363
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 356
    :cond_1
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    .line 357
    iput-boolean v3, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->dragging:Z

    .line 358
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v2, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->performClick()Z

    .line 359
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnSlide;

    if-eqz p1, :cond_3

    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    invoke-interface {p1, v0, v2}, Lru/stalker/anomaly/SettingsWidgets$OnSlide;->changed(FZ)V

    .line 360
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->invalidate()V

    return v2

    .line 344
    :cond_4
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 345
    iput-boolean v2, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->dragging:Z

    .line 346
    iget p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    if-le p1, v2, :cond_5

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->step()I

    move-result p1

    goto :goto_0

    :cond_5
    const/4 p1, -0x1

    :goto_0
    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->lastStep:I

    .line 349
    :cond_6
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    .line 350
    iget p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    if-le p1, v2, :cond_7

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->step()I

    move-result p1

    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->lastStep:I

    if-eq p1, v0, :cond_7

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->step()I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->lastStep:I

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->performHapticFeedback(I)Z

    .line 351
    :cond_7
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnSlide;

    if-eqz p1, :cond_8

    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    invoke-interface {p1, v0, v3}, Lru/stalker/anomaly/SettingsWidgets$OnSlide;->changed(FZ)V

    .line 352
    :cond_8
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->invalidate()V

    return v2
.end method

.method public performClick()Z
    .locals 1

    .line 366
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method setListener(Lru/stalker/anomaly/SettingsWidgets$OnSlide;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnSlide;

    return-void
.end method

.method setSteps(I)V
    .locals 0

    .line 298
    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->invalidate()V

    return-void
.end method

.method setValue(F)V
    .locals 1

    .line 303
    iget-boolean v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->dragging:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 304
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    .line 305
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->invalidate()V

    return-void
.end method

.method step()I
    .locals 3

    .line 300
    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->steps:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget v2, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method value()F
    .locals 1

    .line 299
    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SliderView;->t:F

    return v0
.end method
