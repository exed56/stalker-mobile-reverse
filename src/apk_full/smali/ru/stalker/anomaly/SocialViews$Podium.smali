.class final Lru/stalker/anomaly/SocialViews$Podium;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Podium"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SocialViews$Podium$Tap;
    }
.end annotation


# instance fields
.field clans:Z

.field private final hits:[Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field tap:Lru/stalker/anomaly/SocialViews$Podium$Tap;

.field final top:[Lorg/json/JSONObject;

.field private final tp:Landroid/text/TextPaint;

.field final values:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 2657
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x3

    .line 2645
    new-array v0, p1, [Lorg/json/JSONObject;

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    .line 2646
    new-array v0, p1, [Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$Podium;->values:[Ljava/lang/String;

    .line 2650
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    .line 2651
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    .line 2652
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    .line 2653
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    filled-new-array {p1, v1, v2}, [Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Podium;->hits:[Landroid/graphics/RectF;

    .line 2654
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Podium;->path:Landroid/graphics/Path;

    .line 2658
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SocialViews$Podium;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2669
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    const/4 v12, -0x1

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 2670
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2671
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2672
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 2673
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Podium;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2674
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Podium;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Podium;->getHeight()I

    move-result v4

    int-to-float v4, v4

    .line 2675
    const-string v5, "sc_podium"

    invoke-static {v2, v5}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v3

    const/high16 v7, 0x3fe00000    # 1.75f

    mul-float/2addr v7, v4

    .line 2676
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/high16 v15, 0x3f000000    # 0.5f

    if-nez v5, :cond_0

    mul-float v6, v4, v15

    goto :goto_0

    :cond_0
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v14

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    :goto_0
    move/from16 v16, v6

    .line 2677
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    sub-float v7, v3, v14

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    sub-float v9, v4, v16

    add-float/2addr v3, v14

    div-float/2addr v3, v8

    invoke-virtual {v6, v7, v9, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2678
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v5, :cond_1

    .line 2679
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v13, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    const/4 v3, 0x3

    .line 2680
    new-array v4, v3, [F

    fill-array-data v4, :array_0

    .line 2681
    new-array v5, v3, [F

    fill-array-data v5, :array_1

    const/4 v6, 0x4

    .line 2682
    new-array v7, v6, [F

    fill-array-data v7, :array_2

    new-array v10, v6, [F

    fill-array-data v10, :array_3

    new-array v6, v6, [F

    fill-array-data v6, :array_4

    filled-new-array {v7, v10, v6}, [[F

    move-result-object v17

    const v6, -0x272320

    const v7, -0x2f75b0

    const/16 v10, -0x2d86

    .line 2683
    filled-new-array {v10, v6, v7}, [I

    move-result-object v18

    .line 2684
    invoke-static {}, Lru/stalker/anomaly/SocialViews;->phase()F

    move-result v19

    const/16 v20, 0x0

    move/from16 v6, v20

    :goto_1
    if-ge v6, v3, :cond_8

    .line 2686
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v7, v7, v6

    if-nez v7, :cond_2

    move/from16 v29, v3

    move-object/from16 v26, v4

    move-object/from16 v22, v5

    move/from16 v25, v6

    move v6, v8

    move v8, v12

    move-object v7, v13

    move/from16 v23, v14

    move/from16 v30, v15

    move v15, v9

    goto/16 :goto_6

    .line 2687
    :cond_2
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    aget v10, v4, v6

    mul-float/2addr v10, v14

    add-float v22, v7, v10

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    aget v10, v5, v6

    mul-float v11, v16, v10

    add-float/2addr v7, v11

    mul-float v10, v10, v16

    add-float/2addr v10, v9

    const v11, 0x3e4ccccd    # 0.2f

    mul-float/2addr v11, v14

    .line 2688
    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    if-nez v6, :cond_3

    const v11, 0x3f5c28f6    # 0.86f

    goto :goto_2

    :cond_3
    const v11, 0x3f3d70a4    # 0.74f

    :goto_2
    mul-float v28, v10, v11

    div-float v10, v28, v8

    sub-float/2addr v7, v10

    const/high16 v11, 0x40400000    # 3.0f

    .line 2689
    invoke-static {v2, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v11

    sub-float v23, v7, v11

    .line 2690
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->hits:[Landroid/graphics/RectF;

    aget-object v7, v7, v6

    const v11, 0x3e19999a    # 0.15f

    mul-float/2addr v11, v14

    sub-float v3, v22, v11

    sub-float v8, v23, v10

    add-float v11, v22, v11

    move/from16 v30, v15

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v7, v3, v8, v11, v15}, Landroid/graphics/RectF;->set(FFFF)V

    int-to-float v3, v6

    const v7, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v7

    add-float v3, v19, v3

    float-to-double v12, v3

    const-wide v24, 0x400921fb54442d18L    # Math.PI

    mul-double v12, v12, v24

    const-wide/high16 v24, 0x4000000000000000L    # 2.0

    mul-double v12, v12, v24

    .line 2691
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v3, v11

    mul-float v3, v3, v30

    add-float v3, v3, v30

    .line 2692
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/RadialGradient;

    const v11, 0x3f933333    # 1.15f

    mul-float v24, v28, v11

    aget v11, v18, v6

    const v12, 0xffffff

    and-int/2addr v11, v12

    const/high16 v12, 0x42400000    # 48.0f

    mul-float/2addr v3, v12

    const/high16 v12, 0x42800000    # 64.0f

    add-float/2addr v3, v12

    float-to-int v3, v3

    shl-int/lit8 v3, v3, 0x18

    or-int v25, v11, v3

    const/16 v26, 0x0

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v21 .. v27}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v21

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v11, v24

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2694
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13, v11, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2695
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2696
    new-instance v3, Landroid/graphics/RectF;

    sub-float v7, v12, v10

    add-float v11, v12, v10

    add-float v15, v13, v10

    invoke-direct {v3, v7, v8, v11, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2697
    iget-boolean v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->clans:Z

    const v15, 0x3f99999a    # 1.2f

    if-eqz v7, :cond_4

    .line 2698
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v7, v7, v6

    .line 2699
    iget v10, v3, Landroid/graphics/RectF;->left:F

    const v11, 0x3d4ccccd    # 0.05f

    mul-float v11, v11, v28

    sub-float/2addr v10, v11

    iget v11, v3, Landroid/graphics/RectF;->top:F

    const v22, 0x3dcccccd    # 0.1f

    mul-float v22, v22, v28

    sub-float v11, v11, v22

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v22

    const v23, 0x3f8ccccd    # 1.1f

    mul-float v22, v22, v23

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v15

    const-string v8, "emblem"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    move/from16 v24, v15

    const-string v15, "color"

    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    move v15, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    move/from16 v25, v6

    move v6, v3

    move v3, v10

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    move-object/from16 v26, v4

    move v4, v11

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Podium;->path:Landroid/graphics/Path;

    move/from16 v23, v22

    move-object/from16 v22, v5

    move/from16 v5, v23

    move/from16 v23, v8

    move v8, v7

    move/from16 v7, v23

    move/from16 v23, v14

    const/4 v14, 0x1

    const/16 v29, 0x3

    invoke-static/range {v1 .. v11}, Lru/stalker/anomaly/SocialViews$Hex;->draw(Landroid/graphics/Canvas;Landroid/content/Context;FFFFIILandroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/Path;)V

    const/4 v7, 0x0

    const/4 v8, -0x1

    goto :goto_3

    :cond_4
    move-object/from16 v26, v4

    move-object/from16 v22, v5

    move/from16 v25, v6

    move/from16 v23, v14

    move/from16 v24, v15

    const/4 v14, 0x1

    const/16 v29, 0x3

    move v15, v9

    .line 2702
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/SweepGradient;

    aget v6, v18, v25

    const v7, -0xc5d5f0

    const/4 v8, -0x1

    filled-new-array {v6, v8, v6, v7, v6}, [I

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v5, v12, v13, v6, v7}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v4, 0x40600000    # 3.5f

    .line 2703
    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v10, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13, v10, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2704
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2705
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2706
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v4, v4, v25

    const-string v5, "portrait"

    invoke-virtual {v4, v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-static {v1, v4, v3, v5}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_3
    const v3, 0x3e2e147b    # 0.17f

    mul-float v3, v3, v28

    const v4, 0x3eb851ec    # 0.36f

    mul-float v28, v28, v4

    add-float v4, v12, v28

    add-float v5, v13, v28

    .line 2709
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    const v9, -0xf3f4f8

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40000000    # 2.0f

    .line 2710
    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    add-float/2addr v9, v3

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2711
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    aget v10, v18, v25

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2712
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v3, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2713
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    sget-object v10, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2714
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2715
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const v10, 0x3fa66666    # 1.3f

    mul-float/2addr v3, v10

    invoke-virtual {v9, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2716
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const v9, -0xe5edfa

    invoke-virtual {v3, v9}, Landroid/text/TextPaint;->setColor(I)V

    add-int/lit8 v3, v25, 0x1

    .line 2717
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9}, Landroid/text/TextPaint;->descent()F

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v10}, Landroid/text/TextPaint;->ascent()F

    move-result v10

    add-float/2addr v9, v10

    div-float/2addr v9, v6

    sub-float/2addr v5, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v4, v5, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2718
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    aget-object v5, v17, v25

    aget v5, v5, v20

    mul-float v5, v5, v23

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    aget-object v9, v17, v25

    aget v9, v9, v14

    mul-float v9, v9, v16

    add-float/2addr v5, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    aget-object v10, v17, v25

    const/4 v11, 0x2

    aget v10, v10, v11

    mul-float v14, v23, v10

    add-float/2addr v9, v14

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Podium;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    aget-object v11, v17, v25

    aget v11, v11, v29

    mul-float v11, v11, v16

    add-float/2addr v10, v11

    invoke-direct {v3, v4, v5, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2719
    iget-boolean v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->clans:Z

    if-eqz v4, :cond_5

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v4, v4, v25

    const-string v5, "tag"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v5, v5, v25

    const-string v9, "name"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "["

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_5
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v4, v4, v25

    const-string v5, "nick"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2720
    :goto_4
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    if-nez v25, :cond_6

    const/high16 v9, 0x41700000    # 15.0f

    goto :goto_5

    :cond_6
    const/high16 v9, 0x41500000    # 13.0f

    :goto_5
    invoke-static {v2, v9}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v10

    const v11, 0x3ea3d70a    # 0.32f

    mul-float/2addr v10, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-virtual {v5, v9}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2721
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const v9, 0x3d23d70a    # 0.04f

    invoke-virtual {v5, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2722
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v9

    const v10, 0x3f570a3d    # 0.84f

    mul-float/2addr v9, v10

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v5, v9, v10}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2723
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-static {v2, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    sub-float/2addr v5, v9

    .line 2724
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const v10, -0x7f000001

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 2725
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    add-float v11, v5, v24

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v10, v11, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2726
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const v10, -0xe1e9f8

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 2727
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v9, v5, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2728
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 2729
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const/high16 v9, 0x41380000    # 11.5f

    invoke-static {v2, v9}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v9

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v10

    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v10, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-virtual {v4, v9}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2730
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    const v9, -0x33e1e9f8    # -4.1441312E7f

    invoke-virtual {v4, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 2731
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Podium;->values:[Ljava/lang/String;

    aget-object v4, v4, v25

    if-nez v4, :cond_7

    const-string v4, ""

    :cond_7
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v9}, Landroid/text/TextPaint;->getTextSize()F

    move-result v9

    const/high16 v10, 0x3fa00000    # 1.25f

    mul-float/2addr v9, v10

    add-float/2addr v5, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v3, v5, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2732
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Podium;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :goto_6
    add-int/lit8 v3, v25, 0x1

    move-object v13, v7

    move v12, v8

    move v9, v15

    move-object/from16 v5, v22

    move/from16 v14, v23

    move-object/from16 v4, v26

    move/from16 v15, v30

    move v8, v6

    move v6, v3

    move/from16 v3, v29

    goto/16 :goto_1

    .line 2734
    :cond_8
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Podium;->isShown()Z

    move-result v1

    if-eqz v1, :cond_9

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SocialViews$Podium;->postInvalidateDelayed(J)V

    :cond_9
    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3e333333    # 0.175f
        0x3f533333    # 0.825f
    .end array-data

    :array_1
    .array-data 4
        0x3cf5c28f    # 0.03f
        0x3e4ccccd    # 0.2f
        0x3eae147b    # 0.34f
    .end array-data

    :array_2
    .array-data 4
        0x3ec00000    # 0.375f
        0x3e428f5c    # 0.19f
        0x3f200000    # 0.625f
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_3
    .array-data 4
        0x3d75c28f    # 0.06f
        0x3eca3d71    # 0.395f
        0x3e91eb85    # 0.285f
        0x3f347ae1    # 0.705f
    .end array-data

    :array_4
    .array-data 4
        0x3f370a3d    # 0.715f
        0x3f0a3d71    # 0.54f
        0x3f70a3d7    # 0.94f
        0x3f4a3d71    # 0.79f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 2662
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$Podium;->tap:Lru/stalker/anomaly/SocialViews$Podium$Tap;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    .line 2663
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Podium;->top:[Lorg/json/JSONObject;

    aget-object v2, v2, v0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Podium;->hits:[Landroid/graphics/RectF;

    aget-object v2, v2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$Podium;->tap:Lru/stalker/anomaly/SocialViews$Podium$Tap;

    invoke-interface {v2, v0}, Lru/stalker/anomaly/SocialViews$Podium$Tap;->on(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2664
    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v1
.end method
