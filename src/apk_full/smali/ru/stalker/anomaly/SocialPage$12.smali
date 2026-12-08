.class Lru/stalker/anomaly/SocialPage$12;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->rewardView(Lorg/json/JSONObject;ZZZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final tp:Landroid/text/TextPaint;

.field final synthetic val$face:Landroid/graphics/Bitmap;

.field final synthetic val$fcol:I

.field final synthetic val$fr:Landroid/graphics/Bitmap;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$open:Z

.field final synthetic val$owned:Z

.field final synthetic val$worn:Z


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;ZZLandroid/graphics/Bitmap;Landroid/graphics/Bitmap;ILjava/lang/String;Z)V
    .locals 0

    .line 2519
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    iput-boolean p3, p0, Lru/stalker/anomaly/SocialPage$12;->val$worn:Z

    iput-boolean p4, p0, Lru/stalker/anomaly/SocialPage$12;->val$open:Z

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$12;->val$fr:Landroid/graphics/Bitmap;

    iput-object p6, p0, Lru/stalker/anomaly/SocialPage$12;->val$face:Landroid/graphics/Bitmap;

    iput p7, p0, Lru/stalker/anomaly/SocialPage$12;->val$fcol:I

    iput-object p8, p0, Lru/stalker/anomaly/SocialPage$12;->val$name:Ljava/lang/String;

    iput-boolean p9, p0, Lru/stalker/anomaly/SocialPage$12;->val$owned:Z

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2520
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    .line 2521
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    .line 2522
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$12;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 2524
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$12;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$12;->getHeight()I

    move-result v0

    int-to-float v4, v0

    .line 2525
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    move v8, v4

    new-instance v4, Landroid/graphics/LinearGradient;

    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$worn:Z

    if-eqz v1, :cond_0

    const v2, -0x1fbfdcf4

    goto :goto_0

    :cond_0
    const v2, -0x27e4e5ea

    :goto_0
    move v9, v2

    if-eqz v1, :cond_1

    const v1, -0x17dfedfa

    goto :goto_1

    :cond_1
    const v1, -0x1feff0f3

    :goto_1
    move v10, v1

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2526
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v0, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move v4, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move v8, v3

    move v10, v4

    .line 2527
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2528
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2529
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2530
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$worn:Z

    const v11, -0x1776c4

    if-eqz v1, :cond_2

    move v1, v11

    goto :goto_2

    :cond_2
    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$open:Z

    if-eqz v1, :cond_3

    const v1, 0x66e8dcc0

    goto :goto_2

    :cond_3
    const v1, 0x26ffffff

    :goto_2
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2531
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v3, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v8, v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v4, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v4, v10, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v5, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v6, v1

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    move v1, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 2532
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3f1eb852    # 0.62f

    mul-float v4, v10, v1

    .line 2533
    invoke-static {v8, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f0f5c29    # 0.56f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v8, v2

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v10

    .line 2534
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->r:Landroid/graphics/RectF;

    div-float v6, v1, v2

    sub-float v7, v3, v6

    sub-float v12, v4, v6

    add-float v13, v3, v6

    add-float/2addr v6, v4

    invoke-virtual {v5, v7, v12, v13, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2535
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->val$fr:Landroid/graphics/Bitmap;

    const/high16 v6, 0x41000000    # 8.0f

    if-eqz v5, :cond_5

    .line 2536
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$face:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v2, v4}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2537
    :cond_4
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$fr:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v2, v4}, Lru/stalker/anomaly/HubViews;->drawFrame(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 2538
    :cond_5
    iget v5, p0, Lru/stalker/anomaly/SocialPage$12;->val$fcol:I

    if-eqz v5, :cond_6

    .line 2539
    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v5

    .line 2540
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2541
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2542
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v7, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2543
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    const v5, 0x66ffffff

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2544
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2545
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_3

    .line 2547
    :cond_6
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2548
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2549
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x41180000    # 9.5f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2550
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    const v2, -0x54981

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 2551
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u00ab"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2552
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v8, v2

    .line 2553
    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    cmpl-float v5, v5, v2

    if-lez v5, :cond_7

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v7

    mul-float/2addr v7, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v7, v2

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2554
    :cond_7
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v4, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2556
    :goto_3
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2557
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2558
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x41080000    # 8.5f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2559
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$12;->val$open:Z

    if-eqz v2, :cond_8

    const v2, -0x232a3e

    goto :goto_4

    :cond_8
    const v2, -0x888c96

    :goto_4
    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 2560
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$fr:Landroid/graphics/Bitmap;

    if-nez v1, :cond_a

    iget v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$fcol:I

    if-eqz v1, :cond_9

    goto :goto_5

    :cond_9
    const-string v1, "\u0437\u0432\u0430\u043d\u0438\u0435"

    goto :goto_6

    :cond_a
    :goto_5
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$name:Ljava/lang/String;

    .line 2561
    :goto_6
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v8, v2

    .line 2562
    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v2

    if-lez v4, :cond_b

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    mul-float/2addr v5, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v5, v2

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2563
    :cond_b
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2, v9}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v4, v10, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2564
    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$open:Z

    if-nez v1, :cond_c

    .line 2565
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    const v2, -0x1ff7f7f9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2566
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v3, v8, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2567
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v3, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2568
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    const v3, -0x4a5166

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2569
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v3, v8, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->tp:Landroid/text/TextPaint;

    const-string v4, "\ud83d\udd12"

    invoke-virtual {p1, v4, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    .line 2570
    :cond_c
    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$12;->val$owned:Z

    if-eqz v1, :cond_e

    .line 2571
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$12;->val$worn:Z

    if-eqz v2, :cond_d

    goto :goto_7

    :cond_d
    const v11, -0xa02f98    # -2.9749995E38f

    :goto_7
    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 2572
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v3, v8, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1, v6}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$12;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$12;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_e
    return-void
.end method
