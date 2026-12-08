.class final Lru/stalker/anomaly/ShopPage$Stats;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stats"
.end annotation


# instance fields
.field grow:F

.field private final lp:Landroid/text/TextPaint;

.field private final rowH:I

.field final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Row;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;

.field private final vp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Row;",
            ">;)V"
        }
    .end annotation

    .line 3419
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    .line 3420
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3416
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$Stats;->lp:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/ShopPage$Stats;->vp:Landroid/text/TextPaint;

    const/high16 v0, 0x41b80000    # 23.0f

    .line 3417
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/ShopPage$Stats;->rowH:I

    .line 3421
    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$Stats;->rows:Ljava/util/List;

    .line 3422
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41500000    # 13.0f

    .line 3423
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    const v0, -0x57624c

    .line 3424
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 3425
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 3426
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0xe1906

    .line 3427
    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3428
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 p1, 0x2

    .line 3429
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 p2, 0xa0

    .line 3430
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 p2, 0x208

    .line 3431
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3432
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const p3, 0x3fe66666    # 1.8f

    invoke-direct {p2, p3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3433
    new-instance p2, Lru/stalker/anomaly/ShopPage$Stats$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ShopPage$Stats$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopPage$Stats;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3434
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-anomaly-ShopPage$Stats(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 3433
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopPage$Stats;->grow:F

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$Stats;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 3442
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopPage;)V

    .line 3443
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$Stats;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 3444
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x42e00000    # 112.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v5, v3

    sub-float v3, v2, v5

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x429c0000    # 78.0f

    invoke-static {v4, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v12, v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v4, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v13, v4

    const/4 v4, 0x0

    move v14, v4

    .line 3445
    :goto_0
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->rows:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v14, v4, :cond_2

    .line 3446
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->rows:Ljava/util/List;

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Lru/stalker/anomaly/ShopPage$Row;

    .line 3447
    iget v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->rowH:I

    mul-int v6, v14, v4

    int-to-float v6, v6

    int-to-float v4, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    add-float/2addr v6, v4

    .line 3448
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->lp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$Stats;->lp:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->ascent()F

    move-result v8

    add-float/2addr v4, v8

    div-float/2addr v4, v7

    sub-float v4, v6, v4

    .line 3449
    iget-object v8, v15, Lru/stalker/anomaly/ShopPage$Row;->label:Ljava/lang/String;

    invoke-static {v8}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$Stats;->lp:Landroid/text/TextPaint;

    const/4 v10, 0x0

    invoke-virtual {v1, v8, v10, v4, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3450
    iget v8, v15, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    cmpg-float v8, v8, v10

    if-gez v8, :cond_0

    .line 3452
    new-instance v6, Landroid/text/TextPaint;

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$Stats;->vp:Landroid/text/TextPaint;

    invoke-direct {v6, v7}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 3453
    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3454
    iget-object v7, v15, Lru/stalker/anomaly/ShopPage$Row;->value:Ljava/lang/String;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v7, v6, v3, v8}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3455
    invoke-static {v7}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v5, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v19, v3

    move/from16 v16, v12

    move/from16 v17, v13

    goto/16 :goto_2

    .line 3458
    :cond_0
    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v8

    div-float v7, v13, v7

    sub-float v9, v6, v7

    add-float v10, v5, v12

    add-float/2addr v6, v7

    invoke-virtual {v8, v5, v9, v10, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3459
    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v8

    const v10, -0xdbe2e9

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 3460
    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v8

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-virtual {v1, v8, v7, v7, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3461
    iget v8, v15, Lru/stalker/anomaly/ShopPage$Row;->frac:F

    mul-float/2addr v8, v12

    iget v10, v0, Lru/stalker/anomaly/ShopPage$Stats;->grow:F

    mul-float/2addr v8, v10

    invoke-static {v13, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 3462
    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v10

    add-float/2addr v8, v5

    invoke-virtual {v10, v5, v9, v8, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3463
    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move v9, v4

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v10, v15, Lru/stalker/anomaly/ShopPage$Row;->color:I

    const v11, 0x3f0ccccd    # 0.55f

    invoke-static {v10, v11}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v10

    move v11, v9

    move v9, v10

    iget v10, v15, Lru/stalker/anomaly/ShopPage$Row;->color:I

    move/from16 v16, v11

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v17, v6

    const/4 v6, 0x0

    move/from16 v18, v7

    move v7, v8

    const/4 v8, 0x0

    move-object/from16 v19, v17

    move/from16 v17, v13

    move-object/from16 v13, v19

    move/from16 v19, v3

    move/from16 v3, v16

    move/from16 v16, v12

    move/from16 v12, v18

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3464
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v1, v4, v12, v12, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3465
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3466
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$Stats;->vp:Landroid/text/TextPaint;

    iget v6, v15, Lru/stalker/anomaly/ShopPage$Row;->color:I

    const v7, -0x1168b1

    if-ne v6, v7, :cond_1

    const v6, -0xe1906

    goto :goto_1

    :cond_1
    iget v6, v15, Lru/stalker/anomaly/ShopPage$Row;->color:I

    :goto_1
    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 3467
    iget-object v4, v15, Lru/stalker/anomaly/ShopPage$Row;->value:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$Stats;->vp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v2, v3, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v14, v14, 0x1

    move/from16 v12, v16

    move/from16 v13, v17

    move/from16 v3, v19

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 3438
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iget-object p2, p0, Lru/stalker/anomaly/ShopPage$Stats;->rows:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget v0, p0, Lru/stalker/anomaly/ShopPage$Stats;->rowH:I

    mul-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/ShopPage$Stats;->setMeasuredDimension(II)V

    return-void
.end method
