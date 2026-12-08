.class final Lru/stalker/anomaly/CopWidgets$ChannelBadge;
.super Landroid/view/View;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ChannelBadge"
.end annotation


# instance fields
.field private final body:Landroid/graphics/Paint;

.field private final born:J

.field private final edge:Landroid/graphics/Paint;

.field private final icon:Landroid/graphics/drawable/Drawable;

.field private line1:Ljava/lang/String;

.field private line2:Ljava/lang/String;

.field private press:F

.field private final r:Landroid/graphics/RectF;

.field private final shape:Landroid/graphics/Path;

.field private final shine:Landroid/graphics/Paint;

.field private final sub:Landroid/graphics/Paint;

.field private final title:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 765
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 748
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->body:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->edge:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->title:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->sub:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shine:Landroid/graphics/Paint;

    .line 750
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    .line 751
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    .line 752
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->born:J

    .line 766
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line1:Ljava/lang/String;

    .line 767
    iput-object p3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line2:Ljava/lang/String;

    .line 768
    iput-object p4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->icon:Landroid/graphics/drawable/Drawable;

    .line 769
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41780000    # 15.5f

    .line 770
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    const p2, 0x3e0f5c29    # 0.14f

    .line 771
    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/16 p2, -0x3e71

    .line 772
    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 773
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p3

    const/high16 p4, -0x34000000    # -3.3554432E7f

    const/4 v4, 0x0

    invoke-virtual {v2, p2, v4, p3, p4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 774
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41300000    # 11.0f

    .line 775
    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const p1, 0x3d4ccccd    # 0.05f

    .line 776
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const p1, -0x4f092701

    .line 777
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 778
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 779
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->setClickable(Z)V

    .line 780
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->setFocusable(Z)V

    return-void
.end method

.method private animatePress(F)V
    .locals 3

    .line 798
    iget v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->press:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 799
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->press:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_0

    const-wide/16 v1, 0x50

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x118

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 800
    new-instance p1, Lru/stalker/anomaly/CopWidgets$ChannelBadge$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CopWidgets$ChannelBadge;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 806
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$ChannelBadge(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 801
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->press:F

    const v0, 0x3cf5c28f    # 0.03f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    .line 802
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->setScaleX(F)V

    const p1, 0x3d4ccccd    # 0.05f

    .line 803
    iget v1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->press:F

    mul-float/2addr v1, p1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->setScaleY(F)V

    .line 804
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 828
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    .line 829
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->getHeight()I

    move-result v2

    .line 830
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->born:J

    sub-long/2addr v3, v5

    long-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    .line 831
    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object v5, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->body:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 832
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 833
    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const v4, 0x3fd9999a    # 1.7f

    add-float/2addr v3, v4

    const v4, 0x40933333    # 4.6f

    rem-float/2addr v3, v4

    const v4, 0x3f99999a    # 1.2f

    div-float/2addr v3, v4

    cmpg-float v1, v3, v1

    if-gez v1, :cond_0

    neg-int v1, v0

    int-to-float v1, v1

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v4

    int-to-float v0, v0

    mul-float/2addr v3, v0

    const v0, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    .line 837
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shine:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    int-to-float v4, v2

    move v5, v4

    sub-float v4, v1, v5

    add-float v6, v1, v5

    const v1, 0x402aabee

    const v5, 0x2aabee

    filled-new-array {v5, v1, v5}, [I

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 838
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shine:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 840
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 841
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->edge:Landroid/graphics/Paint;

    const v1, -0x401701

    iget v3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->press:F

    const v4, -0xd55412

    invoke-static {v4, v1, v3}, Lru/stalker/anomaly/CopWidgets;->mix(IIF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 842
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 843
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    int-to-float v0, v2

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, v0

    .line 844
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 845
    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v4

    add-float/2addr v3, v0

    int-to-float v0, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    sub-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int v3, v2, v1

    int-to-float v3, v3

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 846
    iget-object v4, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->icon:Landroid/graphics/drawable/Drawable;

    add-int v5, v0, v1

    add-int/2addr v1, v3

    invoke-virtual {v4, v0, v3, v5, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 847
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 849
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    int-to-float v1, v2

    const v2, 0x3f8f5c29    # 1.12f

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 850
    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line1:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v1, v3

    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->title:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 851
    iget-object v2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line2:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->sub:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    const/high16 v4, 0x3fa00000    # 1.25f

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    iget-object v3, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->sub:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-wide/16 v0, 0x21

    .line 852
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->postInvalidateDelayed(J)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 785
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    .line 786
    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->title:Landroid/graphics/Paint;

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line1:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->sub:Landroid/graphics/Paint;

    iget-object v1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/high16 v0, 0x42500000    # 52.0f

    mul-float/2addr v0, p1

    add-float/2addr v0, p2

    const/high16 p2, 0x41a00000    # 20.0f

    mul-float/2addr p2, p1

    add-float/2addr v0, p2

    .line 787
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/high16 v0, 0x42300000    # 44.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    .line 811
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p3

    int-to-float p2, p2

    const p4, 0x3e99999a    # 0.3f

    mul-float/2addr p4, p2

    .line 813
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p3

    int-to-float p1, p1

    sub-float/2addr p1, v1

    sub-float/2addr p2, v1

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 814
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 815
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p4

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 816
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 817
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, p4

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 818
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr p2, p4

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 819
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 820
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, p4

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 821
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->shape:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 822
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->body:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->r:Landroid/graphics/RectF;

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    const p2, -0x1ff5ede6

    const p4, -0x1ffaf7f4    # -3.83437E19f

    const v1, -0x1fedddd0

    filled-new-array {v1, p2, p4}, [I

    move-result-object v5

    const/4 p2, 0x3

    new-array v6, p2, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 823
    iget-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->edge:Landroid/graphics/Paint;

    const p2, 0x3fa66666    # 1.3f

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 792
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->animatePress(F)V

    goto :goto_0

    .line 793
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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->animatePress(F)V

    .line 794
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setLines(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 758
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line1:Ljava/lang/String;

    .line 759
    iput-object p2, p0, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->line2:Ljava/lang/String;

    .line 760
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->requestLayout()V

    .line 761
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->invalidate()V

    return-void
.end method
