.class final Lru/stalker/anomaly/CsHome$GlowLink;
.super Landroid/widget/TextView;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GlowLink"
.end annotation


# instance fields
.field private final add:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private sel:F


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 1133
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1128
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GlowLink;->add:Landroid/graphics/Paint;

    .line 1129
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/CsHome$GlowLink;->r:Landroid/graphics/RectF;

    .line 1134
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowLink;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 1135
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowLink;->setAllCaps(Z)V

    .line 1136
    sget-object v2, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 1137
    invoke-virtual {p0, v1, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setTextSize(IF)V

    const v2, 0x3e0f5c29    # 0.14f

    .line 1138
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setLetterSpacing(F)V

    const v2, -0x514844

    .line 1139
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setTextColor(I)V

    const/16 v2, 0x11

    .line 1140
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setGravity(I)V

    const/4 v2, 0x0

    .line 1141
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setIncludeFontPadding(Z)V

    .line 1142
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/CsHome$GlowLink;->setClickable(Z)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 1143
    invoke-static {p1, p2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    const/high16 v2, -0x10000000

    const/4 v3, 0x0

    invoke-virtual {p0, p2, v3, p1, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->setShadowLayer(FFFI)V

    .line 1144
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 p1, 0x0

    .line 1145
    invoke-virtual {p0, v1, p1}, Lru/stalker/anomaly/CsHome$GlowLink;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private animateSel(FJ)V
    .locals 3

    .line 1156
    iget v0, p0, Lru/stalker/anomaly/CsHome$GlowLink;->sel:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 1157
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1158
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1159
    new-instance p2, Lru/stalker/anomaly/CsHome$GlowLink$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/CsHome$GlowLink$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/CsHome$GlowLink;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1165
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$animateSel$0$ru-stalker-anomaly-CsHome$GlowLink(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 1160
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/CsHome$GlowLink;->sel:F

    const v0, -0x514844

    const v1, -0x81601

    .line 1161
    invoke-static {v0, v1, p1}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result p1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CsHome$GlowLink;->setTextColor(I)V

    .line 1162
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowLink;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x41000000    # 8.0f

    iget v1, p0, Lru/stalker/anomaly/CsHome$GlowLink;->sel:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr v1, v0

    invoke-static {p1, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    const v0, -0x221f83d6

    iget v1, p0, Lru/stalker/anomaly/CsHome$GlowLink;->sel:F

    const/high16 v2, -0x10000000

    invoke-static {v2, v0, v1}, Lru/stalker/anomaly/CsHome;->mix(IIF)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v1, v0}, Lru/stalker/anomaly/CsHome$GlowLink;->setShadowLayer(FFFI)V

    .line 1163
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowLink;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 1170
    iget v0, p0, Lru/stalker/anomaly/CsHome$GlowLink;->sel:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 1171
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowLink;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CsHome;->sel(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1172
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowLink;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GlowLink;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f933333    # 1.15f

    mul-float/2addr v3, v1

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1173
    iget-object v5, p0, Lru/stalker/anomaly/CsHome$GlowLink;->r:Landroid/graphics/RectF;

    sub-float v6, v1, v3

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    div-float/2addr v2, v7

    div-float/2addr v4, v7

    sub-float v8, v2, v4

    add-float/2addr v1, v3

    div-float/2addr v1, v7

    add-float/2addr v2, v4

    invoke-virtual {v5, v6, v8, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1174
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$GlowLink;->add:Landroid/graphics/Paint;

    const/high16 v2, 0x43660000    # 230.0f

    iget v3, p0, Lru/stalker/anomaly/CsHome$GlowLink;->sel:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1175
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$GlowLink;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/CsHome$GlowLink;->add:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1177
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1150
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    const-wide/16 v1, 0x6e

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->animateSel(FJ)V

    goto :goto_0

    .line 1151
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

    const-wide/16 v1, 0x208

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/anomaly/CsHome$GlowLink;->animateSel(FJ)V

    .line 1152
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
