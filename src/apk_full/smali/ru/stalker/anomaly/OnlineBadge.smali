.class final Lru/stalker/anomaly/OnlineBadge;
.super Landroid/view/View;
.source "OnlineBadge.java"


# static fields
.field private static final AMBER:I = -0x267fc9

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0x203615

.field private static final DIM:I = -0x585d72

.field private static final GREEN:I = -0x711f86

.field private static final GREEN_DIM:I = -0xa255b4


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final bg:Landroid/graphics/Paint;

.field private final cap:Landroid/graphics/Paint;

.field private final dot:Landroid/graphics/Paint;

.field private final edge:Landroid/graphics/Paint;

.field private final glow:Landroid/graphics/Paint;

.field private final num:Landroid/graphics/Paint;

.field private playing:I

.field private final rect:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private final sep:Landroid/graphics/Paint;

.field private shown:F

.field private final sub:Landroid/graphics/Paint;

.field private final t0:J

.field private today:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    .line 24
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/OnlineBadge;->COND:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 25
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/OnlineBadge;->COND_REG:Landroid/graphics/Typeface;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 9

    .line 38
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 27
    iput p1, p0, Lru/stalker/anomaly/OnlineBadge;->playing:I

    iput p1, p0, Lru/stalker/anomaly/OnlineBadge;->today:I

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/OnlineBadge;->t0:J

    .line 31
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->bg:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->edge:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/OnlineBadge;->ring:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/OnlineBadge;->dot:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/OnlineBadge;->glow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/OnlineBadge;->num:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/OnlineBadge;->cap:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/OnlineBadge;->sub:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/OnlineBadge;->sep:Landroid/graphics/Paint;

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/OnlineBadge;->rect:Landroid/graphics/RectF;

    .line 39
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 40
    invoke-direct {p0, v0}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v6

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 41
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p1, 0x3fb33333    # 1.4f

    .line 42
    invoke-direct {p0, p1}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 43
    sget-object p1, Lru/stalker/anomaly/OnlineBadge;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v1, -0x203615

    .line 44
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41d00000    # 26.0f

    .line 45
    invoke-direct {p0, v1}, Lru/stalker/anomaly/OnlineBadge;->sp(F)F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 46
    invoke-direct {p0, v1}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v6

    const/high16 v7, -0x34000000    # -3.3554432E7f

    const/4 v8, 0x0

    invoke-virtual {v2, v1, v8, v6, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 47
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x267fc9

    .line 48
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x41380000    # 11.5f

    .line 49
    invoke-direct {p0, p1}, Lru/stalker/anomaly/OnlineBadge;->sp(F)F

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const v1, 0x3e0f5c29    # 0.14f

    .line 50
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 51
    sget-object v1, Lru/stalker/anomaly/OnlineBadge;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v1, -0x585d72

    .line 52
    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    invoke-direct {p0, p1}, Lru/stalker/anomaly/OnlineBadge;->sp(F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const p1, 0x33dfc9eb

    .line 54
    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 55
    invoke-direct {p0, v0}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result p1

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 p1, 0x8

    .line 56
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/OnlineBadge;->setVisibility(I)V

    return-void
.end method

.method private big()I
    .locals 1

    .line 81
    iget v0, p0, Lru/stalker/anomaly/OnlineBadge;->playing:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    iget v0, p0, Lru/stalker/anomaly/OnlineBadge;->today:I

    return v0
.end method

.method private caption()Ljava/lang/String;
    .locals 4

    .line 84
    invoke-direct {p0}, Lru/stalker/anomaly/OnlineBadge;->big()I

    move-result v0

    .line 85
    const-string v1, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    const-string v2, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u041e\u0412"

    const-string v3, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420"

    invoke-static {v0, v3, v1, v2}, Lru/stalker/anomaly/OnlineBadge;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 86
    iget v1, p0, Lru/stalker/anomaly/OnlineBadge;->playing:I

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0412 \u0417\u041e\u041d\u0415"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0417\u0410 \u0421\u0423\u0422\u041a\u0418"

    goto :goto_0
.end method

.method private dp(F)F
    .locals 2

    .line 145
    invoke-virtual {p0}, Lru/stalker/anomaly/OnlineBadge;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method static plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 95
    rem-int/lit8 v0, p0, 0xa

    rem-int/lit8 p0, p0, 0x64

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq p0, v1, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x2

    if-lt v0, p1, :cond_2

    const/4 p1, 0x4

    if-gt v0, p1, :cond_2

    const/16 p1, 0xc

    if-lt p0, p1, :cond_1

    const/16 p1, 0xe

    if-le p0, p1, :cond_2

    :cond_1
    return-object p2

    :cond_2
    return-object p3
.end method

.method private sp(F)F
    .locals 2

    .line 146
    invoke-virtual {p0}, Lru/stalker/anomaly/OnlineBadge;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private subline()Ljava/lang/String;
    .locals 3

    .line 90
    iget v0, p0, Lru/stalker/anomaly/OnlineBadge;->playing:I

    if-lez v0, :cond_1

    iget v0, p0, Lru/stalker/anomaly/OnlineBadge;->today:I

    if-lez v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0438\u0433\u0440\u0430\u044e\u0442 \u0441\u0435\u0439\u0447\u0430\u0441  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0437\u0430 \u0441\u0443\u0442\u043a\u0438"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "\u0438\u0433\u0440\u0430\u044e\u0442 \u0441\u0435\u0439\u0447\u0430\u0441"

    return-object v0

    .line 91
    :cond_1
    const-string v0, "\u0437\u0430\u0445\u043e\u0434\u0438\u043b\u0438 \u0432 \u0417\u043e\u043d\u0443 \u0441\u0435\u0433\u043e\u0434\u043d\u044f"

    return-object v0
.end method


# virtual methods
.method synthetic lambda$set$0$ru-stalker-anomaly-OnlineBadge(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 77
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/OnlineBadge;->shown:F

    invoke-virtual {p0}, Lru/stalker/anomaly/OnlineBadge;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 109
    invoke-virtual {v0}, Lru/stalker/anomaly/OnlineBadge;->getWidth()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/OnlineBadge;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v11, 0x40000000    # 2.0f

    div-float v14, v2, v11

    .line 110
    iget-object v3, v0, Lru/stalker/anomaly/OnlineBadge;->rect:Landroid/graphics/RectF;

    const/high16 v12, 0x3f000000    # 0.5f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v4

    invoke-direct {v0, v12}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v5

    invoke-direct {v0, v12}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v7

    sub-float v7, v6, v7

    invoke-direct {v0, v12}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v8

    sub-float/2addr v2, v8

    invoke-virtual {v3, v4, v5, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 111
    iget-object v2, v0, Lru/stalker/anomaly/OnlineBadge;->bg:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const v9, -0x47f4f4f8

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const v8, -0x1ff2f0f5

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 112
    iget-object v2, v0, Lru/stalker/anomaly/OnlineBadge;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/OnlineBadge;->bg:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v14, v14, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 113
    iget-object v2, v0, Lru/stalker/anomaly/OnlineBadge;->edge:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const v9, 0x33dfc9eb

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v8, -0x668241a6

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 114
    iget-object v2, v0, Lru/stalker/anomaly/OnlineBadge;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/OnlineBadge;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v14, v14, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 117
    invoke-direct {v0, v2}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v13

    .line 118
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/anomaly/OnlineBadge;->t0:J

    sub-long/2addr v2, v4

    const v4, 0x45098000    # 2200.0f

    float-to-long v5, v4

    rem-long/2addr v2, v5

    long-to-float v2, v2

    div-float/2addr v2, v4

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x2

    const/high16 v5, 0x40a00000    # 5.0f

    if-ge v3, v4, :cond_0

    int-to-float v4, v3

    mul-float/2addr v4, v12

    add-float/2addr v4, v2

    const/high16 v6, 0x3f800000    # 1.0f

    rem-float/2addr v4, v6

    .line 121
    invoke-direct {v0, v5}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v5

    const/high16 v7, 0x41700000    # 15.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v7

    mul-float/2addr v7, v4

    add-float/2addr v5, v7

    .line 122
    iget-object v7, v0, Lru/stalker/anomaly/OnlineBadge;->ring:Landroid/graphics/Paint;

    const v8, -0x711f86

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    iget-object v7, v0, Lru/stalker/anomaly/OnlineBadge;->ring:Landroid/graphics/Paint;

    sub-float/2addr v6, v4

    const/high16 v4, 0x43480000    # 200.0f

    mul-float/2addr v4, v6

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 124
    iget-object v4, v0, Lru/stalker/anomaly/OnlineBadge;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 126
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/OnlineBadge;->glow:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/RadialGradient;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v15

    const v17, 0x8ee07a

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, 0x668ee07a

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 127
    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/OnlineBadge;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 128
    iget-object v2, v0, Lru/stalker/anomaly/OnlineBadge;->dot:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/RadialGradient;

    const v3, 0x3f99999a    # 1.2f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v4

    sub-float v16, v13, v4

    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v3

    sub-float v17, v14, v3

    invoke-direct {v0, v5}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v18

    const v20, -0xa255b4

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v19, -0x270038

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v2, 0x40933333    # 4.6f

    .line 129
    invoke-direct {v0, v2}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/OnlineBadge;->dot:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 132
    iget v2, v0, Lru/stalker/anomaly/OnlineBadge;->shown:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42400000    # 48.0f

    .line 133
    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v3

    .line 134
    iget-object v4, v0, Lru/stalker/anomaly/OnlineBadge;->num:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/OnlineBadge;->num:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v11

    sub-float v4, v14, v4

    .line 135
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/OnlineBadge;->num:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 136
    iget-object v4, v0, Lru/stalker/anomaly/OnlineBadge;->num:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v4

    add-float/2addr v2, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x41500000    # 13.0f

    .line 137
    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v4

    sub-float v4, v14, v4

    invoke-direct {v0, v3}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v3

    add-float v5, v14, v3

    iget-object v6, v0, Lru/stalker/anomaly/OnlineBadge;->sep:Landroid/graphics/Paint;

    move v3, v4

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 138
    invoke-direct {v0, v7}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    .line 139
    invoke-direct {v0}, Lru/stalker/anomaly/OnlineBadge;->caption()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v4

    sub-float v4, v14, v4

    iget-object v5, v0, Lru/stalker/anomaly/OnlineBadge;->cap:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 140
    invoke-direct {v0}, Lru/stalker/anomaly/OnlineBadge;->subline()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v4

    add-float/2addr v14, v4

    iget-object v4, v0, Lru/stalker/anomaly/OnlineBadge;->sub:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v14, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 142
    invoke-virtual {v0}, Lru/stalker/anomaly/OnlineBadge;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/OnlineBadge;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_1

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/OnlineBadge;->postInvalidateDelayed(J)V

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 102
    iget-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->cap:Landroid/graphics/Paint;

    invoke-direct {p0}, Lru/stalker/anomaly/OnlineBadge;->caption()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iget-object p2, p0, Lru/stalker/anomaly/OnlineBadge;->sub:Landroid/graphics/Paint;

    invoke-direct {p0}, Lru/stalker/anomaly/OnlineBadge;->subline()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 103
    iget-object p2, p0, Lru/stalker/anomaly/OnlineBadge;->num:Landroid/graphics/Paint;

    invoke-direct {p0}, Lru/stalker/anomaly/OnlineBadge;->big()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "0"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    const/high16 v0, 0x42500000    # 52.0f

    .line 104
    invoke-direct {p0, v0}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result v1

    add-float/2addr v1, p2

    const/high16 p2, 0x41400000    # 12.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result p2

    add-float/2addr v1, p2

    add-float/2addr v1, p1

    const/high16 p1, 0x41900000    # 18.0f

    invoke-direct {p0, p1}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result p1

    add-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 105
    invoke-direct {p0, v0}, Lru/stalker/anomaly/OnlineBadge;->dp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/OnlineBadge;->setMeasuredDimension(II)V

    return-void
.end method

.method set(II)V
    .locals 6

    if-gez p1, :cond_0

    if-gez p2, :cond_0

    return-void

    .line 62
    :cond_0
    iput p1, p0, Lru/stalker/anomaly/OnlineBadge;->playing:I

    .line 63
    iput p2, p0, Lru/stalker/anomaly/OnlineBadge;->today:I

    .line 64
    invoke-direct {p0}, Lru/stalker/anomaly/OnlineBadge;->big()I

    move-result p1

    if-gtz p1, :cond_1

    const/16 p1, 0x8

    .line 65
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/OnlineBadge;->setVisibility(I)V

    return-void

    .line 66
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/OnlineBadge;->getVisibility()I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    move p2, v0

    goto :goto_0

    :cond_2
    move p2, v1

    :goto_0
    const/4 v2, 0x0

    if-eqz p2, :cond_3

    .line 68
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/OnlineBadge;->setAlpha(F)V

    .line 69
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/OnlineBadge;->setVisibility(I)V

    .line 70
    invoke-virtual {p0}, Lru/stalker/anomaly/OnlineBadge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0x190

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 72
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/OnlineBadge;->requestLayout()V

    .line 73
    iget-object v3, p0, Lru/stalker/anomaly/OnlineBadge;->anim:Landroid/animation/ValueAnimator;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_4
    if-eqz p2, :cond_5

    int-to-float v3, p1

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v4

    .line 74
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_1

    :cond_5
    iget v2, p0, Lru/stalker/anomaly/OnlineBadge;->shown:F

    :goto_1
    int-to-float p1, p1

    const/4 v3, 0x2

    new-array v3, v3, [F

    aput v2, v3, v1

    aput p1, v3, v0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->anim:Landroid/animation/ValueAnimator;

    if-eqz p2, :cond_6

    const-wide/16 v0, 0x4b0

    goto :goto_2

    :cond_6
    const-wide/16 v0, 0x384

    .line 75
    :goto_2
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 76
    iget-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const v0, 0x3fcccccd    # 1.6f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 77
    iget-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->anim:Landroid/animation/ValueAnimator;

    new-instance p2, Lru/stalker/anomaly/OnlineBadge$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/OnlineBadge$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/OnlineBadge;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 78
    iget-object p1, p0, Lru/stalker/anomaly/OnlineBadge;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
