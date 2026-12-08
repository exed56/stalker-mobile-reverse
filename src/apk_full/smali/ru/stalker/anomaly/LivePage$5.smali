.class Lru/stalker/anomaly/LivePage$5;
.super Landroid/view/View;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LivePage;->lootCard(Lorg/json/JSONObject;Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/LivePage;

.field final tp:Landroid/text/TextPaint;

.field final synthetic val$bottom:Ljava/lang/String;

.field final synthetic val$bottomColor:I

.field final synthetic val$ic:Landroid/graphics/Bitmap;

.field final synthetic val$it:Lorg/json/JSONObject;

.field final synthetic val$tc:I

.field final synthetic val$tier:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/content/Context;IILandroid/graphics/Bitmap;Lorg/json/JSONObject;ILjava/lang/String;)V
    .locals 0

    .line 2731
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$5;->this$0:Lru/stalker/anomaly/LivePage;

    iput p3, p0, Lru/stalker/anomaly/LivePage$5;->val$tier:I

    iput p4, p0, Lru/stalker/anomaly/LivePage$5;->val$tc:I

    iput-object p5, p0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    iput-object p6, p0, Lru/stalker/anomaly/LivePage$5;->val$it:Lorg/json/JSONObject;

    iput p7, p0, Lru/stalker/anomaly/LivePage$5;->val$bottomColor:I

    iput-object p8, p0, Lru/stalker/anomaly/LivePage$5;->val$bottom:Ljava/lang/String;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2732
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$5;->p:Landroid/graphics/Paint;

    .line 2733
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 2735
    invoke-virtual {v0}, Lru/stalker/anomaly/LivePage$5;->getWidth()I

    move-result v1

    int-to-float v9, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/LivePage$5;->getHeight()I

    move-result v1

    int-to-float v10, v1

    iget-object v1, v0, Lru/stalker/anomaly/LivePage$5;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v1}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v1

    .line 2736
    iget v2, v0, Lru/stalker/anomaly/LivePage$5;->val$tier:I

    const/4 v11, 0x1

    const/4 v12, 0x2

    if-lez v2, :cond_2

    .line 2737
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v11}, Landroid/graphics/Paint;-><init>(I)V

    .line 2738
    iget v2, v0, Lru/stalker/anomaly/LivePage$5;->val$tc:I

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2739
    iget v2, v0, Lru/stalker/anomaly/LivePage$5;->val$tier:I

    if-ne v2, v12, :cond_0

    const/16 v2, 0xc8

    goto :goto_0

    :cond_0
    const/16 v2, 0x78

    :goto_0
    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2740
    new-instance v2, Landroid/graphics/BlurMaskFilter;

    iget v3, v0, Lru/stalker/anomaly/LivePage$5;->val$tier:I

    if-ne v3, v12, :cond_1

    const/16 v3, 0xa

    goto :goto_1

    :cond_1
    const/4 v3, 0x6

    :goto_1
    int-to-float v3, v3

    mul-float/2addr v3, v1

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v3, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v1

    sub-float v4, v9, v2

    sub-float v5, v10, v2

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v6, v1, v3

    move v3, v2

    move v7, v6

    move-object/from16 v1, p1

    .line 2741
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    move-object/from16 v1, p1

    .line 2743
    :goto_2
    new-instance v2, Lru/stalker/anomaly/LiveArt$PanelBg;

    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v3}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lru/stalker/anomaly/LiveArt$PanelBg;-><init>(Landroid/content/Context;)V

    float-to-int v3, v9

    float-to-int v4, v10

    const/4 v5, 0x0

    .line 2744
    invoke-virtual {v2, v5, v5, v3, v4}, Lru/stalker/anomaly/LiveArt$PanelBg;->setBounds(IIII)V

    .line 2745
    invoke-virtual {v2, v1}, Lru/stalker/anomaly/LiveArt$PanelBg;->draw(Landroid/graphics/Canvas;)V

    .line 2746
    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3e2e147b    # 0.17f

    mul-float/2addr v2, v3

    .line 2747
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2748
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2749
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    iget v4, v0, Lru/stalker/anomaly/LivePage$5;->val$tc:I

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2750
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v6, 0x3d99999a    # 0.075f

    mul-float/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2751
    invoke-static {}, Lru/stalker/anomaly/LivePage;->-$$Nest$sfgetTIER_NAME()[Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lru/stalker/anomaly/LivePage$5;->val$tier:I

    aget-object v3, v3, v4

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v2

    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    add-float/2addr v6, v4

    iget-object v7, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v4, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2752
    new-instance v3, Landroid/graphics/RectF;

    const v6, 0x3f4ccccd    # 0.8f

    mul-float v7, v2, v6

    iget-object v8, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->getTextSize()F

    move-result v8

    const v13, 0x3f8ccccd    # 1.1f

    mul-float/2addr v8, v13

    add-float/2addr v4, v8

    sub-float v8, v9, v7

    const v13, 0x3f0f5c29    # 0.56f

    mul-float/2addr v13, v10

    invoke-direct {v3, v7, v4, v8, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2753
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    if-eqz v4, :cond_3

    .line 2754
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v6

    iget-object v13, v0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v6, v13

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 2755
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    iget-object v13, v0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v4

    .line 2756
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$5;->val$ic:Landroid/graphics/Bitmap;

    new-instance v14, Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    div-float/2addr v6, v8

    sub-float/2addr v15, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v16

    div-float/2addr v13, v8

    move/from16 v17, v8

    sub-float v8, v16, v13

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v16

    add-float v6, v16, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    add-float/2addr v3, v13

    invoke-direct {v14, v15, v8, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v14, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_3
    move/from16 v17, v8

    .line 2758
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$5;->this$0:Lru/stalker/anomaly/LivePage;

    invoke-static {v4}, Lru/stalker/anomaly/LivePage;->-$$Nest$fgetctx(Lru/stalker/anomaly/LivePage;)Landroid/content/Context;

    move-result-object v4

    const-string v8, "ic_bag"

    invoke-static {v4, v8}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 2760
    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v8

    mul-float/2addr v8, v6

    .line 2761
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->p:Landroid/graphics/Paint;

    const/16 v13, 0x6e

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2762
    new-instance v6, Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    div-float v8, v8, v17

    sub-float/2addr v13, v8

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    sub-float/2addr v14, v8

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    add-float/2addr v15, v8

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    add-float/2addr v3, v8

    invoke-direct {v6, v13, v14, v15, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2763
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->p:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2766
    :cond_4
    :goto_3
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2767
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    const v4, -0xe1931

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2768
    iget-object v3, v0, Lru/stalker/anomaly/LivePage$5;->val$it:Lorg/json/JSONObject;

    const-string v4, "n"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2769
    iget-object v4, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    const v6, 0x3db43958    # 0.088f

    mul-float v8, v9, v6

    mul-float/2addr v6, v10

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    mul-float v8, v2, v17

    sub-float v4, v9, v8

    .line 2772
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v6, v6, v4

    if-lez v6, :cond_6

    .line 2773
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    div-int/2addr v6, v12

    add-int/lit8 v6, v6, 0x4

    const/16 v8, 0x20

    invoke-virtual {v3, v8, v6}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v6

    if-gtz v6, :cond_5

    .line 2774
    invoke-virtual {v3, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    :cond_5
    if-lez v6, :cond_6

    .line 2775
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/2addr v6, v11

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v7

    move-object v7, v3

    move-object/from16 v3, v18

    .line 2777
    :cond_6
    filled-new-array {v3, v7}, [Ljava/lang/String;

    move-result-object v6

    :goto_4
    const v8, 0x3f6e147b    # 0.93f

    const/high16 v11, 0x40e00000    # 7.0f

    if-ge v5, v12, :cond_9

    aget-object v13, v6, v5

    if-nez v13, :cond_7

    goto :goto_6

    .line 2779
    :cond_7
    :goto_5
    iget-object v14, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v14, v13}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v14

    cmpl-float v14, v14, v4

    if-lez v14, :cond_8

    iget-object v14, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v14}, Landroid/text/TextPaint;->getTextSize()F

    move-result v14

    cmpl-float v14, v14, v11

    if-lez v14, :cond_8

    iget-object v14, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v14}, Landroid/text/TextPaint;->getTextSize()F

    move-result v15

    mul-float/2addr v15, v8

    invoke-virtual {v14, v15}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_5

    :cond_8
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 2781
    :cond_9
    new-instance v5, Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-direct {v5, v6}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 2782
    iget v6, v0, Lru/stalker/anomaly/LivePage$5;->val$bottomColor:I

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    const v6, 0x3db851ec    # 0.09f

    mul-float v12, v9, v6

    mul-float/2addr v6, v10

    .line 2783
    invoke-static {v12, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2784
    :goto_7
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->val$bottom:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v6, v6, v4

    if-lez v6, :cond_a

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    cmpl-float v6, v6, v11

    if-lez v6, :cond_a

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    mul-float/2addr v6, v8

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_7

    :cond_a
    const v4, 0x3f866666    # 1.05f

    mul-float/2addr v2, v4

    sub-float/2addr v10, v2

    .line 2786
    iget-object v2, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    const v4, 0x3f8a3d71    # 1.08f

    mul-float/2addr v2, v4

    .line 2787
    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v4, v6

    sub-float v4, v10, v4

    if-eqz v7, :cond_b

    div-float v6, v9, v17

    sub-float v2, v4, v2

    .line 2789
    iget-object v8, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v6, v2, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2790
    iget-object v2, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v7, v6, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_b
    div-float v2, v9, v17

    .line 2791
    iget-object v6, v0, Lru/stalker/anomaly/LivePage$5;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2792
    :goto_8
    iget-object v2, v0, Lru/stalker/anomaly/LivePage$5;->val$bottom:Ljava/lang/String;

    div-float v9, v9, v17

    invoke-virtual {v1, v2, v9, v10, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
