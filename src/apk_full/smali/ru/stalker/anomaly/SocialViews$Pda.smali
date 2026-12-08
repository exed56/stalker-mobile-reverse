.class final Lru/stalker/anomaly/SocialViews$Pda;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pda"
.end annotation


# instance fields
.field label:Ljava/lang/String;

.field level:Ljava/lang/String;

.field live:Z

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 707
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 702
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    .line 703
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    .line 704
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    .line 708
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$Pda;->level:Ljava/lang/String;

    .line 709
    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$Pda;->label:Ljava/lang/String;

    .line 710
    iput-boolean p4, p0, Lru/stalker/anomaly/SocialViews$Pda;->live:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 714
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 715
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 716
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 717
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 718
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0102ec

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 719
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 720
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v2, v4

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v3, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 721
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v10, v5, v4

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v11, v5, v4

    sub-float/2addr v2, v10

    const/high16 v5, 0x40000000    # 2.0f

    div-float v12, v2, v5

    sub-float/2addr v3, v11

    div-float v13, v3, v5

    .line 722
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x42d00000    # 104.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v12

    const/high16 v6, 0x43280000    # 168.0f

    mul-float/2addr v6, v4

    add-float/2addr v6, v13

    const/high16 v14, 0x442e0000    # 696.0f

    mul-float/2addr v14, v4

    add-float/2addr v14, v12

    const/high16 v15, 0x43ef0000    # 478.0f

    mul-float/2addr v4, v15

    add-float/2addr v4, v13

    invoke-virtual {v2, v3, v6, v14, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 723
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 724
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 725
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const v3, -0xf5f0f5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 726
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 727
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->level:Ljava/lang/String;

    if-nez v2, :cond_0

    move-object v14, v8

    goto :goto_0

    :cond_0
    sget-object v2, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->level:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    move-object v14, v2

    .line 728
    :goto_0
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f010214

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v4, 0x0

    if-eqz v14, :cond_2

    if-eqz v2, :cond_2

    .line 731
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const v16, 0x404ccccd    # 3.2f

    div-float v6, v6, v16

    const/high16 v16, 0x40a00000    # 5.0f

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v6

    move/from16 v17, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v3, v5

    const/4 v5, 0x0

    .line 732
    aget v5, v14, v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x1

    aget v8, v14, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v8, v7

    .line 733
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v6

    div-float v18, v6, v17

    const/high16 v19, 0x3f800000    # 1.0f

    sub-float v15, v5, v18

    invoke-static {v7, v15}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    int-to-float v15, v15

    sub-float/2addr v15, v3

    div-float v17, v3, v17

    move/from16 v18, v3

    sub-float v3, v8, v17

    invoke-static {v15, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 734
    new-instance v15, Landroid/graphics/Rect;

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v20, v3

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-float v21, v7, v6

    move/from16 v22, v5

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-float v21, v20, v18

    move/from16 v23, v6

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v15, v4, v3, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 735
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 736
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const v3, 0x401a3a28

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 737
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 738
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float v5, v22, v7

    div-float v5, v5, v23

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v5, v3

    add-float/2addr v2, v5

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float v8, v8, v20

    div-float v8, v8, v18

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v8, v4

    add-float/2addr v3, v8

    .line 739
    iget-boolean v4, v0, Lru/stalker/anomaly/SocialViews$Pda;->live:Z

    if-eqz v4, :cond_1

    const v4, -0x942395

    goto :goto_1

    :cond_1
    const v4, -0x1f4bab

    .line 740
    :goto_1
    invoke-static {}, Lru/stalker/anomaly/SocialViews;->phase()F

    move-result v5

    .line 741
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 742
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 743
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const v7, 0xffffff

    and-int/2addr v7, v4

    const/high16 v8, 0x43480000    # 200.0f

    sub-float v15, v19, v5

    mul-float/2addr v15, v8

    float-to-int v8, v15

    shl-int/lit8 v8, v8, 0x18

    or-int/2addr v7, v8

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 744
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v5, v7

    add-float v5, v5, v16

    invoke-static {v6, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 745
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 746
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 747
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7, v7, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 748
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x40900000    # 4.5f

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 749
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_2

    :cond_2
    move v7, v4

    const/high16 v16, 0x40a00000    # 5.0f

    const/high16 v19, 0x3f800000    # 1.0f

    .line 751
    :goto_2
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x30000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 752
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    move v3, v2

    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v3, v2

    const/high16 v8, 0x40400000    # 3.0f

    if-gez v2, :cond_3

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v5

    move/from16 v15, v19

    invoke-static {v5, v15}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v5, v3

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    move v15, v7

    move/from16 v7, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v3, v2

    move v7, v15

    const/high16 v19, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_3
    move v15, v7

    move/from16 v7, v16

    .line 753
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 754
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41080000    # 8.5f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 755
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    const v3, 0x3e0f5c29    # 0.14f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 756
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 757
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v8, v15, v15, v3}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 758
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->label:Ljava/lang/String;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sub-float/2addr v4, v5

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    .line 759
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v7}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pda;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    .line 758
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 760
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 761
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 762
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 763
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    add-float/2addr v10, v12

    add-float/2addr v11, v13

    invoke-virtual {v2, v12, v13, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 764
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Pda;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Pda;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v9, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-eqz v14, :cond_4

    const-wide/16 v1, 0x28

    .line 765
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SocialViews$Pda;->postInvalidateDelayed(J)V

    :cond_4
    return-void
.end method
