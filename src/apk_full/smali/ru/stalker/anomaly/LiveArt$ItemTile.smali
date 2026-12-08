.class final Lru/stalker/anomaly/LiveArt$ItemTile;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ItemTile"
.end annotation


# instance fields
.field active:Z

.field private down:Z

.field gold:Z

.field icon:Landroid/graphics/Bitmap;

.field line:Ljava/lang/String;

.field lineColor:I

.field note:Ljava/lang/String;

.field noteColor:I

.field owned:Z

.field private final p:Landroid/graphics/Paint;

.field price:I

.field title:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 643
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p1, -0x58637a

    .line 633
    iput p1, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->lineColor:I

    const/4 p1, -0x1

    iput p1, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->price:I

    const p1, -0x702b76

    .line 637
    iput p1, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->noteColor:I

    .line 638
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->p:Landroid/graphics/Paint;

    .line 639
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    .line 644
    sget-object v1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 645
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 646
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LiveArt$ItemTile;->setClickable(Z)V

    return-void
.end method

.method private fit(Landroid/text/TextPaint;Ljava/lang/String;FF)V
    .locals 1

    .line 657
    invoke-virtual {p1, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 658
    :goto_0
    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p3

    cmpl-float p3, p3, p4

    if-lez p3, :cond_0

    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result p3

    const/high16 v0, 0x40c00000    # 6.0f

    cmpl-float p3, p3, v0

    if-lez p3, :cond_0

    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result p3

    const v0, 0x3f6e147b    # 0.93f

    mul-float/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 662
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$ItemTile;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$ItemTile;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$ItemTile;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v4

    .line 663
    iget-boolean v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->down:Z

    if-eqz v6, :cond_0

    const v5, 0x3f7851ec    # 0.97f

    .line 664
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v6, 0x40000000    # 2.0f

    div-float v8, v2, v6

    div-float v7, v3, v6

    .line 665
    invoke-virtual {v1, v5, v5, v8, v7}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 666
    new-instance v5, Landroid/graphics/RectF;

    mul-float v14, v4, v6

    sub-float v7, v2, v14

    sub-float v9, v3, v14

    invoke-direct {v5, v14, v14, v7, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 668
    new-instance v7, Landroid/graphics/Paint;

    const/4 v15, 0x1

    invoke-direct {v7, v15}, Landroid/graphics/Paint;-><init>(I)V

    .line 669
    new-instance v16, Landroid/graphics/LinearGradient;

    iget v9, v5, Landroid/graphics/RectF;->top:F

    iget v10, v5, Landroid/graphics/RectF;->bottom:F

    const v22, -0xf3f6f9

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    const v21, -0xdce5ee

    move/from16 v18, v9

    move/from16 v20, v10

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v16

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v9, 0x41200000    # 10.0f

    mul-float/2addr v9, v4

    .line 670
    invoke-virtual {v1, v5, v9, v9, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 671
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v15}, Landroid/graphics/Paint;-><init>(I)V

    move-object v10, v7

    .line 672
    new-instance v7, Landroid/graphics/RadialGradient;

    const v11, 0x3eb851ec    # 0.36f

    mul-float/2addr v11, v3

    const v12, 0x3f0ccccd    # 0.55f

    mul-float/2addr v12, v2

    .line 673
    iget-boolean v13, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->gold:Z

    if-eqz v13, :cond_1

    const v13, 0x66f2984e

    goto :goto_0

    :cond_1
    const v13, 0x55ff831e

    :goto_0
    move-object/from16 v16, v10

    move v10, v12

    const/4 v12, 0x0

    move/from16 v17, v9

    move v9, v11

    move v11, v13

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v18, v6

    move-object/from16 v15, v16

    move/from16 v6, v17

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 672
    invoke-virtual {v15, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 674
    invoke-virtual {v1, v5, v6, v6, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 675
    new-instance v7, Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-direct {v7, v9}, Landroid/graphics/Paint;-><init>(I)V

    .line 676
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 677
    iget-boolean v9, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->active:Z

    if-eqz v9, :cond_2

    move/from16 v9, v18

    goto :goto_1

    :cond_2
    const v9, 0x3f99999a    # 1.2f

    :goto_1
    mul-float/2addr v9, v4

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 678
    iget-boolean v9, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->active:Z

    if-eqz v9, :cond_3

    const v9, -0x702b76

    goto :goto_2

    :cond_3
    iget-boolean v9, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->gold:Z

    if-eqz v9, :cond_4

    const v9, -0x330d67b2

    goto :goto_2

    :cond_4
    const v9, -0x77007ce2

    :goto_2
    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 679
    invoke-virtual {v1, v5, v6, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v5, v2

    .line 682
    new-instance v6, Landroid/graphics/RectF;

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v5

    sub-float v9, v2, v5

    const v11, 0x3f147ae1    # 0.58f

    mul-float/2addr v11, v3

    invoke-direct {v6, v5, v7, v9, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 683
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->icon:Landroid/graphics/Bitmap;

    const/4 v9, 0x0

    if-eqz v7, :cond_5

    .line 684
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v7

    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v7, v11

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v11, v12

    invoke-static {v7, v11}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 685
    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v7

    iget-object v12, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v7

    .line 686
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->icon:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    div-float v11, v11, v18

    sub-float/2addr v15, v11

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    div-float v12, v12, v18

    sub-float v10, v17, v12

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v17

    add-float v11, v17, v11

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    add-float/2addr v6, v12

    invoke-direct {v13, v15, v10, v11, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v13, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_5
    const v6, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v6

    sub-float v5, v2, v5

    .line 689
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    const v7, -0xe1931

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 690
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    const/high16 v7, -0x1000000

    const/4 v10, 0x0

    invoke-virtual {v6, v14, v10, v4, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 691
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->title:Ljava/lang/String;

    const v11, 0x3dd70a3d    # 0.105f

    mul-float/2addr v11, v2

    invoke-direct {v0, v6, v7, v11, v5}, Lru/stalker/anomaly/LiveArt$ItemTile;->fit(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 692
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->title:Ljava/lang/String;

    const v7, 0x3f2e147b    # 0.68f

    mul-float/2addr v7, v3

    iget-object v11, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v6, v8, v7, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 693
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    const/4 v7, 0x0

    invoke-virtual {v6, v10, v10, v10, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 694
    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->line:Ljava/lang/String;

    if-eqz v6, :cond_6

    .line 695
    new-instance v6, Landroid/text/TextPaint;

    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    invoke-direct {v6, v7}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 696
    sget-object v7, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 697
    iget v7, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->lineColor:I

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 698
    iget-object v7, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->line:Ljava/lang/String;

    const v11, 0x3d9fbe77    # 0.078f

    mul-float/2addr v11, v2

    invoke-direct {v0, v6, v7, v11, v5}, Lru/stalker/anomaly/LiveArt$ItemTile;->fit(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 699
    iget-object v5, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->line:Ljava/lang/String;

    const v7, 0x3f466666    # 0.775f

    mul-float/2addr v7, v3

    invoke-virtual {v1, v5, v8, v7, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 702
    :cond_6
    new-instance v5, Landroid/graphics/RectF;

    const v6, 0x3e3851ec    # 0.18f

    mul-float/2addr v6, v2

    const v7, 0x3f547ae1    # 0.83f

    mul-float/2addr v7, v3

    const v8, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v8

    const v8, 0x3f733333    # 0.95f

    mul-float/2addr v3, v8

    invoke-direct {v5, v6, v7, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 703
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 704
    iget-boolean v3, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->owned:Z

    const v7, 0x3f1eb852    # 0.62f

    if-nez v3, :cond_c

    iget-object v8, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->note:Ljava/lang/String;

    if-eqz v8, :cond_7

    goto/16 :goto_7

    .line 712
    :cond_7
    iget v3, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->price:I

    if-ltz v3, :cond_10

    .line 713
    new-instance v19, Landroid/graphics/LinearGradient;

    iget v3, v5, Landroid/graphics/RectF;->top:F

    iget v8, v5, Landroid/graphics/RectF;->bottom:F

    const v25, -0x2f99f0

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v24, -0x65b9

    move/from16 v21, v3

    move/from16 v23, v8

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v19

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 714
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float v3, v3, v18

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v8

    div-float v8, v8, v18

    invoke-virtual {v1, v5, v3, v8, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 715
    new-instance v2, Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v3, -0xedf2f8

    .line 716
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 717
    iget v3, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->price:I

    if-nez v3, :cond_8

    const-string v3, "\u0411\u0415\u0421\u041f\u041b\u0410\u0422\u041d\u041e"

    goto :goto_3

    :cond_8
    int-to-long v11, v3

    invoke-static {v11, v12}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    .line 718
    :goto_3
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v8

    mul-float/2addr v8, v7

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v11

    mul-float/2addr v11, v7

    invoke-direct {v0, v2, v3, v8, v11}, Lru/stalker/anomaly/LiveArt$ItemTile;->fit(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 719
    invoke-virtual {v0}, Lru/stalker/anomaly/LiveArt$ItemTile;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "coin"

    invoke-static {v7, v8}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 720
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v8

    const v11, 0x3f3851ec    # 0.72f

    mul-float/2addr v8, v11

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v11

    iget v12, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->price:I

    const/high16 v13, 0x40800000    # 4.0f

    if-nez v12, :cond_9

    move v12, v10

    goto :goto_4

    :cond_9
    mul-float v12, v4, v13

    add-float/2addr v12, v8

    :goto_4
    add-float/2addr v12, v11

    .line 721
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    div-float v12, v12, v18

    sub-float/2addr v11, v12

    .line 722
    iget v12, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->price:I

    if-eqz v12, :cond_a

    if-eqz v7, :cond_a

    new-instance v12, Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    div-float v15, v8, v18

    sub-float/2addr v14, v15

    const v16, 0x3eb33333    # 0.35f

    add-float v6, v11, v8

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    add-float v15, v17, v15

    invoke-direct {v12, v11, v14, v6, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v12, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_5

    :cond_a
    const v16, 0x3eb33333    # 0.35f

    .line 723
    :goto_5
    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 724
    iget v6, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->price:I

    if-nez v6, :cond_b

    goto :goto_6

    :cond_b
    mul-float/2addr v4, v13

    add-float v10, v8, v4

    :goto_6
    add-float/2addr v11, v10

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    mul-float v5, v5, v16

    add-float/2addr v4, v5

    invoke-virtual {v1, v3, v11, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_b

    :cond_c
    :goto_7
    const v16, 0x3eb33333    # 0.35f

    if-eqz v3, :cond_d

    .line 705
    const-string v4, "\u041a\u0423\u041f\u041b\u0415\u041d\u041e"

    goto :goto_8

    :cond_d
    iget-object v4, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->note:Ljava/lang/String;

    :goto_8
    if-eqz v3, :cond_e

    const v3, 0x33223f1e

    goto :goto_9

    :cond_e
    const/high16 v3, 0x33000000

    .line 706
    :goto_9
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 707
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float v3, v3, v18

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float v6, v6, v18

    invoke-virtual {v1, v5, v3, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 708
    new-instance v2, Landroid/text/TextPaint;

    iget-object v3, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->tp:Landroid/text/TextPaint;

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 709
    iget-boolean v3, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->owned:Z

    if-eqz v3, :cond_f

    const v10, -0x702b76

    goto :goto_a

    :cond_f
    iget v10, v0, Lru/stalker/anomaly/LiveArt$ItemTile;->noteColor:I

    :goto_a
    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 710
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v7

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v6

    const v7, 0x3f666666    # 0.9f

    mul-float/2addr v6, v7

    invoke-direct {v0, v2, v4, v3, v6}, Lru/stalker/anomaly/LiveArt$ItemTile;->fit(Landroid/text/TextPaint;Ljava/lang/String;FF)V

    .line 711
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    mul-float v6, v6, v16

    add-float/2addr v5, v6

    invoke-virtual {v1, v4, v3, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 726
    :cond_10
    :goto_b
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 650
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 651
    iput-boolean v1, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->down:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$ItemTile;->invalidate()V

    goto :goto_0

    :cond_0
    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    .line 652
    iput-boolean v0, p0, Lru/stalker/anomaly/LiveArt$ItemTile;->down:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$ItemTile;->invalidate()V

    .line 653
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
