.class final Lru/stalker/anomaly/ShopHome$PromoBanner;
.super Landroid/view/View;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PromoBanner"
.end annotation


# instance fields
.field private final anim:Landroid/animation/ValueAnimator;

.field private final big:Landroid/text/TextPaint;

.field private final ends:J

.field private final mid:Landroid/text/TextPaint;

.field private final pct:Ljava/lang/String;

.field private phase:F

.field private final small:Landroid/text/TextPaint;

.field private final sub:Ljava/lang/String;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;

.field private final tim:Landroid/text/TextPaint;

.field private final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Lorg/json/JSONObject;I)V
    .locals 11

    .line 1470
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    .line 1471
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1464
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->tim:Landroid/text/TextPaint;

    .line 1465
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->big:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->mid:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    const/4 v4, 0x2

    .line 1467
    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->anim:Landroid/animation/ValueAnimator;

    .line 1472
    const-string v5, "percent"

    invoke-virtual {p3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    .line 1473
    const-string v6, "kind"

    invoke-virtual {p3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "bonus"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v9, "%"

    if-eqz v7, :cond_0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "+"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "\u2212"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->pct:Ljava/lang/String;

    .line 1474
    const-string v5, "title"

    const-string v7, ""

    invoke-virtual {p3, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1475
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {p3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "\u0411\u043e\u043d\u0443\u0441 \u043a \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044e"

    goto :goto_1

    :cond_1
    const-string v5, "\u0421\u043a\u0438\u0434\u043a\u0438 \u0432 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0435"

    :cond_2
    :goto_1
    iput-object v5, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->title:Ljava/lang/String;

    .line 1476
    const-string v5, "subtitle"

    invoke-virtual {p3, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-le p4, v0, :cond_4

    .line 1477
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u00b7  "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2
    sub-int/2addr p4, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u0435\u0449\u0451 \u0430\u043a\u0446\u0438\u0439: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_4
    iput-object v5, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->sub:Ljava/lang/String;

    .line 1478
    const-string p4, "ends"

    invoke-virtual {p3, p4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p3

    iput-wide p3, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->ends:J

    .line 1479
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41a80000    # 21.0f

    .line 1480
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0x1168b1

    .line 1481
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1482
    sget-object p3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1483
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41f00000    # 30.0f

    .line 1484
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const/4 p2, -0x1

    .line 1485
    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1486
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41880000    # 17.0f

    .line 1487
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0xe1906

    .line 1488
    invoke-virtual {v2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1489
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41400000    # 12.0f

    .line 1490
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x5a684e

    .line 1491
    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setColor(I)V

    const-wide/16 p3, 0xa28

    .line 1492
    invoke-virtual {v4, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1493
    invoke-virtual {v4, p2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1494
    new-instance p1, Lru/stalker/anomaly/ShopHome$PromoBanner$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/ShopHome$PromoBanner$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopHome$PromoBanner;)V

    invoke-virtual {v4, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-anomaly-ShopHome$PromoBanner(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 1494
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->phase:F

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$PromoBanner;->invalidate()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 1497
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1499
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$PromoBanner;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1502
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$PromoBanner;->getWidth()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$PromoBanner;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v11, v3

    .line 1503
    new-instance v12, Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v7

    int-to-float v7, v7

    sub-float v7, v6, v7

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v8, v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v2, v4

    invoke-direct {v12, v3, v5, v7, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1504
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v13

    new-instance v3, Landroid/graphics/LinearGradient;

    const v4, -0x19eff3f8

    const v5, -0x26f3f4f7

    const v7, -0xddfecf8

    filled-new-array {v7, v4, v5}, [I

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1505
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v12, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    neg-float v3, v6

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v6

    .line 1506
    iget v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->phase:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 1507
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v4

    new-instance v13, Landroid/graphics/LinearGradient;

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x42700000    # 60.0f

    invoke-static {v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v14, v3, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    add-float v16, v3, v5

    const v3, 0xffffff

    const v5, 0x22ffffff

    filled-new-array {v3, v5, v3}, [I

    move-result-object v18

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1508
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v12, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1509
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1510
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1511
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1512
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    const v4, -0x1168b1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1513
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v12, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1514
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1515
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->big:Landroid/text/TextPaint;

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->pct:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 1516
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v8, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v9, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v3

    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v2, v3

    invoke-direct {v4, v5, v8, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1517
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v3

    const v5, -0x1aacc3

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1518
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v3, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v5, v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v7}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;

    move-result-object v7

    invoke-virtual {v1, v4, v3, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1519
    iget-object v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->pct:Ljava/lang/String;

    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v5, v7

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->big:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->descent()F

    move-result v8

    iget-object v9, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->big:Landroid/text/TextPaint;

    invoke-virtual {v9}, Landroid/text/TextPaint;->ascent()F

    move-result v9

    add-float/2addr v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    sub-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->big:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v5, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1520
    iget v3, v4, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 1521
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->title:Ljava/lang/String;

    iget-object v7, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->mid:Landroid/text/TextPaint;

    sub-float v8, v6, v3

    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v11, 0x42dc0000    # 110.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v8, v10

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v7, v10, v12}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v7, v2

    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->mid:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v3, v7, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1522
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->sub:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->sub:Ljava/lang/String;

    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    iget-object v12, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v12, v11}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v8, v11

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v10, v8, v11}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v7, v8

    iget-object v8, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v3, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1523
    :cond_0
    iget-wide v3, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->ends:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x0

    cmp-long v7, v3, v7

    if-lez v7, :cond_3

    const-wide/16 v7, 0x3e8

    .line 1525
    div-long/2addr v3, v7

    const-wide/16 v7, 0xe10

    div-long v7, v3, v7

    .line 1526
    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    sget-object v11, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v11}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-wide/16 v10, 0x30

    cmp-long v10, v7, v10

    const/high16 v11, 0x3f000000    # 0.5f

    if-ltz v10, :cond_1

    const-wide/16 v3, 0x18

    .line 1528
    div-long/2addr v7, v3

    long-to-int v3, v7

    int-to-long v3, v3

    const-string v10, "\u0434\u043d\u044f"

    const-string v12, "\u0434\u043d\u0435\u0439"

    const-string v13, "\u0434\u0435\u043d\u044c"

    invoke-static {v3, v4, v13, v10, v12}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v10, "\u0435\u0449\u0451 "

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1529
    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v6, v4

    mul-float/2addr v2, v11

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v9

    sub-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v6, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 1531
    :cond_1
    invoke-static {}, Lru/stalker/anomaly/Lang;->english()Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "ENDS IN"

    goto :goto_0

    :cond_2
    const-string v9, "\u0414\u041e \u041a\u041e\u041d\u0426\u0410"

    :goto_0
    iget-object v10, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v10, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v6, v10

    mul-float/2addr v2, v11

    iget-object v11, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-static {v11, v12}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v2, v11

    iget-object v12, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v10, v11, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1532
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const-wide/16 v10, 0x3c

    div-long v12, v3, v10

    rem-long/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    rem-long/2addr v3, v10

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v7, v8, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%d:%02d:%02d"

    invoke-static {v9, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v6, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->this$0:Lru/stalker/anomaly/ShopHome;

    const/high16 v5, 0x41880000    # 17.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopHome;->-$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->tim:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v6, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1534
    :goto_1
    iget-object v1, v0, Lru/stalker/anomaly/ShopHome$PromoBanner;->small:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_3
    return-void
.end method
