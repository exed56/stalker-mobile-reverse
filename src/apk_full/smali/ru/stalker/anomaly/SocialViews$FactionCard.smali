.class final Lru/stalker/anomaly/SocialViews$FactionCard;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FactionCard"
.end annotation


# instance fields
.field private final dst:Landroid/graphics/RectF;

.field final faction:Ljava/lang/String;

.field final n:J

.field final name:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    .line 2598
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2593
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    .line 2594
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    .line 2595
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->dst:Landroid/graphics/RectF;

    .line 2599
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->faction:Ljava/lang/String;

    .line 2600
    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->name:Ljava/lang/String;

    .line 2601
    iput-wide p4, p0, Lru/stalker/anomaly/SocialViews$FactionCard;->n:J

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2605
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$FactionCard;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2606
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$FactionCard;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$FactionCard;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x41800000    # 16.0f

    .line 2607
    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v4, v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 2608
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    sub-float v7, v3, v5

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    add-float v9, v3, v5

    div-float/2addr v9, v8

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v10, v9, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2609
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v13, v7, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v15, v7, Landroid/graphics/RectF;->bottom:F

    const v17, -0xedf3ec    # -1.9413E38f

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const v16, -0xd5dde4

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2610
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    invoke-static {v2, v7}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v9, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2611
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2612
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->faction:Ljava/lang/String;

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialArt;->killedFaction(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_0

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v11, v5

    mul-float v12, v11, v8

    sub-float v12, v5, v12

    .line 2615
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    int-to-float v13, v13

    div-float v13, v12, v13

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float v14, v12, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v13

    .line 2616
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v13

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v13

    .line 2617
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->dst:Landroid/graphics/RectF;

    move/from16 v16, v8

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    div-float v14, v14, v16

    sub-float/2addr v8, v14

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    add-float/2addr v10, v11

    sub-float/2addr v12, v15

    div-float v12, v12, v16

    add-float/2addr v10, v12

    const v18, 0x3d23d70a    # 0.04f

    mul-float v18, v18, v5

    sub-float v10, v10, v18

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    add-float/2addr v7, v14

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->top:F

    add-float/2addr v14, v11

    add-float/2addr v14, v12

    sub-float v14, v14, v18

    add-float/2addr v14, v15

    invoke-virtual {v13, v8, v10, v7, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2618
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2619
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->dst:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v9, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move/from16 v16, v8

    .line 2621
    :goto_0
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/LinearGradient;

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    const v8, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v8

    add-float v21, v7, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const/high16 v25, -0x34000000    # -3.3554432E7f

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    move/from16 v23, v5

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v19

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2622
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v8, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2623
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2624
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2625
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2626
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    const v6, 0x55e8893c

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2627
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2628
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2629
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    sget-object v6, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2630
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2631
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2632
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    const v6, -0x54981

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2633
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, v8, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 2634
    iget-wide v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->n:J

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u00d7"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-static {v2, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    sub-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2635
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 2636
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41280000    # 10.5f

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2637
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    const v6, -0x1c2c14

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 2638
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->name:Ljava/lang/String;

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v5, v6, v3, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    div-float v3, v3, v16

    move/from16 v6, v16

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    sub-float/2addr v4, v2

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2639
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$FactionCard;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method
