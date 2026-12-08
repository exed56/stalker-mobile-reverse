.class final Lru/stalker/anomaly/MercPanel$Banner;
.super Landroid/view/View;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Banner"
.end annotation


# instance fields
.field private final badge:Landroid/text/TextPaint;

.field private final big:Landroid/text/TextPaint;

.field private final pill:Landroid/text/TextPaint;

.field private final pills:[Ljava/lang/String;

.field private final small:Landroid/text/TextPaint;

.field final synthetic this$0:Lru/stalker/anomaly/MercPanel;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;)V
    .locals 6

    .line 571
    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    .line 572
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 567
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/MercPanel$Banner;->big:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/MercPanel$Banner;->small:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/MercPanel$Banner;->pill:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    .line 569
    const-string v0, "\u0411\u044c\u044e\u0442 \u0432\u0430\u0448\u0438\u0445 \u0432\u0440\u0430\u0433\u043e\u0432"

    const-string v4, "\u041f\u0435\u0440\u0435\u0445\u043e\u0434\u044f\u0442 \u043c\u0435\u0436\u0434\u0443 \u0443\u0440\u043e\u0432\u043d\u044f\u043c\u0438"

    const-string v5, "\u0418\u0434\u0443\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438"

    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/MercPanel$Banner;->pills:[Ljava/lang/String;

    .line 573
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41d00000    # 26.0f

    .line 574
    invoke-static {p1, v0}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    const v0, -0x161d13

    .line 575
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    const v4, 0x3e23d70a    # 0.16f

    .line 576
    invoke-virtual {p2, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 577
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41480000    # 12.5f

    .line 578
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x272f48

    .line 579
    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 580
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41380000    # 11.5f

    .line 581
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 582
    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 583
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41400000    # 12.0f

    .line 584
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 585
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    .line 589
    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$Banner;->getWidth()I

    move-result v1

    int-to-float v8, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$Banner;->getHeight()I

    move-result v1

    int-to-float v13, v1

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v1, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    int-to-float v11, v1

    .line 590
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v1

    const/4 v12, 0x0

    invoke-virtual {v1, v12, v12, v8, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 591
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 592
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 593
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;

    move-result-object v1

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v3

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v3, v11, v11, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 594
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 595
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v1

    const v3, -0xedf1f6

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 596
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v1

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 598
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetphase(Lru/stalker/anomaly/MercPanel;)F

    move-result v1

    float-to-double v3, v1

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v3, v5

    sub-double/2addr v5, v3

    double-to-float v1, v5

    move v3, v1

    .line 599
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    move v4, v3

    invoke-static {}, Lru/stalker/anomaly/MercPanel;->-$$Nest$sfgetbannerArt()Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v5

    const v6, 0x3d23d70a    # 0.04f

    mul-float/2addr v6, v4

    const v7, 0x3f87ae14    # 1.06f

    add-float/2addr v6, v7

    const/high16 v14, 0x3f000000    # 0.5f

    sub-float/2addr v4, v14

    const v7, 0x3e3851ec    # 0.18f

    mul-float/2addr v7, v4

    move-object v4, v5

    const v5, 0x3ed70a3d    # 0.42f

    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mdrawCover(Lru/stalker/anomaly/MercPanel;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V

    move-object v1, v2

    .line 600
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v15

    new-instance v2, Landroid/graphics/LinearGradient;

    const v3, -0xff4f6f9

    const v4, -0x3ff4f6f9

    const v5, 0x300b0907

    const/4 v6, 0x0

    filled-new-array {v3, v4, v5, v6}, [I

    move-result-object v7

    const/4 v3, 0x4

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v5, v8

    move-object v8, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move/from16 v16, v6

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v15, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 602
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 603
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v9, Landroid/graphics/LinearGradient;

    const v3, 0x3f0ccccd    # 0.55f

    move v4, v11

    mul-float v11, v13, v3

    const/high16 v15, -0x50000000

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v6, v10

    const/4 v10, 0x0

    move v7, v12

    move v8, v14

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 604
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {v1, v2, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 605
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 607
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    new-instance v17, Landroid/graphics/RadialGradient;

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x42700000    # 60.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    const v11, 0x3eb33333    # 0.35f

    mul-float v19, v13, v11

    const v11, 0x3f8ccccd    # 1.1f

    mul-float v20, v13, v11

    const v11, 0x3e99999a    # 0.3f

    const v12, -0x27bcd2

    invoke-static {v12, v11}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v11

    const/4 v14, 0x0

    filled-new-array {v11, v14}, [I

    move-result-object v21

    const/16 v22, 0x0

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v18, v10

    invoke-direct/range {v17 .. v23}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v10, v17

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 608
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 609
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 611
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v2, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    .line 612
    const-string v9, "\u0421\u0412\u041e\u0419 \u041e\u0422\u0420\u042f\u0414"

    invoke-static {v9}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v15, v0, Lru/stalker/anomaly/MercPanel$Banner;->big:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v2, v10, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 613
    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$Banner;->small:Landroid/text/TextPaint;

    sub-float v10, v5, v2

    iget-object v15, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v14, 0x42e00000    # 112.0f

    .line 614
    invoke-static {v15, v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v14

    int-to-float v14, v14

    sub-float/2addr v10, v14

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 613
    const-string v15, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0431\u043e\u0439\u0446\u043e\u0432 \u0438 \u043e\u0440\u0443\u0436\u0438\u0435 \u2014 \u043e\u043d\u0438 \u043f\u0440\u0438\u0434\u0443\u0442 \u043a \u0432\u0430\u043c \u0432 \u0438\u0433\u0440\u0435 \u0438 \u043f\u0440\u0438\u043a\u0440\u043e\u044e\u0442 \u0432 \u043b\u044e\u0431\u043e\u0439 \u0437\u0430\u0432\u0430\u0440\u0443\u0448\u043a\u0435"

    invoke-static {v15, v9, v10, v14}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v9

    .line 614
    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    .line 613
    invoke-static {v9}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v14, 0x42680000    # 58.0f

    .line 614
    invoke-static {v10, v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v14, v0, Lru/stalker/anomaly/MercPanel$Banner;->small:Landroid/text/TextPaint;

    .line 613
    invoke-virtual {v1, v9, v2, v10, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 615
    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v10, 0x42980000    # 76.0f

    invoke-static {v9, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {v10, v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    .line 616
    iget-object v14, v0, Lru/stalker/anomaly/MercPanel$Banner;->pills:[Ljava/lang/String;

    array-length v15, v14

    const/4 v8, 0x0

    :goto_0
    const/high16 v17, 0x40000000    # 2.0f

    if-ge v8, v15, :cond_1

    aget-object v12, v14, v8

    .line 617
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->pill:Landroid/text/TextPaint;

    invoke-virtual {v7, v12}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v7, v3

    add-float v3, v2, v7

    .line 618
    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11, v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v5, v11

    cmpl-float v11, v3, v11

    if-lez v11, :cond_0

    goto/16 :goto_1

    .line 619
    :cond_0
    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v11

    add-float v6, v9, v10

    invoke-virtual {v11, v2, v9, v3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 620
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    const v6, -0x5fedf0f6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 621
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v3

    div-float v6, v10, v17

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v11

    invoke-virtual {v1, v3, v6, v6, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 622
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 623
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    move/from16 v24, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v11, v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 624
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, -0x267fc9

    const v11, 0x3f0ccccd    # 0.55f

    invoke-static {v3, v11}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 625
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v6, v6, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 626
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 627
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, -0x1361a2

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 628
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    add-float v2, v24, v2

    add-float/2addr v6, v9

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v11

    invoke-virtual {v1, v2, v6, v3, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 629
    invoke-static {v12}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x41a80000    # 21.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    add-float v3, v24, v3

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->pill:Landroid/text/TextPaint;

    invoke-virtual {v11}, Landroid/text/TextPaint;->descent()F

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/MercPanel$Banner;->pill:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v11, v12

    div-float v11, v11, v17

    sub-float/2addr v6, v11

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$Banner;->pill:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v6, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 630
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v7, v2

    add-float v2, v24, v7

    add-int/lit8 v8, v8, 0x1

    const v3, 0x3f0ccccd    # 0.55f

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v11, 0x42180000    # 38.0f

    const v12, -0x27bcd2

    goto/16 :goto_0

    .line 633
    :cond_1
    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetsquad(Lru/stalker/anomaly/MercPanel;)I

    move-result v2

    if-ltz v2, :cond_2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetsquad(Lru/stalker/anomaly/MercPanel;)I

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetmaxAlive(Lru/stalker/anomaly/MercPanel;)I

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetmaxAlive(Lru/stalker/anomaly/MercPanel;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\u0414\u041e "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 634
    :goto_2
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetsquad(Lru/stalker/anomaly/MercPanel;)I

    move-result v3

    if-ltz v3, :cond_3

    const-string v3, "\u0412 \u041e\u0422\u0420\u042f\u0414\u0415"

    goto :goto_3

    :cond_3
    const-string v3, "\u0411\u041e\u0419\u0426\u041e\u0412 \u0421\u0420\u0410\u0417\u0423"

    .line 635
    :goto_3
    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v7, 0x42ac0000    # 86.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v8, 0x42380000    # 46.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v7

    int-to-float v7, v7

    sub-float v8, v5, v6

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v9, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v9, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v9

    int-to-float v9, v9

    .line 636
    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v10

    add-float v11, v8, v6

    add-float/2addr v7, v9

    invoke-virtual {v10, v8, v9, v11, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 637
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v7

    const v10, -0x3feff2f7

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 638
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v7

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v12, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v12, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v12

    int-to-float v12, v12

    iget-object v14, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v14}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v14

    invoke-virtual {v1, v7, v10, v12, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 639
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v7

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 640
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v7

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const v12, 0x3f99999a    # 1.2f

    invoke-static {v10, v12}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 641
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v7

    const v10, 0x3f4ccccd    # 0.8f

    const v12, -0x27bcd2

    invoke-static {v12, v10}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 642
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v7

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v10, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v10

    int-to-float v10, v10

    iget-object v12, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v12, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v12}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v12

    invoke-virtual {v1, v7, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 643
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v7

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 644
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x41900000    # 18.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result v10

    invoke-virtual {v7, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 645
    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    const v10, -0x161d13

    invoke-virtual {v7, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 646
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    div-float v6, v6, v17

    add-float/2addr v8, v6

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v7, 0x41b80000    # 23.0f

    invoke-static {v6, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v9

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v8, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 647
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v7, 0x41180000    # 9.5f

    invoke-static {v6, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 648
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    const/high16 v6, 0x3f800000    # 1.0f

    const v12, -0x27bcd2

    invoke-static {v12, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 649
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    const v6, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 650
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v3, v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v9, v3

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v8, v9, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 651
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->badge:Landroid/text/TextPaint;

    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 652
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 653
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 654
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v3, v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 655
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const v3, -0xc5d6e4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 656
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v3, v8}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6, v8}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7, v8}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v5, v7

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7, v8}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v13, v7

    invoke-virtual {v2, v3, v6, v5, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 657
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 658
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$Banner;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3eae147b    # 0.34f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method
