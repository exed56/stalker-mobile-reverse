.class final Lru/stalker/anomaly/AvatarForge$StyleChip;
.super Landroid/view/View;
.source "AvatarForge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/AvatarForge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StyleChip"
.end annotation


# instance fields
.field final i:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/AvatarForge;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/AvatarForge;Landroid/content/Context;I)V
    .locals 0

    .line 584
    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    .line 585
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 581
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    .line 582
    new-instance p1, Landroid/text/TextPaint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$StyleChip;->tp:Landroid/text/TextPaint;

    .line 586
    iput p3, p0, Lru/stalker/anomaly/AvatarForge$StyleChip;->i:I

    .line 587
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/AvatarForge$StyleChip;->setClickable(Z)V

    .line 588
    sget-object p2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 589
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 593
    sget-object v2, Lru/stalker/anomaly/AvatarForge;->STYLES:[Ljava/lang/String;

    iget v3, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->i:I

    aget-object v2, v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v3}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetstyle(Lru/stalker/anomaly/AvatarForge;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 594
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$StyleChip;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$StyleChip;->getHeight()I

    move-result v4

    int-to-float v9, v4

    .line 595
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v5, v13}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v6, v13}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v7, v13}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v7

    int-to-float v7, v7

    sub-float v7, v3, v7

    iget-object v8, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v8, v13}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v9, v8

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 596
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 597
    iget-object v14, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    if-eqz v2, :cond_0

    const v6, -0x33b5d9f8    # -5.2992032E7f

    goto :goto_0

    :cond_0
    const v6, -0x66ebeff7

    :goto_0
    move v10, v6

    if-eqz v2, :cond_1

    const v6, -0x11e1eefc

    goto :goto_1

    :cond_1
    const v6, -0x33f5f7fa    # -3.6184088E7f

    :goto_1
    move v11, v6

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 598
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v7, v6}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 599
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 600
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 601
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    iget-object v8, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    const/high16 v10, 0x40000000    # 2.0f

    if-eqz v2, :cond_2

    move v13, v10

    :cond_2
    invoke-static {v8, v13}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 602
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_3

    const/16 v8, -0x65b9

    goto :goto_2

    :cond_3
    const v8, 0x55ff9a47

    :goto_2
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 603
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v5, v6}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v8, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v8, v6}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v11, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v8, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 604
    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 605
    sget-object v4, Lru/stalker/anomaly/AvatarForge;->STYLES:[Ljava/lang/String;

    iget v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->i:I

    aget-object v4, v4, v5

    const-string v5, "exo"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$StyleChip;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "it_armor"

    invoke-static {v4, v5}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_3

    :cond_4
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$StyleChip;->getContext()Landroid/content/Context;

    move-result-object v4

    sget-object v5, Lru/stalker/anomaly/AvatarForge;->STYLES:[Ljava/lang/String;

    iget v8, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->i:I

    aget-object v5, v5, v8

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialArt;->patch(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    :goto_3
    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v8, v9, v5

    if-eqz v4, :cond_6

    .line 608
    iget-object v11, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    const/16 v12, 0xff

    if-eqz v2, :cond_5

    move v13, v12

    goto :goto_4

    :cond_5
    const/16 v13, 0xaa

    :goto_4
    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 609
    new-instance v11, Landroid/graphics/RectF;

    div-float v13, v3, v10

    div-float v14, v8, v10

    sub-float v15, v13, v14

    move/from16 v16, v5

    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    move/from16 v17, v10

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v5, v10}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v13, v14

    iget-object v14, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v14, v10}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v8

    invoke-direct {v11, v15, v5, v13, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 610
    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_5

    :cond_6
    move/from16 v16, v5

    move/from16 v17, v10

    .line 612
    :goto_5
    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v4}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F

    move-result v4

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v4, v5

    .line 613
    iget-object v5, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 614
    sget-object v5, Lru/stalker/anomaly/AvatarForge;->STYLE_NAMES:[Ljava/lang/String;

    iget v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->i:I

    aget-object v5, v5, v7

    .line 615
    :goto_6
    iget-object v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v8, v6}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v3, v8

    cmpl-float v7, v7, v8

    const/high16 v8, 0x40e00000    # 7.0f

    if-lez v7, :cond_7

    iget-object v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v7}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F

    move-result v7

    mul-float/2addr v7, v8

    cmpl-float v7, v4, v7

    if-lez v7, :cond_7

    iget-object v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v7}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F

    move-result v7

    mul-float v7, v7, v16

    sub-float/2addr v4, v7

    iget-object v7, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_6

    .line 616
    :cond_7
    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->tp:Landroid/text/TextPaint;

    if-eqz v2, :cond_8

    const v2, -0xe1931

    goto :goto_7

    :cond_8
    const v2, -0x58637a

    :goto_7
    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setColor(I)V

    div-float v3, v3, v17

    .line 617
    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v2, v8}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v9, v2

    iget-object v2, v0, Lru/stalker/anomaly/AvatarForge$StyleChip;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
