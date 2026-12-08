.class final Lru/stalker/anomaly/ShopPage$PackTile;
.super Landroid/view/View;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PackTile"
.end annotation


# instance fields
.field private final art:Landroid/graphics/Bitmap;

.field private final big:Landroid/text/TextPaint;

.field final bonus:I

.field private final btn:Landroid/text/TextPaint;

.field final extra:I

.field final idx:I

.field private final rib:Landroid/text/TextPaint;

.field final rub:I

.field private final small:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;

.field final tok:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/content/Context;[II)V
    .locals 8

    .line 3480
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    .line 3481
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3476
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopPage$PackTile;->big:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ShopPage$PackTile;->small:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopPage$PackTile;->btn:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    const/4 v5, 0x0

    if-nez p3, :cond_0

    move v6, v5

    goto :goto_0

    .line 3482
    :cond_0
    aget v6, p3, v5

    :goto_0
    iput v6, p0, Lru/stalker/anomaly/ShopPage$PackTile;->rub:I

    if-nez p3, :cond_1

    move v6, v5

    goto :goto_1

    .line 3483
    :cond_1
    aget v6, p3, v1

    :goto_1
    iput v6, p0, Lru/stalker/anomaly/ShopPage$PackTile;->tok:I

    if-nez p3, :cond_2

    move v6, v5

    goto :goto_2

    :cond_2
    const/4 v6, 0x2

    .line 3484
    aget v6, p3, v6

    :goto_2
    iput v6, p0, Lru/stalker/anomaly/ShopPage$PackTile;->bonus:I

    const/4 v6, 0x4

    if-eqz p3, :cond_4

    .line 3485
    array-length v7, p3

    if-ge v7, v6, :cond_3

    goto :goto_3

    :cond_3
    const/4 v5, 0x3

    aget v5, p3, v5

    :cond_4
    :goto_3
    iput v5, p0, Lru/stalker/anomaly/ShopPage$PackTile;->extra:I

    .line 3486
    iput p4, p0, Lru/stalker/anomaly/ShopPage$PackTile;->idx:I

    if-gez p4, :cond_5

    .line 3487
    const-string p3, "sh_coin"

    goto :goto_4

    :cond_5
    add-int/2addr p4, v1

    invoke-static {v6, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v5, "sh_pack"

    invoke-direct {p4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_4
    invoke-static {p2, p3}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$PackTile;->art:Landroid/graphics/Bitmap;

    .line 3488
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ShopPage$PackTile;->setClickable(Z)V

    .line 3489
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41c80000    # 25.0f

    .line 3490
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p2

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0xe1906

    .line 3491
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 3492
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 3493
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, -0x1000000

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, p3, p4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 3494
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41400000    # 12.0f

    .line 3495
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x5a684e

    .line 3496
    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 3497
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3498
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41800000    # 16.0f

    .line 3499
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p2

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0xebf4e4

    .line 3500
    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setColor(I)V

    const p2, 0x3d23d70a    # 0.04f

    .line 3501
    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 3502
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3503
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41380000    # 11.5f

    .line 3504
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$msp(Lru/stalker/anomaly/ShopPage;F)F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const/16 p1, -0xb1c

    .line 3505
    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3506
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    .line 3515
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mfresh(Lru/stalker/anomaly/ShopPage;)V

    .line 3516
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$PackTile;->getWidth()I

    move-result v1

    int-to-float v7, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage$PackTile;->getHeight()I

    move-result v1

    int-to-float v12, v1

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v1

    int-to-float v5, v1

    .line 3517
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->idx:I

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-ne v1, v4, :cond_0

    move/from16 v16, v6

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    move/from16 v16, v1

    .line 3518
    :goto_0
    sget-object v1, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v4, v5, v6}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v1

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v4

    .line 3519
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v4

    sub-float v6, v7, v1

    sub-float v8, v12, v1

    invoke-virtual {v4, v1, v1, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3520
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    new-instance v8, Landroid/graphics/LinearGradient;

    if-eqz v16, :cond_1

    const v4, -0xc5d6e4

    goto :goto_1

    :cond_1
    const v4, -0xd5dde5

    :goto_1
    move v13, v4

    const v14, -0xf0f4ed

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3521
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v1

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3522
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    new-instance v17, Landroid/graphics/RadialGradient;

    const/high16 v8, 0x40000000    # 2.0f

    div-float v18, v7, v8

    const v4, 0x3e99999a    # 0.3f

    mul-float v19, v12, v4

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float v20, v7, v4

    if-eqz v16, :cond_2

    const v4, 0x55f5b27b

    goto :goto_2

    :cond_2
    const v4, 0x30f5b27b

    :goto_2
    move/from16 v21, v4

    const/16 v22, 0x0

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v17 .. v23}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v17

    move/from16 v9, v18

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3523
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetrf(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/RectF;

    move-result-object v1

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3524
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3526
    sget-object v1, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v4

    move v6, v2

    move-object v2, v4

    new-instance v4, Landroid/graphics/RectF;

    const/4 v10, 0x0

    invoke-direct {v4, v10, v10, v7, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    move v10, v6

    const/16 v6, 0xff

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v7

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v12

    .line 3527
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    .line 3528
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v11, -0x1

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 3529
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->art:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_3

    new-instance v5, Landroid/graphics/RectF;

    div-float v6, v1, v8

    sub-float v13, v9, v6

    add-float/2addr v6, v9

    add-float v14, v2, v1

    invoke-direct {v5, v13, v2, v6, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-static {v3, v4, v5, v6}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_3
    add-float v4, v2, v1

    .line 3530
    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    add-float v13, v4, v5

    .line 3531
    iget v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->idx:I

    const/high16 v14, 0x41880000    # 17.0f

    if-gez v4, :cond_4

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v4, v1

    add-float v15, v9, v4

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v1

    add-float/2addr v2, v4

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v1, v4

    .line 3533
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    const v5, -0xe9eee5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3534
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v3, v15, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3535
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    const v5, -0x84273

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3536
    iget-object v4, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const v6, 0x400ccccd    # 2.2f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v17, v1, v4

    move v3, v2

    sub-float v2, v15, v17

    add-float v4, v15, v17

    .line 3537
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move v5, v3

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v2, v3, v17

    add-float v5, v3, v17

    .line 3538
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v6

    move v4, v15

    move-object/from16 v1, p1

    move v3, v2

    move v2, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v3, v1

    .line 3539
    const-string v1, "\u0421\u0432\u043e\u044f"

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->big:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v9, v13, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3540
    const-string v1, "\u043b\u044e\u0431\u0430\u044f \u0441\u0443\u043c\u043c\u0430"

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v14}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v13, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v9, v13, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 3542
    :cond_4
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->tok:I

    int-to-long v1, v1

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->big:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v9, v13, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3543
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->tok:I

    int-to-long v1, v1

    const-string v4, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v5, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v6, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {v1, v2, v6, v4, v5}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v14}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v13, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v9, v13, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3545
    :goto_3
    new-instance v4, Landroid/graphics/RectF;

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x42500000    # 52.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v12, v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v6, v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v7, v6

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v12, v2

    invoke-direct {v4, v1, v5, v6, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3546
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    const/16 v6, 0xff

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    .line 3547
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->idx:I

    if-gez v1, :cond_5

    const-string v1, "\u0412\u0412\u0415\u0421\u0422\u0418"

    goto :goto_4

    :cond_5
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rub:I

    int-to-long v1, v1

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u20bd"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_4
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->btn:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$PackTile;->btn:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v8

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->btn:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3549
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->bonus:I

    const-string v9, "%"

    const/high16 v10, 0x40c00000    # 6.0f

    if-lez v1, :cond_6

    iget v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->extra:I

    if-eq v1, v2, :cond_6

    .line 3550
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "+"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 3551
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    invoke-virtual {v1, v12}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 3552
    new-instance v4, Landroid/graphics/RectF;

    sub-float v1, v7, v1

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v7, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v5, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v13, 0x41b00000    # 22.0f

    invoke-static {v6, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v4, v1, v2, v7, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3553
    sget-object v1, Lru/stalker/anomaly/ShopHome;->BADGE:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopPage;)Landroid/content/Context;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    const/16 v6, 0xff

    invoke-virtual/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    .line 3554
    invoke-static {v12}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v8

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3556
    :cond_6
    iget v1, v0, Lru/stalker/anomaly/ShopPage$PackTile;->extra:I

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x40400000    # 3.0f

    if-lez v1, :cond_7

    .line 3558
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0410\u041a\u0426\u0418\u042f +"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3559
    new-instance v6, Landroid/text/TextPaint;

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    invoke-direct {v6, v7}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 3560
    invoke-virtual {v6, v11}, Landroid/text/TextPaint;->setColor(I)V

    .line 3561
    invoke-virtual {v6, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v7, v4

    .line 3562
    new-instance v4, Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v11, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v11, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v12, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v12, v7

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v7

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10, v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    add-int/2addr v7, v2

    int-to-float v2, v7

    invoke-direct {v4, v9, v11, v12, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3563
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v7, -0x1aacc3

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 3564
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v7

    invoke-virtual {v3, v4, v2, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3565
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v6}, Landroid/text/TextPaint;->descent()F

    move-result v5

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v7

    add-float/2addr v5, v7

    div-float/2addr v5, v8

    sub-float/2addr v4, v5

    invoke-virtual {v3, v1, v2, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_7
    if-eqz v16, :cond_8

    .line 3568
    new-instance v1, Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/ShopPage$PackTile;->rib:Landroid/text/TextPaint;

    invoke-direct {v1, v6}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    const v6, -0xebf4e4

    .line 3569
    invoke-virtual {v1, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 3570
    const-string v6, "\u0412\u042b\u0413\u041e\u0414\u041d\u041e"

    invoke-virtual {v1, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v7, v4

    .line 3571
    new-instance v4, Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v9, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v11, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v11, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v12, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v12, v7

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v7

    iget-object v10, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v10, v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    add-int/2addr v7, v2

    int-to-float v2, v7

    invoke-direct {v4, v9, v11, v12, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3572
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v2

    const v7, -0x633496

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 3573
    iget-object v2, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7, v5}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpx(Lru/stalker/anomaly/ShopPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, v0, Lru/stalker/anomaly/ShopPage$PackTile;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpaint(Lru/stalker/anomaly/ShopPage;)Landroid/graphics/Paint;

    move-result-object v7

    invoke-virtual {v3, v4, v2, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3574
    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v1}, Landroid/text/TextPaint;->descent()F

    move-result v6

    invoke-virtual {v1}, Landroid/text/TextPaint;->ascent()F

    move-result v7

    add-float/2addr v6, v7

    div-float/2addr v6, v8

    sub-float/2addr v4, v6

    invoke-virtual {v3, v2, v5, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_8
    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 3510
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 3511
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$PackTile;->animate()Landroid/view/ViewPropertyAnimator;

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
