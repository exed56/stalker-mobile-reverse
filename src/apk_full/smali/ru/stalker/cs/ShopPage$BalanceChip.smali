.class final Lru/stalker/cs/ShopPage$BalanceChip;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BalanceChip"
.end annotation


# instance fields
.field private shown:J

.field final synthetic this$0:Lru/stalker/cs/ShopPage;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/cs/ShopPage;Landroid/content/Context;)V
    .locals 3

    .line 3090
    iput-object p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    .line 3091
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, -0x1

    .line 3087
    iput-wide v0, p0, Lru/stalker/cs/ShopPage$BalanceChip;->shown:J

    .line 3088
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->tp:Landroid/text/TextPaint;

    .line 3092
    invoke-virtual {p0, v0}, Lru/stalker/cs/ShopPage$BalanceChip;->setClickable(Z)V

    .line 3093
    sget-object v0, Lru/stalker/cs/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41980000    # 19.0f

    .line 3094
    invoke-static {p1, v0}, Lru/stalker/cs/ShopPage;->-$$Nest$msp(Lru/stalker/cs/ShopPage;F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    const v0, -0xc183a

    .line 3095
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 3096
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 3097
    invoke-static {p1, v0}, Lru/stalker/cs/ShopPage;->-$$Nest$mpx(Lru/stalker/cs/ShopPage;F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lru/stalker/cs/ShopPage;->-$$Nest$mpx(Lru/stalker/cs/ShopPage;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, -0x40000000    # -2.0f

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, p1, v1}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    return-void
.end method

.method private label()Ljava/lang/String;
    .locals 4

    .line 3120
    iget-wide v0, p0, Lru/stalker/cs/ShopPage$BalanceChip;->shown:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    const-string v0, "\u041f\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u044c"

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lru/stalker/cs/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method animateTo(JJ)V
    .locals 8

    const/4 v0, 0x2

    .line 3108
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    .line 3109
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3110
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3111
    new-instance v2, Lru/stalker/cs/ShopPage$BalanceChip$$ExternalSyntheticLambda0;

    move-object v3, p0

    move-wide v4, p1

    move-wide v6, p3

    invoke-direct/range {v2 .. v7}, Lru/stalker/cs/ShopPage$BalanceChip$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/ShopPage$BalanceChip;JJ)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3115
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 3116
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const p2, 0x3f8a3d71    # 1.08f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0x78

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lru/stalker/cs/ShopPage$BalanceChip$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lru/stalker/cs/ShopPage$BalanceChip$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cs/ShopPage$BalanceChip;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3117
    iget-object p1, v3, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/MercPanel;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, v3, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/MercPanel;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/cs/MercPanel;->balanceUpdated()V

    :cond_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method synthetic lambda$animateTo$0$ru-stalker-cs-ShopPage$BalanceChip(JJLandroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    long-to-float v0, p1

    sub-long/2addr p3, p1

    long-to-float p1, p3

    .line 3112
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long p1, p1

    iput-wide p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->shown:J

    .line 3113
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->invalidate()V

    return-void
.end method

.method synthetic lambda$animateTo$1$ru-stalker-cs-ShopPage$BalanceChip()V
    .locals 3

    .line 3116
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 3132
    iget-object v0, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$mfresh(Lru/stalker/cs/ShopPage;)V

    .line 3133
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v7, v1, v2

    .line 3134
    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v2}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetrf(Lru/stalker/cs/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3135
    sget-object v3, Lru/stalker/cs/ShopHome;->BALANCE:Lru/stalker/cs/ShopHome$Frame;

    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v2}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetctx(Lru/stalker/cs/ShopPage;)Landroid/content/Context;

    move-result-object v4

    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v2}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetrf(Lru/stalker/cs/ShopPage;)Landroid/graphics/RectF;

    move-result-object v6

    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v2}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/cs/ShopPage;)Landroid/graphics/Paint;

    move-result-object v8

    move-object v5, p1

    invoke-virtual/range {v3 .. v8}, Lru/stalker/cs/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 3136
    sget-object p1, Lru/stalker/cs/ShopHome;->BALANCE:Lru/stalker/cs/ShopHome$Frame;

    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v2}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetctx(Lru/stalker/cs/ShopPage;)Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v7, v3}, Lru/stalker/cs/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result p1

    sget-object v2, Lru/stalker/cs/ShopHome;->BALANCE:Lru/stalker/cs/ShopHome$Frame;

    iget-object v3, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v3}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetctx(Lru/stalker/cs/ShopPage;)Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v2, v3, v7, v4}, Lru/stalker/cs/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v2

    .line 3137
    invoke-direct {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->label()Ljava/lang/String;

    move-result-object v3

    add-float/2addr p1, v0

    sub-float/2addr p1, v2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    div-float/2addr v1, v0

    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    iget-object v4, p0, Lru/stalker/cs/ShopPage$BalanceChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    add-float/2addr v2, v4

    div-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v0, p0, Lru/stalker/cs/ShopPage$BalanceChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v3, p1, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3138
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->isPressed()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3139
    iget-object p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/cs/ShopPage;)Landroid/graphics/Paint;

    move-result-object p1

    const v0, 0x2660c5f7

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 3140
    iget-object p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetrf(Lru/stalker/cs/ShopPage;)Landroid/graphics/RectF;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/cs/ShopPage;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 3124
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p2, p1

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p2, v0

    .line 3126
    sget-object v0, Lru/stalker/cs/ShopHome;->BALANCE:Lru/stalker/cs/ShopHome$Frame;

    iget-object v1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetctx(Lru/stalker/cs/ShopPage;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p2, v2}, Lru/stalker/cs/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v0

    sget-object v1, Lru/stalker/cs/ShopHome;->BALANCE:Lru/stalker/cs/ShopHome$Frame;

    iget-object v2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v2}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetctx(Lru/stalker/cs/ShopPage;)Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v1, v2, p2, v3}, Lru/stalker/cs/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result p2

    add-float/2addr v0, p2

    .line 3127
    iget-object p2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->tp:Landroid/text/TextPaint;

    iget-wide v1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->shown:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gez v3, :cond_0

    const-string v1, "\u041f\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u044c"

    goto :goto_0

    :cond_0
    const-wide/32 v3, 0x1869f

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Lru/stalker/cs/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {p2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p2

    add-float/2addr v0, p2

    iget-object p2, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p2, v1}, Lru/stalker/cs/ShopPage;->-$$Nest$mpx(Lru/stalker/cs/ShopPage;F)I

    move-result p2

    int-to-float p2, p2

    add-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 3128
    invoke-virtual {p0, p2, p1}, Lru/stalker/cs/ShopPage$BalanceChip;->setMeasuredDimension(II)V

    return-void
.end method

.method set(J)V
    .locals 0

    .line 3101
    iput-wide p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->shown:J

    .line 3102
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->requestLayout()V

    .line 3103
    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->invalidate()V

    .line 3104
    iget-object p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/MercPanel;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/cs/ShopPage$BalanceChip;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/MercPanel;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/cs/MercPanel;->balanceUpdated()V

    :cond_0
    return-void
.end method

.method public setPressed(Z)V
    .locals 0

    .line 3144
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p0}, Lru/stalker/cs/ShopPage$BalanceChip;->invalidate()V

    return-void
.end method
