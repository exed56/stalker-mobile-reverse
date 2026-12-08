.class final Lru/stalker/anomaly/TalkOverlay$AvatarView;
.super Landroid/view/View;
.source "TalkOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TalkOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AvatarView"
.end annotation


# instance fields
.field private art:Landroid/graphics/Bitmap;

.field private key:Ljava/lang/String;

.field private letter:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private portrait:Landroid/graphics/Bitmap;

.field private final ring:Landroid/graphics/Paint;

.field spec:Ljava/lang/String;

.field final synthetic this$0:Lru/stalker/anomaly/TalkOverlay;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V
    .locals 1

    .line 597
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    .line 598
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 590
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->spec:Ljava/lang/String;

    .line 592
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->key:Ljava/lang/String;

    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->letter:Ljava/lang/String;

    .line 593
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    .line 594
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->ring:Landroid/graphics/Paint;

    .line 595
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->txt:Landroid/graphics/Paint;

    .line 599
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p2, -0x174dc6

    .line 600
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    const p1, -0xe5ebf6

    .line 601
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 602
    invoke-static {}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 603
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private unusedCircle(Landroid/graphics/Canvas;)V
    .locals 11

    .line 655
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v4, v3}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    .line 656
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_0

    .line 657
    new-instance v4, Landroid/graphics/BitmapShader;

    iget-object v5, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v4, v5, v6, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    mul-float v5, v2, v3

    .line 658
    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget-object v7, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 659
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 660
    invoke-virtual {v6, v5, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    div-float v7, v0, v3

    .line 661
    iget-object v8, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v5

    div-float/2addr v8, v3

    sub-float v8, v7, v8

    div-float v9, v1, v3

    iget-object v10, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v5

    div-float/2addr v10, v3

    sub-float v5, v9, v10

    invoke-virtual {v6, v8, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 662
    invoke-virtual {v4, v6}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 663
    iget-object v5, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 664
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v9, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 666
    :cond_0
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 667
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    const v5, -0x174dc6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    div-float v4, v0, v3

    div-float v5, v1, v3

    .line 668
    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 669
    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->txt:Landroid/graphics/Paint;

    const v7, 0x3f8ccccd    # 1.1f

    mul-float/2addr v7, v2

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 670
    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->letter:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v7, 0x3ec28f5c    # 0.38f

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    iget-object v7, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 672
    :goto_0
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->ring:Landroid/graphics/Paint;

    iget-object v5, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v5, v3}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    div-float/2addr v0, v3

    div-float/2addr v1, v3

    .line 673
    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 627
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 628
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v5, v4}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v6, v4}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v0, v6

    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v6, v4}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v1, v4

    invoke-direct {v2, v3, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 629
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v0

    int-to-float v0, v0

    .line 630
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 631
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    const v3, -0x1feff1f6

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 632
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 633
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->portrait:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    :goto_0
    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    .line 635
    new-instance v4, Landroid/graphics/BitmapShader;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v4, v1, v5, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 636
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 637
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 638
    invoke-virtual {v6, v5, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 639
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v5

    div-float/2addr v8, v3

    sub-float/2addr v7, v8

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    div-float/2addr v1, v3

    sub-float/2addr v8, v1

    invoke-virtual {v6, v7, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 640
    invoke-virtual {v4, v6}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 641
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 642
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 643
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v6

    const v7, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v7

    sub-float v6, v5, v6

    iget v8, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v10, -0x56000000

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 644
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 646
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 647
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->txt:Landroid/graphics/Paint;

    const v4, -0x174dc6

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 648
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->letter:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v6

    const v7, 0x3e3851ec    # 0.18f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 650
    :goto_1
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->ring:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v4, v3}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 651
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method setCommunity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 608
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "dolg"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x6

    goto :goto_0

    :sswitch_1
    const-string v1, "army"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x5

    goto :goto_0

    :sswitch_2
    const-string v1, "renegade"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_3
    const-string v1, "freedom"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_4
    const-string v1, "killer"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_5
    const-string v1, "bandit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    move v4, v2

    goto :goto_0

    :sswitch_6
    const-string v1, "military"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    move v4, v3

    :goto_0
    packed-switch v4, :pswitch_data_0

    goto :goto_1

    .line 609
    :pswitch_0
    const-string v0, "sh_peace_dolg"

    goto :goto_1

    .line 614
    :pswitch_1
    const-string v0, "sh_peace_renegade"

    goto :goto_1

    .line 610
    :pswitch_2
    const-string v0, "sh_peace_freedom"

    goto :goto_1

    .line 612
    :pswitch_3
    const-string v0, "sh_peace_killer"

    goto :goto_1

    .line 611
    :pswitch_4
    const-string v0, "sh_peace_bandit"

    goto :goto_1

    .line 613
    :pswitch_5
    const-string v0, "sh_peace_army"

    .line 617
    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "?"

    goto :goto_2

    :cond_8
    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->letter:Ljava/lang/String;

    .line 618
    iget-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->invalidate()V

    return-void

    .line 619
    :cond_9
    iput-object v0, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->key:Ljava/lang/String;

    .line 620
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x0

    goto :goto_3

    :cond_a
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    :goto_3
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->art:Landroid/graphics/Bitmap;

    .line 621
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->invalidate()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x54685af3 -> :sswitch_6
        -0x533aa5e0 -> :sswitch_5
        -0x436f1775 -> :sswitch_4
        -0x23fd38aa -> :sswitch_3
        -0x1d6ffefb -> :sswitch_2
        0x2dd19d -> :sswitch_1
        0x2f2346 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method

.method setPortrait(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->portrait:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->invalidate()V

    return-void
.end method
