.class final Lru/stalker/anomaly/ShopPage$GiftBanner;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "GiftBanner"
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/content/Context;)V
    .locals 0

    .line 3289
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ShopPage$GiftBanner;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 3291
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopPage;)V

    .line 3292
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$GiftBanner;->getWidth()I

    move-result v2

    int-to-float v6, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$GiftBanner;->getHeight()I

    move-result v2

    int-to-float v11, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v12, v2

    .line 3293
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v13, v6, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3294
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3295
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v3, Landroid/graphics/LinearGradient;

    const v4, -0xdfe9f8

    const v5, -0xedf1f8

    const v7, -0xc5dbf0

    filled-new-array {v7, v4, v5}, [I

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move v7, v6

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3296
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v12, v12, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3297
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetphase(Lru/stalker/anomaly/ShopPage;)F

    move-result v2

    float-to-double v2, v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v2, v8

    add-float v9, v2, v8

    .line 3298
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v14, Landroid/graphics/RadialGradient;

    const v3, 0x3f333333    # 0.7f

    mul-float v15, v11, v3

    const/high16 v10, 0x40000000    # 2.0f

    div-float v16, v11, v10

    const v3, 0x3fa66666    # 1.3f

    mul-float v17, v11, v3

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v3, v9

    const/high16 v4, 0x3e800000    # 0.25f

    add-float/2addr v3, v4

    const v5, -0x1f85d0

    invoke-static {v5, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    const v6, 0xe07a30

    filled-new-array {v3, v6}, [I

    move-result-object v18

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v14 .. v20}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3300
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v12, v12, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3301
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v14, v11, v2

    .line 3303
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3304
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    sub-float v3, v15, v14

    const v18, 0x3e99999a    # 0.3f

    mul-float v6, v14, v18

    sub-float v6, v16, v6

    move/from16 v19, v4

    add-float v4, v15, v14

    move/from16 v20, v5

    add-float v5, v16, v14

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3305
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3306
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, -0xf5fb0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3307
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    const v3, 0x3f933333    # 1.15f

    mul-float/2addr v3, v14

    sub-float v4, v15, v3

    const/high16 v6, 0x3f400000    # 0.75f

    mul-float v21, v14, v6

    move v6, v3

    sub-float v3, v16, v21

    add-float/2addr v6, v15

    mul-float v19, v19, v14

    sub-float v8, v16, v19

    invoke-virtual {v2, v4, v3, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3308
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v8

    invoke-virtual {v1, v2, v4, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3309
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v4, -0xf2d01

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v14

    move v4, v2

    sub-float v2, v15, v4

    add-float/2addr v4, v15

    .line 3310
    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move/from16 v8, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 3311
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3312
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3313
    new-instance v2, Landroid/graphics/RectF;

    sub-float v1, v15, v21

    const v3, 0x3faccccd    # 1.35f

    mul-float/2addr v3, v14

    sub-float v3, v16, v3

    const v4, 0x3f266666    # 0.65f

    mul-float/2addr v14, v4

    sub-float v14, v16, v14

    invoke-direct {v2, v1, v3, v15, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move v1, v3

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x43660000    # 230.0f

    const/4 v5, 0x0

    move/from16 v17, v10

    move v10, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 3314
    new-instance v2, Landroid/graphics/RectF;

    add-float v1, v15, v21

    invoke-direct {v2, v15, v10, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    const/high16 v3, -0x3db80000    # -50.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 3315
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3316
    new-instance v2, Landroid/text/TextPaint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/TextPaint;-><init>(I)V

    .line 3317
    sget-object v4, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 3318
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    const v4, 0x3e0f5c29    # 0.14f

    .line 3319
    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const v4, -0x1f5fb0

    .line 3320
    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 3322
    const-string v4, "\u041f\u041e\u0414\u0410\u0420\u041e\u041a \u0414\u041b\u042f \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v11

    invoke-virtual {v1, v4, v8, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3323
    invoke-virtual {v2, v13}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 3324
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    const v4, -0xe1906

    .line 3325
    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 3327
    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v3}, Landroid/text/TextPaint;-><init>(I)V

    .line 3328
    sget-object v3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 3329
    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v5, 0x41580000    # 13.5f

    invoke-static {v3, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3330
    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v10, 0x41b00000    # 22.0f

    invoke-static {v6, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    .line 3331
    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetgiftNick(Lru/stalker/anomaly/ShopPage;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_0

    const-string v6, ""

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetgiftNick(Lru/stalker/anomaly/ShopPage;)Ljava/lang/String;

    move-result-object v6

    :goto_0
    sub-float v10, v7, v8

    sub-float/2addr v10, v5

    iget-object v13, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v14, 0x41a00000    # 20.0f

    invoke-static {v13, v14}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v13

    int-to-float v13, v13

    sub-float/2addr v10, v13

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v6, v2, v10, v13}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v10, 0x3f4ccccd    # 0.8f

    mul-float/2addr v10, v11

    invoke-virtual {v1, v6, v8, v10, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3332
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v6, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v7, v6

    sub-float/2addr v6, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v5, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v16, v5

    iget-object v13, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v13, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v7, v8

    iget-object v13, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v13, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v13

    int-to-float v13, v13

    add-float v13, v16, v13

    invoke-virtual {v2, v6, v5, v8, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3333
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3334
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3335
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v5, -0x95afd0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3336
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v8, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-virtual {v1, v2, v5, v8, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3337
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, -0x273718

    .line 3338
    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 3339
    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3340
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v8

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v10

    add-float/2addr v8, v10

    div-float v8, v8, v17

    sub-float/2addr v5, v8

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3341
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3342
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3343
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, 0x3f0ccccd    # 0.55f

    mul-float v9, v9, v18

    add-float/2addr v9, v3

    const v3, -0x1f85d0

    invoke-static {v3, v9}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3344
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v7, v6

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v11, v4

    invoke-virtual {v2, v3, v5, v6, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3345
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v12, v12, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3346
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$GiftBanner;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3347
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$GiftBanner;->isShown()Z

    move-result v1

    if-eqz v1, :cond_1

    const-wide/16 v1, 0x32

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ShopPage$GiftBanner;->postInvalidateDelayed(J)V

    :cond_1
    return-void
.end method
