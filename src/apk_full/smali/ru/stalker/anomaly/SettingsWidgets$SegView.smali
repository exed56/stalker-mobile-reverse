.class final Lru/stalker/anomaly/SettingsWidgets$SegView;
.super Landroid/view/View;
.source "SettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SegView"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private down:I

.field private final edge:Landroid/graphics/Paint;

.field private final k:Landroid/graphics/RectF;

.field private final knob:Landroid/graphics/Paint;

.field private listener:Lru/stalker/anomaly/SettingsWidgets$OnPick;

.field private names:[Ljava/lang/String;

.field private pos:F

.field private final rect:Landroid/graphics/RectF;

.field private sel:I

.field private final sep:Landroid/graphics/Paint;

.field private final track:Landroid/graphics/Paint;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 112
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 101
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    const/4 v0, -0x1

    .line 102
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->sel:I

    const/high16 v1, -0x40800000    # -1.0f

    .line 103
    iput v1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    .line 105
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->track:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->edge:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->knob:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->sep:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    .line 107
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->k:Landroid/graphics/RectF;

    .line 109
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    const v0, -0xeaebf1

    .line 113
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 115
    invoke-static {p1, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, -0xc5c7d4

    .line 116
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, -0xd5d7e1

    .line 117
    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    invoke-static {p1, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 119
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 120
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 121
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$setSelected$0$ru-stalker-anomaly-SettingsWidgets$SegView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 136
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 145
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 146
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v2, v8}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v9

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v4, 0x40200000    # 2.5f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v10

    .line 147
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v11, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 148
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->edge:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v4, v12

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->edge:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v5

    div-float/2addr v5, v12

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 149
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->track:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v9, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 150
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    int-to-float v4, v7

    div-float v13, v2, v4

    move v14, v3

    :goto_0
    const/high16 v2, 0x3f800000    # 1.0f

    if-ge v14, v7, :cond_2

    .line 152
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    int-to-float v4, v14

    mul-float/2addr v4, v13

    add-float/2addr v3, v4

    .line 153
    iget v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    cmpl-float v4, v4, v11

    if-ltz v4, :cond_0

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    mul-float/2addr v5, v13

    add-float/2addr v4, v5

    sub-float v4, v3, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v13

    cmpg-float v4, v4, v5

    if-ltz v4, :cond_1

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget v6, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    add-float/2addr v6, v2

    mul-float/2addr v6, v13

    add-float/2addr v4, v6

    sub-float v2, v3, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v5

    if-gez v2, :cond_0

    goto :goto_1

    .line 154
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v5

    sub-float v5, v4, v6

    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->sep:Landroid/graphics/Paint;

    move v4, v3

    move/from16 v22, v3

    move v3, v2

    move/from16 v2, v22

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_1
    :goto_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 156
    :cond_2
    iget v3, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    cmpl-float v3, v3, v11

    if-ltz v3, :cond_3

    .line 157
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->k:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    mul-float/2addr v5, v13

    add-float/2addr v4, v5

    add-float/2addr v4, v10

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v10

    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget v7, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    add-float/2addr v7, v2

    mul-float/2addr v7, v13

    add-float/2addr v6, v7

    sub-float/2addr v6, v10

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v7, v10

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 158
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->knob:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->k:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->k:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const v20, -0x55a1e0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    const v19, -0x1361a2

    move/from16 v16, v4

    move/from16 v18, v5

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 159
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->k:Landroid/graphics/RectF;

    div-float/2addr v10, v12

    sub-float v4, v9, v10

    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->knob:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 161
    :cond_3
    iget-object v3, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v9, v9, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 162
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    array-length v4, v4

    const/4 v5, 0x4

    if-le v4, v5, :cond_4

    const/high16 v4, 0x41500000    # 13.0f

    goto :goto_2

    :cond_4
    const/high16 v4, 0x41600000    # 14.0f

    :goto_2
    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->sp(Landroid/content/Context;F)F

    move-result v3

    .line 163
    iget-object v4, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v4, 0x0

    .line 164
    :goto_3
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_8

    .line 165
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    int-to-float v6, v4

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v7, v6

    mul-float/2addr v7, v13

    add-float/2addr v5, v7

    .line 166
    iget v7, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    cmpg-float v9, v7, v11

    if-gez v9, :cond_5

    move v6, v11

    goto :goto_4

    :cond_5
    sub-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v6

    sub-float v6, v2, v6

    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 167
    :goto_4
    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    iget v9, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    if-ne v4, v9, :cond_6

    const v9, -0x161d13

    goto :goto_5

    :cond_6
    const v9, -0x4e4440

    :goto_5
    const v10, -0xefe8e4

    invoke-static {v9, v10, v6}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 168
    iget-object v6, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    aget-object v6, v6, v4

    .line 169
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v8}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    sub-float v7, v13, v7

    .line 170
    iget-object v9, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    cmpl-float v10, v9, v7

    if-lez v10, :cond_7

    .line 171
    iget-object v10, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    mul-float/2addr v7, v3

    div-float/2addr v7, v9

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 172
    :cond_7
    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->descent()F

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    add-float/2addr v9, v10

    div-float/2addr v9, v12

    sub-float/2addr v7, v9

    iget-object v9, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v5, v7, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 173
    iget-object v5, v0, Lru/stalker/anomaly/SettingsWidgets$SegView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_8
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 141
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x42100000    # 36.0f

    invoke-static {p2, v0}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 178
    iget-object v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    int-to-float v2, v2

    .line 179
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    int-to-float v0, v0

    div-float/2addr v4, v0

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    .line 180
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-eqz v2, :cond_5

    const/4 v3, -0x1

    const/4 v4, 0x2

    if-eq v2, v1, :cond_3

    if-eq v2, v4, :cond_1

    const/4 v0, 0x3

    if-eq v2, v0, :cond_0

    .line 197
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 195
    :cond_0
    iput v3, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    return v1

    .line 182
    :cond_1
    iget p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    if-eq v0, p1, :cond_2

    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    :cond_2
    return v1

    .line 184
    :cond_3
    iput v3, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    .line 185
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getHeight()I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->getHeight()I

    move-result v2

    mul-int/2addr v2, v4

    int-to-float v2, v2

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_4

    .line 186
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->performClick()Z

    .line 187
    iget p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->sel:I

    if-eq v0, p1, :cond_4

    const/4 p1, 0x4

    .line 188
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SettingsWidgets$SegView;->performHapticFeedback(I)Z

    .line 189
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 190
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnPick;

    if-eqz p1, :cond_4

    invoke-interface {p1, v0}, Lru/stalker/anomaly/SettingsWidgets$OnPick;->picked(I)V

    .line 193
    :cond_4
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    return v1

    .line 181
    :cond_5
    iput v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->down:I

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 200
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method setListener(Lru/stalker/anomaly/SettingsWidgets$OnPick;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->listener:Lru/stalker/anomaly/SettingsWidgets$OnPick;

    return-void
.end method

.method setNames([Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->names:[Ljava/lang/String;

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    return-void
.end method

.method setSelected(IZ)V
    .locals 3

    .line 128
    iget v0, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->sel:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    iget v2, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    cmpl-float v2, v2, v1

    if-ltz v2, :cond_0

    return-void

    .line 130
    :cond_0
    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->sel:I

    .line 131
    iget-object v2, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    if-eqz p2, :cond_3

    if-ltz v0, :cond_3

    if-ltz p1, :cond_3

    .line 132
    iget p2, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    cmpg-float v0, p2, v1

    if-gez v0, :cond_2

    goto :goto_0

    :cond_2
    int-to-float p1, p1

    const/4 v0, 0x2

    .line 133
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xaa

    .line 134
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 135
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 136
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lru/stalker/anomaly/SettingsWidgets$SegView$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/SettingsWidgets$SegView$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SettingsWidgets$SegView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 137
    iget-object p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :cond_3
    :goto_0
    int-to-float p1, p1

    .line 132
    iput p1, p0, Lru/stalker/anomaly/SettingsWidgets$SegView;->pos:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->invalidate()V

    return-void
.end method
