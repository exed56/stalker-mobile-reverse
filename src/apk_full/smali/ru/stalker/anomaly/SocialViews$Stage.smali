.class final Lru/stalker/anomaly/SocialViews$Stage;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stage"
.end annotation


# instance fields
.field private final beam:Landroid/graphics/Path;

.field private final born:J

.field coins:Z

.field private final dust:[[F

.field item:Landroid/graphics/Bitmap;

.field name:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field sub:Ljava/lang/String;

.field tier:Ljava/lang/String;

.field tierColor:I

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 9

    .line 784
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, -0x4796

    .line 775
    iput p1, p0, Lru/stalker/anomaly/SocialViews$Stage;->tierColor:I

    .line 776
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    .line 777
    new-instance p1, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    .line 778
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    .line 779
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    const/4 p1, 0x2

    .line 780
    new-array v2, p1, [I

    aput v0, v2, v1

    const/4 v0, 0x0

    const/16 v3, 0x1c

    aput v3, v2, v0

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[F

    iput-object v2, p0, Lru/stalker/anomaly/SocialViews$Stage;->dust:[[F

    .line 781
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lru/stalker/anomaly/SocialViews$Stage;->born:J

    .line 785
    new-instance v3, Ljava/util/Random;

    const-wide/16 v4, 0x7

    invoke-direct {v3, v4, v5}, Ljava/util/Random;-><init>(J)V

    .line 786
    array-length v4, v2

    move v5, v0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v2, v5

    .line 787
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v7

    aput v7, v6, v0

    .line 788
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v7

    aput v7, v6, v1

    .line 789
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v7

    const v8, 0x3f333333    # 0.7f

    mul-float/2addr v7, v8

    const v8, 0x3e99999a    # 0.3f

    add-float/2addr v7, v8

    aput v7, v6, p1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    .line 794
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 795
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 796
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 797
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 798
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getHeight()I

    move-result v1

    int-to-float v5, v1

    .line 799
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v9, v0, Lru/stalker/anomaly/SocialViews$Stage;->born:J

    sub-long/2addr v1, v9

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float v17, v1, v2

    .line 800
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/RadialGradient;

    const/high16 v2, 0x40000000    # 2.0f

    div-float v11, v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const v14, -0xf5f5f8

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v13, -0xe8f1e5

    move v10, v11

    move v11, v5

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move v11, v10

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 801
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    move v1, v2

    const/4 v2, 0x0

    move v9, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3fcccccd    # 1.6f

    mul-float v1, v1, v17

    float-to-double v1, v1

    .line 802
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v2

    const v2, 0x3f59999a    # 0.85f

    add-float/2addr v1, v2

    .line 803
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    const v3, 0x3f0f5c29    # 0.56f

    mul-float v12, v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v6, 0x3f400000    # 0.75f

    mul-float v13, v3, v6

    const/high16 v3, 0x42800000    # 64.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    const v3, 0xf08934

    or-int v14, v1, v3

    const v15, 0xe8893c

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v18, v11

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 805
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 806
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 807
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v4

    neg-float v6, v5

    const v10, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, v10

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 808
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 809
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v4

    const v6, 0x3f6b851f    # 0.92f

    mul-float/2addr v6, v5

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 810
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 811
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 812
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    move v3, v9

    new-instance v9, Landroid/graphics/LinearGradient;

    const v15, 0xfbc69a

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v6, v10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const v14, 0x24fbc69a

    move v13, v5

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 813
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->beam:Landroid/graphics/Path;

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 814
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    const v9, 0x3f570a3d    # 0.84f

    mul-float v12, v5, v9

    const v9, 0x3ec28f5c    # 0.38f

    mul-float v13, v4, v9

    const v15, 0xe8893c

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v14, 0x55e8893c

    move/from16 v11, v18

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 815
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v2, 0x3e23d70a    # 0.16f

    const/high16 v9, 0x3f800000    # 1.0f

    .line 816
    invoke-virtual {v1, v9, v2, v11, v12}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 817
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v13, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 818
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 819
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 820
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->dust:[[F

    array-length v10, v2

    const/4 v12, 0x0

    move v13, v12

    :goto_0
    if-ge v13, v10, :cond_0

    aget-object v15, v2, v13

    const/16 v16, 0x1

    .line 821
    aget v18, v15, v16

    const v19, 0x3c449ba6    # 0.012f

    mul-float v19, v19, v17

    const/16 v20, 0x2

    aget v21, v15, v20

    mul-float v19, v19, v21

    sub-float v18, v18, v19

    rem-float v18, v18, v9

    add-float v18, v18, v9

    rem-float v18, v18, v9

    .line 822
    aget v19, v15, v12

    mul-float v21, v21, v17

    const/high16 v22, 0x41100000    # 9.0f

    mul-float v22, v22, v19

    add-float v12, v21, v22

    move-object/from16 v22, v15

    const/high16 v21, 0x3f000000    # 0.5f

    float-to-double v14, v12

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v12, v14

    const v14, 0x3c23d70a    # 0.01f

    mul-float/2addr v12, v14

    add-float v19, v19, v12

    .line 823
    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    aget v14, v22, v20

    const/high16 v15, 0x43340000    # 180.0f

    mul-float/2addr v15, v14

    mul-float v23, v17, v3

    mul-float v23, v23, v14

    aget v14, v22, v16

    const/high16 v16, 0x40e00000    # 7.0f

    mul-float v14, v14, v16

    add-float v14, v23, v14

    move/from16 v23, v10

    float-to-double v9, v14

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float v9, v9, v21

    add-float v9, v9, v21

    mul-float/2addr v15, v9

    float-to-int v9, v15

    shl-int/lit8 v9, v9, 0x18

    const v10, 0xffcba0

    or-int/2addr v9, v10

    invoke-virtual {v12, v9}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v9, v19, v4

    mul-float v10, v18, v5

    .line 824
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v12

    const v14, 0x3f4ccccd    # 0.8f

    aget v15, v22, v20

    add-float/2addr v15, v14

    invoke-static {v12, v15}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v12

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v12, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    move/from16 v10, v23

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    goto :goto_0

    :cond_0
    const/high16 v21, 0x3f000000    # 0.5f

    .line 826
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->item:Landroid/graphics/Bitmap;

    const/4 v9, 0x0

    if-eqz v2, :cond_4

    .line 827
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 828
    iget-boolean v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->coins:Z

    if-eqz v2, :cond_1

    move v2, v9

    goto :goto_1

    :cond_1
    const/high16 v2, -0x3f800000    # -4.0f

    :goto_1
    mul-float v10, v5, v21

    invoke-virtual {v1, v2, v11, v10}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 829
    iget-boolean v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->coins:Z

    if-eqz v2, :cond_2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v12, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v12

    goto :goto_2

    :cond_2
    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v4

    :goto_2
    iget-boolean v12, v0, Lru/stalker/anomaly/SocialViews$Stage;->coins:Z

    if-eqz v12, :cond_3

    move v10, v2

    .line 830
    :cond_3
    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    div-float/2addr v2, v3

    sub-float v13, v11, v2

    const v14, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v14, v5

    div-float/2addr v10, v3

    sub-float v15, v14, v10

    add-float/2addr v11, v2

    add-float/2addr v14, v10

    invoke-virtual {v12, v13, v15, v11, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 831
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    const/high16 v10, -0x56000000

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 832
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/BlurMaskFilter;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v11

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v11, v12}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v11

    sget-object v12, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v10, v11, v12}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 833
    new-instance v2, Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    mul-float/2addr v11, v6

    add-float/2addr v10, v11

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->bottom:F

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v12

    const v13, 0x3df5c28f    # 0.12f

    mul-float/2addr v12, v13

    sub-float/2addr v11, v12

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->right:F

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v14

    mul-float/2addr v14, v6

    sub-float/2addr v12, v14

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->bottom:F

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->height()F

    move-result v15

    mul-float/2addr v15, v13

    add-float/2addr v14, v15

    invoke-direct {v2, v10, v11, v12, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 834
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 835
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 836
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$Stage;->item:Landroid/graphics/Bitmap;

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v7, v8}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 837
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 839
    :cond_4
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v2, v7}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    .line 840
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tier:Ljava/lang/String;

    if-eqz v7, :cond_5

    .line 841
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    sget-object v8, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 842
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v10, 0x41180000    # 9.5f

    invoke-static {v8, v10}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 843
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    const v8, 0x3e4ccccd    # 0.2f

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 844
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->tier:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    add-float/2addr v7, v8

    .line 845
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    add-float/2addr v7, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v10

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v10, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v10

    add-float/2addr v10, v2

    invoke-virtual {v8, v2, v2, v7, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 846
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    iget v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->tierColor:I

    const v10, 0xffffff

    and-int/2addr v8, v10

    const/high16 v11, 0x1a000000

    or-int/2addr v8, v11

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 847
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 848
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 849
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v8, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 850
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    iget v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->tierColor:I

    and-int/2addr v8, v10

    const/high16 v10, -0x67000000

    or-int/2addr v8, v10

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 851
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 852
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 853
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    iget v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->tierColor:I

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 854
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tier:Ljava/lang/String;

    invoke-static {v7}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    add-float/2addr v8, v2

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$Stage;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v11}, Landroid/text/TextPaint;->descent()F

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v11, v12

    div-float/2addr v11, v3

    sub-float/2addr v10, v11

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v7, v8, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 856
    :cond_5
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->name:Ljava/lang/String;

    if-eqz v7, :cond_6

    .line 857
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    sget-object v8, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 858
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    const v8, 0x3cf5c28f    # 0.03f

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 859
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v10, 0x41b80000    # 23.0f

    invoke-static {v8, v10}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 860
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    const v8, -0x1c2c14

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 861
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, -0x1000000

    invoke-virtual {v7, v8, v9, v3, v10}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 862
    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$Stage;->name:Ljava/lang/String;

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    mul-float/2addr v3, v2

    sub-float/2addr v4, v3

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v7, v8, v4, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sub-float/2addr v5, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x41880000    # 17.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    sub-float v7, v5, v7

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 863
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 864
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Stage;->sub:Ljava/lang/String;

    if-eqz v3, :cond_6

    .line 865
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x41280000    # 10.5f

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 866
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 867
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    const v6, -0x1776c4

    invoke-virtual {v3, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 868
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$Stage;->sub:Ljava/lang/String;

    sget-object v6, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v6, v4, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$Stage;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 871
    :cond_6
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Stage;->isShown()Z

    move-result v1

    if-eqz v1, :cond_7

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SocialViews$Stage;->postInvalidateDelayed(J)V

    :cond_7
    return-void
.end method
