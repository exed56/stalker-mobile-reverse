.class final Lru/stalker/anomaly/MercPanel$TypeCard;
.super Landroid/view/View;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TypeCard"
.end annotation


# instance fields
.field private final art:Landroid/graphics/Paint;

.field private final cm:Landroid/graphics/ColorMatrix;

.field flash:F

.field final idx:I

.field private final lab:Landroid/text/TextPaint;

.field private final name:Landroid/text/TextPaint;

.field private final price:Landroid/text/TextPaint;

.field selT:F

.field final synthetic this$0:Lru/stalker/anomaly/MercPanel;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;I)V
    .locals 5

    .line 671
    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    .line 672
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 666
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->name:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->price:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->lab:Landroid/text/TextPaint;

    .line 668
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->art:Landroid/graphics/Paint;

    .line 669
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->cm:Landroid/graphics/ColorMatrix;

    .line 673
    iput p3, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->idx:I

    .line 674
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MercPanel$TypeCard;->setClickable(Z)V

    .line 675
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41700000    # 15.0f

    .line 676
    invoke-static {p1, p3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0x161d13

    .line 677
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    const p3, 0x3d75c28f    # 0.06f

    .line 678
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 679
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41600000    # 14.0f

    .line 680
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x1361a2

    .line 681
    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 682
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41180000    # 9.5f

    .line 683
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x474f66

    .line 684
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method

.method private bars(Landroid/graphics/Canvas;Ljava/lang/String;IFFF)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p4

    .line 767
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x42780000    # 62.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ef5c28f    # 0.48f

    mul-float v3, v3, p6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 768
    invoke-static/range {p2 .. p2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v4

    int-to-float v4, v4

    add-float v4, p5, v4

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->lab:Landroid/text/TextPaint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v3, v1, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 769
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v4, p6, v2

    const/high16 v5, 0x40800000    # 4.0f

    mul-float v7, v3, v5

    sub-float/2addr v4, v7

    const/high16 v12, 0x40a00000    # 5.0f

    div-float/2addr v4, v12

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    const/4 v7, 0x0

    move v13, v7

    :goto_0
    int-to-float v7, v13

    cmpg-float v8, v7, v12

    if-gez v8, :cond_1

    add-float v8, v1, v2

    add-float v9, v4, v3

    mul-float/2addr v7, v9

    add-float/2addr v7, v8

    .line 772
    iget-object v8, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v8}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v8

    move/from16 v14, p3

    if-ge v13, v14, :cond_0

    const v9, -0x1361a2

    iget v10, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    const v11, -0x367cb6

    invoke-static {v11, v9, v10}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v9

    goto :goto_1

    :cond_0
    const v9, 0x40ffffff    # 7.9999995f

    :goto_1
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 773
    iget-object v8, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v8, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v8

    int-to-float v8, v8

    add-float v8, p5, v8

    add-float v10, v7, v4

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v9

    int-to-float v9, v9

    add-float v9, p5, v9

    add-float/2addr v9, v5

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v11

    move v15, v10

    move v10, v9

    move v9, v15

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v6, p1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-MercPanel$TypeCard(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 692
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$TypeCard;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 702
    iget v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->idx:I

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgettypes(Lru/stalker/anomaly/MercPanel;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    return-void

    .line 703
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgettypes(Lru/stalker/anomaly/MercPanel;)Ljava/util/List;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->idx:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lru/stalker/anomaly/MercPanel$Type;

    .line 704
    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$TypeCard;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$TypeCard;->getHeight()I

    move-result v2

    int-to-float v11, v2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    .line 705
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v5, v8, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 706
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 707
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 708
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v6

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v6, v2, v2, v9}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 709
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 710
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v4

    const v6, -0xeaedf3

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 711
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 712
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->cm:Landroid/graphics/ColorMatrix;

    iget v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    const v17, 0x3f266666    # 0.65f

    mul-float v6, v6, v17

    const v18, 0x3eb33333    # 0.35f

    add-float v6, v6, v18

    invoke-virtual {v4, v6}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 713
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->art:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->cm:Landroid/graphics/ColorMatrix;

    invoke-direct {v6, v9}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 714
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->art:Landroid/graphics/Paint;

    const v6, 0x3ec28f5c    # 0.38f

    iget v9, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    mul-float/2addr v9, v6

    const v6, 0x3f1eb852    # 0.62f

    add-float/2addr v9, v6

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 715
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$martFor(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/MercPanel$Type;)Landroid/graphics/Bitmap;

    move-result-object v4

    const v6, 0x3e3851ec    # 0.18f

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v4, :cond_1

    .line 717
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float v13, v8, v10

    div-float v14, v11, v12

    .line 718
    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    const v14, 0x3d23d70a    # 0.04f

    iget v15, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    mul-float/2addr v15, v14

    const v14, 0x3f851eb8    # 1.04f

    add-float/2addr v15, v14

    mul-float/2addr v13, v15

    div-float v14, v8, v13

    div-float v13, v11, v13

    sub-float/2addr v10, v14

    div-float/2addr v10, v9

    sub-float/2addr v12, v13

    mul-float/2addr v12, v6

    .line 721
    new-instance v15, Landroid/graphics/Rect;

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v3

    move/from16 v20, v5

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-float/2addr v10, v14

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    add-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-direct {v15, v3, v5, v10, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->art:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v15, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    move/from16 v20, v5

    .line 723
    :goto_0
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    move v4, v9

    new-instance v9, Landroid/graphics/LinearGradient;

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v11

    const v15, -0xdf7f9fc

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    move v13, v11

    move v11, v5

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v11, v13

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 724
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 725
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 726
    iget v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    cmpl-float v3, v3, v20

    const/4 v9, 0x0

    if-lez v3, :cond_2

    .line 727
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetphase(Lru/stalker/anomaly/MercPanel;)F

    move-result v3

    float-to-double v12, v3

    const-wide v14, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v12, v14

    const-wide/high16 v14, 0x4020000000000000L    # 8.0

    mul-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v3, v12

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v3, v10

    add-float/2addr v3, v10

    .line 728
    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v10

    new-instance v12, Landroid/graphics/RadialGradient;

    move-object v13, v10

    div-float v10, v8, v4

    const v14, 0x3f666666    # 0.9f

    mul-float/2addr v14, v11

    const v15, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, v15

    add-float/2addr v3, v6

    iget v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    mul-float/2addr v3, v6

    const v6, -0x267fc9

    invoke-static {v6, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    filled-new-array {v3, v9}, [I

    move-result-object v3

    move v6, v9

    move-object v9, v12

    move v12, v14

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v22, v13

    move-object v13, v3

    move-object/from16 v3, v22

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 730
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {v1, v3, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 731
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_1

    :cond_2
    move v6, v9

    .line 733
    :goto_1
    iget v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->flash:F

    cmpl-float v3, v3, v20

    if-lez v3, :cond_3

    .line 734
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    const v5, 0x3ee66666    # 0.45f

    iget v9, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->flash:F

    mul-float/2addr v9, v5

    const/16 v5, -0x3460

    invoke-static {v5, v9}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 735
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 738
    :cond_3
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v3, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v5, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v12, v5

    .line 739
    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    sget-object v13, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 740
    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    iget-object v13, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v13, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 741
    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    sget-object v13, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 742
    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    const v13, -0x65697c

    iget v14, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    const v15, -0x1361a2

    invoke-static {v13, v15, v14}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v13

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setColor(I)V

    move v13, v6

    .line 743
    :goto_2
    iget v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->idx:I

    const/high16 v14, 0x40800000    # 4.0f

    if-gt v13, v5, :cond_4

    .line 744
    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    mul-int/2addr v5, v13

    int-to-float v5, v5

    add-float/2addr v5, v12

    .line 745
    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v6, v15}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v3

    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4, v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v5

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v9

    move-object/from16 v21, v9

    move v9, v2

    move v2, v3

    move v3, v5

    move v5, v4

    move v4, v6

    move-object/from16 v6, v21

    const/high16 v21, 0x40000000    # 2.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v19, v2

    .line 746
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1, v15}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v1, v1

    add-float v2, v19, v1

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1, v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v1, v1

    add-float v5, v3, v1

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v1, v1

    add-float v4, v19, v1

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v6

    move v1, v5

    move v5, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    move v2, v9

    move/from16 v3, v19

    move/from16 v4, v21

    const/high16 v9, 0x41200000    # 10.0f

    const v15, -0x1361a2

    goto :goto_2

    :cond_4
    move v9, v2

    move/from16 v21, v4

    .line 748
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 749
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x42680000    # 58.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v10, v11, v2

    .line 750
    iget-object v2, v7, Lru/stalker/anomaly/MercPanel$Type;->name:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->name:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v10, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 751
    iget v3, v7, Lru/stalker/anomaly/MercPanel$Type;->aim:I

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v4, v2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    add-float v5, v10, v2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v12, 0x41a00000    # 20.0f

    invoke-static {v2, v12}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v6, v8, v2

    const-string v2, "\u041c\u0415\u0422\u041a\u041e\u0421\u0422\u042c"

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/MercPanel$TypeCard;->bars(Landroid/graphics/Canvas;Ljava/lang/String;IFFF)V

    .line 752
    iget v3, v7, Lru/stalker/anomaly/MercPanel$Type;->hp:I

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v1, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v4, v1

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1, v12}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v1, v1

    add-float v5, v10, v1

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1, v12}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v6, v8, v1

    const-string v2, "\u0416\u0418\u0412\u0423\u0427\u0415\u0421\u0422\u042c"

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/MercPanel$TypeCard;->bars(Landroid/graphics/Canvas;Ljava/lang/String;IFFF)V

    .line 753
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v11, v3

    .line 754
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 755
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v2

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->price:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    const v10, 0x3eb851ec    # 0.36f

    mul-float/2addr v6, v10

    sub-float v6, v3, v6

    invoke-static {v1, v4, v5, v6, v2}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 756
    iget v4, v7, Lru/stalker/anomaly/MercPanel$Type;->price:I

    int-to-long v4, v4

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    mul-float v2, v2, v21

    add-float/2addr v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2, v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->price:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v5, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 757
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 758
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 759
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const v4, 0x3f99999a    # 1.2f

    iget v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    mul-float/2addr v5, v4

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v5, v4

    invoke-static {v3, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 760
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    cmpl-float v4, v3, v20

    if-lez v4, :cond_5

    mul-float v3, v3, v17

    add-float v3, v3, v18

    const v4, -0x1361a2

    invoke-static {v4, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    goto :goto_3

    :cond_5
    const v3, -0xd1d4de

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 761
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-static {v3, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v8, v6

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v11, v4

    invoke-virtual {v2, v3, v5, v8, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 762
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v9, v9, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 763
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$TypeCard;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 697
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 698
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$TypeCard;->animate()Landroid/view/ViewPropertyAnimator;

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

    const-wide/16 v1, 0x46

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0xa0

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method setSel(Z)V
    .locals 3

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 689
    :goto_0
    iget v0, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->selT:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x2

    .line 690
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    .line 691
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 692
    new-instance v0, Lru/stalker/anomaly/MercPanel$TypeCard$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/MercPanel$TypeCard$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/MercPanel$TypeCard;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 693
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
