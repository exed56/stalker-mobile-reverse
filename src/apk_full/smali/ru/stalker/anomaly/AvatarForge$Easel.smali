.class final Lru/stalker/anomaly/AvatarForge$Easel;
.super Landroid/view/View;
.source "AvatarForge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/AvatarForge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Easel"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field portrait:I

.field private revealed:J

.field private started:J

.field final synthetic this$0:Lru/stalker/anomaly/AvatarForge;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/AvatarForge;Landroid/content/Context;)V
    .locals 0

    .line 628
    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    .line 629
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 625
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$Easel;->p:Landroid/graphics/Paint;

    .line 626
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    .line 630
    sget-object p2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 631
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 639
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$Easel;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$Easel;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3f75c28f    # 0.96f

    mul-float/2addr v4, v5

    .line 640
    new-instance v7, Landroid/graphics/RectF;

    sub-float v5, v2, v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float v8, v3, v4

    div-float/2addr v8, v6

    add-float/2addr v2, v4

    div-float/2addr v2, v6

    add-float/2addr v3, v4

    div-float/2addr v3, v6

    invoke-direct {v7, v5, v8, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 641
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const-wide/16 v2, 0xfa0

    .line 642
    rem-long v2, v8, v2

    long-to-float v2, v2

    const/high16 v3, 0x457a0000    # 4000.0f

    div-float/2addr v2, v3

    .line 644
    new-instance v3, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v3, v5}, Landroid/graphics/Paint;-><init>(I)V

    float-to-double v5, v2

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v5, v10

    .line 645
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v10

    add-double/2addr v5, v10

    double-to-float v2, v5

    .line 646
    iget-wide v5, v0, Lru/stalker/anomaly/AvatarForge$Easel;->started:J

    const-wide/16 v10, 0x0

    cmp-long v5, v5, v10

    if-lez v5, :cond_0

    const v5, 0xffb347

    goto :goto_0

    :cond_0
    const v5, 0xf2c14e

    .line 647
    :goto_0
    new-instance v12, Landroid/graphics/RadialGradient;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    const/high16 v6, 0x3f400000    # 0.75f

    mul-float v15, v4, v6

    move-wide/from16 v19, v10

    iget-wide v10, v0, Lru/stalker/anomaly/AvatarForge$Easel;->started:J

    cmp-long v10, v10, v19

    if-lez v10, :cond_1

    const/16 v10, 0x50

    goto :goto_1

    :cond_1
    const/16 v10, 0x1e

    :goto_1
    int-to-float v10, v10

    mul-float/2addr v10, v2

    const/high16 v11, 0x42700000    # 60.0f

    add-float/2addr v10, v11

    float-to-int v10, v10

    shl-int/lit8 v10, v10, 0x18

    or-int v16, v10, v5

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 648
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    invoke-virtual {v1, v5, v10, v15, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, v3

    .line 650
    new-instance v10, Landroid/graphics/RectF;

    iget v3, v7, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v4

    iget v5, v7, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    iget v11, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v11, v4

    iget v12, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v12, v4

    invoke-direct {v10, v3, v5, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 651
    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->p:Landroid/graphics/Paint;

    const v4, -0xf2f5f9

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 652
    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 653
    iget-wide v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->started:J

    cmp-long v5, v3, v19

    const v14, -0xe1931

    if-lez v5, :cond_3

    sub-long v2, v8, v3

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v15, v2, v3

    .line 656
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v3, 0x0

    :goto_2
    const/4 v4, 0x5

    if-ge v3, v4, :cond_2

    .line 658
    iget v4, v10, Landroid/graphics/RectF;->left:F

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v6

    const v16, 0x3f333333    # 0.7f

    mul-float v16, v16, v15

    const v17, 0x3eb33333    # 0.35f

    int-to-float v5, v3

    const v18, 0x3fa66666    # 1.3f

    mul-float v18, v18, v5

    const-wide/16 v21, 0x384

    add-float v11, v16, v18

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float v11, v11, v17

    const/high16 v12, 0x3f000000    # 0.5f

    add-float/2addr v11, v12

    mul-float/2addr v6, v11

    add-float v24, v4, v6

    .line 659
    iget v4, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float v11, v15, v12

    const v16, 0x40066666    # 2.1f

    mul-float v5, v5, v16

    add-float/2addr v11, v5

    move/from16 v16, v12

    const/high16 v5, 0x3f800000    # 1.0f

    float-to-double v12, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float v11, v11, v17

    add-float v11, v11, v16

    mul-float/2addr v6, v11

    add-float v25, v4, v6

    .line 660
    new-instance v23, Landroid/graphics/RadialGradient;

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v6, 0x3ee66666    # 0.45f

    mul-float v26, v4, v6

    const/16 v28, 0x0

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v27, 0x40ff9a47

    invoke-direct/range {v23 .. v29}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v23

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 661
    invoke-virtual {v1, v10, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    const/high16 v5, 0x3f800000    # 1.0f

    const v17, 0x3eb33333    # 0.35f

    const-wide/16 v21, 0x384

    .line 663
    iget v2, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float v4, v15, v17

    rem-float/2addr v4, v5

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 664
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 665
    new-instance v23, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v25, v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v3

    int-to-float v3, v3

    add-float v27, v2, v3

    const v29, -0x55004986

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v24, 0x0

    const/16 v26, 0x0

    const v28, 0xffb67a

    invoke-direct/range {v23 .. v30}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v23

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v3, v2

    .line 666
    iget v2, v10, Landroid/graphics/RectF;->left:F

    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v5, v4}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v3, v4

    move v5, v3

    move v3, v4

    iget v4, v10, Landroid/graphics/RectF;->right:F

    iget-object v12, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v12, v11}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v5, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 667
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 668
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v3}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F

    move-result v3

    const/high16 v4, 0x41700000    # 15.0f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 669
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v4, v11}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    const-string v5, "\u041d\u0415\u0419\u0420\u041e\u0421\u0415\u0422\u042c \u0420\u0418\u0421\u0423\u0415\u0422"

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 670
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    const/16 v3, -0x4cb9

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 671
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v3}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    float-to-int v2, v15

    .line 672
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0441"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :cond_3
    const/high16 v5, 0x3f800000    # 1.0f

    const-wide/16 v21, 0x384

    .line 673
    iget v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->portrait:I

    const v4, 0x3e99999a    # 0.3f

    if-lez v3, :cond_5

    .line 674
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$Easel;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->portrait:I

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 675
    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v10, v4, v3}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 676
    :cond_4
    iget-wide v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->revealed:J

    cmp-long v4, v2, v19

    if-lez v4, :cond_7

    sub-long v11, v8, v2

    cmp-long v4, v11, v21

    if-gez v4, :cond_7

    sub-long v2, v8, v2

    long-to-float v2, v2

    const/high16 v3, 0x44610000    # 900.0f

    div-float/2addr v2, v3

    sub-float v13, v5, v2

    .line 678
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/high16 v3, 0x43660000    # 230.0f

    mul-float/2addr v13, v3

    float-to-int v3, v13

    shl-int/lit8 v3, v3, 0x18

    const v4, 0xfff3d6

    or-int/2addr v3, v4

    .line 679
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 680
    invoke-virtual {v1, v10, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 684
    :cond_5
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$Easel;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v5, 0x3

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 686
    new-instance v5, Landroid/graphics/Paint;

    const/4 v11, 0x2

    invoke-direct {v5, v11}, Landroid/graphics/Paint;-><init>(I)V

    .line 687
    new-instance v11, Landroid/graphics/ColorMatrix;

    invoke-direct {v11}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v12, 0x0

    .line 688
    invoke-virtual {v11, v12}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 689
    new-instance v12, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v12, v11}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/high16 v11, 0x41c80000    # 25.0f

    mul-float/2addr v2, v11

    const/high16 v11, 0x42340000    # 45.0f

    add-float/2addr v2, v11

    float-to-int v2, v2

    .line 690
    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 691
    invoke-static {v1, v3, v10, v4, v5}, Lru/stalker/anomaly/LiveArt;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 693
    :cond_6
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 694
    new-instance v23, Landroid/graphics/RadialGradient;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v24

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v25

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float v26, v3, v6

    const v28, -0x11f2f5f9

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v27, 0x0

    invoke-direct/range {v23 .. v29}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v23

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 695
    invoke-virtual {v1, v10, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 696
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 697
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v3}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 698
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget v3, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    const-string v6, "\u0417\u0434\u0435\u0441\u044c \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f"

    invoke-virtual {v1, v6, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 699
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget v3, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$Easel;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$Easel;->tp:Landroid/text/TextPaint;

    const-string v5, "\u0442\u0432\u043e\u0439 \u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 701
    :cond_7
    :goto_3
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 702
    new-instance v11, Landroid/graphics/LinearGradient;

    iget v13, v10, Landroid/graphics/RectF;->top:F

    iget v15, v10, Landroid/graphics/RectF;->bottom:F

    const/high16 v17, 0x55000000

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 703
    invoke-virtual {v1, v10, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 704
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$Easel;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "frame_gold"

    invoke-static {v2, v3}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_8

    const/4 v3, 0x0

    .line 705
    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$Easel;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v7, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 706
    :cond_8
    iget-wide v1, v0, Lru/stalker/anomaly/AvatarForge$Easel;->started:J

    cmp-long v1, v1, v19

    if-gtz v1, :cond_b

    iget-wide v1, v0, Lru/stalker/anomaly/AvatarForge$Easel;->revealed:J

    cmp-long v3, v1, v19

    if-lez v3, :cond_9

    sub-long/2addr v8, v1

    cmp-long v1, v8, v21

    if-gez v1, :cond_9

    goto :goto_4

    .line 707
    :cond_9
    iget v1, v0, Lru/stalker/anomaly/AvatarForge$Easel;->portrait:I

    if-nez v1, :cond_a

    const-wide/16 v1, 0x42

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/AvatarForge$Easel;->postInvalidateDelayed(J)V

    :cond_a
    return-void

    :cond_b
    :goto_4
    const-wide/16 v1, 0x21

    .line 706
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/AvatarForge$Easel;->postInvalidateDelayed(J)V

    return-void
.end method

.method reveal()V
    .locals 2

    .line 636
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/AvatarForge$Easel;->revealed:J

    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge$Easel;->invalidate()V

    return-void
.end method

.method start()V
    .locals 2

    .line 634
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/AvatarForge$Easel;->started:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lru/stalker/anomaly/AvatarForge$Easel;->revealed:J

    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge$Easel;->invalidate()V

    return-void
.end method

.method stop()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 635
    iput-wide v0, p0, Lru/stalker/anomaly/AvatarForge$Easel;->started:J

    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge$Easel;->invalidate()V

    return-void
.end method
