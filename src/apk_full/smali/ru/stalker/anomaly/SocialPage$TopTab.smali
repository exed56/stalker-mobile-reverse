.class final Lru/stalker/anomaly/SocialPage$TopTab;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TopTab"
.end annotation


# instance fields
.field final icon:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field sel:Z

.field private selT:F

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final title:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 6582
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    .line 6583
    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 6578
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    .line 6579
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    .line 6580
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->r:Landroid/graphics/RectF;

    .line 6584
    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$TopTab;->title:Ljava/lang/String;

    .line 6585
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object p1

    if-eqz p2, :cond_0

    const p2, 0x7f0102dc

    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1, p3}, Lru/stalker/anomaly/SocialArt;->stat(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->icon:Landroid/graphics/Bitmap;

    .line 6586
    iput-boolean p4, p0, Lru/stalker/anomaly/SocialPage$TopTab;->sel:Z

    if-eqz p4, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 6587
    :goto_1
    iput p1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    .line 6588
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SocialPage$TopTab;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-SocialPage$TopTab(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 6596
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$TopTab;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 6601
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$TopTab;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$TopTab;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 6602
    iget v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    const v9, -0x1776c4

    if-lez v1, :cond_0

    .line 6603
    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const/high16 v2, 0x42800000    # 64.0f

    iget v4, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xf08934

    or-int v6, v2, v4

    const v7, 0xe8893c

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    move v4, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 6604
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move v3, v4

    move v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v6, v4

    .line 6605
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 6606
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 6607
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    iget v2, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 6608
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v2, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v3, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    sub-float v4, v6, v0

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 6609
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_0

    :cond_0
    move v6, v0

    .line 6611
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    .line 6612
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$TopTab;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v6, v5

    div-float v7, v1, v5

    sub-float v8, v6, v7

    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v10, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v1

    add-float/2addr v7, v6

    invoke-virtual {v2, v3, v8, v4, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 6613
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 6614
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->icon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$TopTab;->r:Landroid/graphics/RectF;

    const v3, -0x70758a

    iget v4, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    invoke-static {v3, v9, v4}, Lru/stalker/anomaly/SocialPage;->mix(IIF)I

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$TopTab;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v2, v3, v4}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 6615
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 6616
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 6617
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    const v2, -0x1c2c14

    iget v3, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    const v4, -0x595d72

    invoke-static {v4, v2, v3}, Lru/stalker/anomaly/SocialPage;->mix(IIF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 6618
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->title:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$TopTab;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x42180000    # 38.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->descent()F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v3, v5

    sub-float/2addr v6, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$TopTab;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v2, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method setSel(Z)V
    .locals 3

    .line 6592
    iget-boolean v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->sel:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 6593
    :cond_0
    iput-boolean p1, p0, Lru/stalker/anomaly/SocialPage$TopTab;->sel:Z

    .line 6594
    iget v0, p0, Lru/stalker/anomaly/SocialPage$TopTab;->selT:F

    if-eqz p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    .line 6595
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 6596
    new-instance v0, Lru/stalker/anomaly/SocialPage$TopTab$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/SocialPage$TopTab$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialPage$TopTab;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 6597
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
