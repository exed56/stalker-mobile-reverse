.class final Lru/stalker/anomaly/SocialViews$Plate;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plate"
.end annotation


# static fields
.field static final AMBER_SPEC:[I

.field static final STEEL_SPEC:[I


# instance fields
.field final amber:Z

.field busy:Z

.field private final p:Landroid/graphics/Paint;

.field private press:F

.field private final r:Landroid/graphics/RectF;

.field text:Ljava/lang/String;

.field textDp:F

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f0100c8

    const/16 v1, 0xf0

    const/16 v2, 0x46

    .line 514
    filled-new-array {v0, v1, v2, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialViews$Plate;->AMBER_SPEC:[I

    const v0, 0x7f0100c7

    const/16 v1, 0xb4

    .line 515
    filled-new-array {v0, v1, v2, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialViews$Plate;->STEEL_SPEC:[I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    .line 526
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x41700000    # 15.0f

    .line 519
    iput p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->textDp:F

    .line 521
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    .line 522
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    .line 523
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->r:Landroid/graphics/RectF;

    .line 527
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$Plate;->text:Ljava/lang/String;

    .line 528
    iput-boolean p3, p0, Lru/stalker/anomaly/SocialViews$Plate;->amber:Z

    .line 529
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SocialViews$Plate;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 545
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 546
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 547
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 548
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 549
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 550
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 551
    iget-boolean v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->amber:Z

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    .line 552
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->r:Landroid/graphics/RectF;

    sub-float v4, v0, v2

    sub-float v5, v1, v2

    invoke-virtual {v3, v2, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 553
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$Plate;->r:Landroid/graphics/RectF;

    iget-boolean v8, p0, Lru/stalker/anomaly/SocialViews$Plate;->amber:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->isEnabled()Z

    move-result v9

    iget v10, p0, Lru/stalker/anomaly/SocialViews$Plate;->press:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v12, v2, Landroid/util/DisplayMetrics;->density:F

    const-string v11, "anomaly"

    move-object v4, p1

    invoke-static/range {v4 .. v12}, Lru/stalker/hub/Skin;->drawPlate(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZFLjava/lang/String;F)V

    .line 554
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->p:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 555
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 556
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->textDp:F

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 557
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 558
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 559
    iget-boolean p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->busy:Z

    if-eqz p1, :cond_1

    const-string p1, "\u2026"

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->text:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 560
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    sub-float v2, v0, v2

    .line 561
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpl-float v3, v3, v2

    if-lez v3, :cond_2

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    mul-float/2addr v5, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v5, v2

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 562
    :cond_2
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    const v3, 0x3e0f5c29    # 0.14f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 563
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    iget-boolean v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->amber:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->isEnabled()Z

    move-result v5

    const-string v6, "anomaly"

    invoke-static {v6, v3, v5}, Lru/stalker/hub/Skin;->buttonText(Ljava/lang/String;ZZ)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    div-float/2addr v1, v2

    .line 564
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->descent()F

    move-result v3

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v3, v5

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Plate;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 5

    .line 538
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 539
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f75c28f    # 0.96f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    const-wide/16 v3, 0x3c

    goto :goto_2

    :cond_2
    const-wide/16 v3, 0xb4

    :goto_2
    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    .line 540
    :goto_3
    iput v2, p0, Lru/stalker/anomaly/SocialViews$Plate;->press:F

    .line 541
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->invalidate()V

    return-void
.end method

.method setText(Ljava/lang/String;)V
    .locals 0

    .line 533
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Plate;->text:Ljava/lang/String;

    .line 534
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$Plate;->invalidate()V

    return-void
.end method
