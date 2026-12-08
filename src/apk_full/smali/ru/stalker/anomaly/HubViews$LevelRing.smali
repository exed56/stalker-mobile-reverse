.class final Lru/stalker/anomaly/HubViews$LevelRing;
.super Landroid/view/View;
.source "HubViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/HubViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LevelRing"
.end annotation


# instance fields
.field caption:Ljava/lang/String;

.field level:I

.field private final p:Landroid/graphics/Paint;

.field perLevel:I

.field private final r:Landroid/graphics/RectF;

.field private final tp:Landroid/text/TextPaint;

.field xp:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 835
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 826
    iput p1, p0, Lru/stalker/anomaly/HubViews$LevelRing;->level:I

    .line 831
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    .line 832
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, p1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    .line 833
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/HubViews$LevelRing;->r:Landroid/graphics/RectF;

    return-void
.end method

.method static levelStart(I)J
    .locals 4

    add-int/lit8 p0, p0, -0x1

    const/4 v0, 0x0

    .line 839
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-double v0, p0

    const-wide/high16 v2, 0x3ffc000000000000L    # 1.75

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    return-wide v0
.end method

.method private px(F)F
    .locals 1

    .line 837
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$LevelRing;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/HubViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 842
    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$LevelRing;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$LevelRing;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const/high16 v4, 0x40000000    # 2.0f

    div-float v9, v2, v4

    div-float v10, v3, v4

    .line 843
    iget v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->perLevel:I

    if-lez v2, :cond_0

    iget v3, v0, Lru/stalker/anomaly/HubViews$LevelRing;->level:I

    int-to-long v5, v3

    int-to-long v2, v2

    mul-long/2addr v5, v2

    goto :goto_0

    :cond_0
    iget v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->level:I

    invoke-static {v2}, Lru/stalker/anomaly/HubViews$LevelRing;->levelStart(I)J

    move-result-wide v5

    :goto_0
    move-wide v15, v5

    .line 844
    iget v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->perLevel:I

    if-lez v2, :cond_2

    iget v3, v0, Lru/stalker/anomaly/HubViews$LevelRing;->level:I

    const/16 v5, 0x32

    if-lt v3, v5, :cond_1

    goto :goto_1

    :cond_1
    int-to-long v2, v2

    add-long/2addr v2, v15

    goto :goto_2

    :cond_2
    iget v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->level:I

    const/16 v3, 0x64

    if-lt v2, v3, :cond_3

    :goto_1
    move-wide/from16 v17, v15

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Lru/stalker/anomaly/HubViews$LevelRing;->levelStart(I)J

    move-result-wide v2

    :goto_2
    move-wide/from16 v17, v2

    :goto_3
    cmp-long v19, v17, v15

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-lez v19, :cond_4

    .line 845
    iget-wide v5, v0, Lru/stalker/anomaly/HubViews$LevelRing;->xp:J

    sub-long/2addr v5, v15

    long-to-float v5, v5

    sub-long v11, v17, v15

    long-to-float v6, v11

    div-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :cond_4
    move/from16 v20, v2

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v2, v7

    div-float v5, v7, v4

    sub-float/2addr v5, v2

    const/high16 v6, 0x40400000    # 3.0f

    .line 846
    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$LevelRing;->px(F)F

    move-result v6

    sub-float v11, v5, v6

    .line 847
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$LevelRing;->r:Landroid/graphics/RectF;

    sub-float v6, v9, v11

    sub-float v8, v10, v11

    add-float v12, v9, v11

    add-float v13, v10, v11

    invoke-virtual {v5, v6, v8, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 848
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const v13, -0xf5f5f8

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v12, -0xeaebf1

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    div-float v4, v2, v4

    add-float/2addr v11, v4

    .line 849
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v11, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 850
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 851
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 852
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 853
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 854
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    const v4, 0x26ffffff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 855
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->r:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    move v4, v3

    const/high16 v3, -0x3d4c0000    # -90.0f

    move v11, v4

    const/high16 v4, 0x43b40000    # 360.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    cmpl-float v1, v20, v11

    if-lez v1, :cond_5

    .line 857
    new-instance v1, Landroid/graphics/SweepGradient;

    const v2, -0x54981

    const v3, -0x65abe6

    filled-new-array {v3, v2, v3}, [I

    move-result-object v2

    invoke-direct {v1, v9, v10, v2, v8}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 858
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v3, -0x3d4c0000    # -90.0f

    .line 859
    invoke-virtual {v2, v3, v9, v10}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 860
    invoke-virtual {v1, v2}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 861
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 862
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/BlurMaskFilter;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$LevelRing;->px(F)F

    move-result v3

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v3, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 863
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float v4, v20, v1

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3d4c0000    # -90.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 864
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 865
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->r:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 866
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_4

    :cond_5
    move-object/from16 v1, p1

    .line 868
    :goto_4
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 869
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 870
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 871
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, 0x3e3851ec    # 0.18f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 872
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, 0x3dc28f5c    # 0.095f

    mul-float/2addr v3, v7

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 873
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, -0x73798c

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 874
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->caption:Ljava/lang/String;

    if-eqz v2, :cond_6

    goto :goto_5

    :cond_6
    const-string v2, "\u0423\u0420\u041e\u0412\u0415\u041d\u042c"

    :goto_5
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v3, v7

    sub-float v3, v10, v3

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v9, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 875
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v11}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 876
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v3, v7

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 877
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 878
    iget v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->level:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v7

    add-float/2addr v3, v10

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v9, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 879
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, 0x3dae147b    # 0.085f

    mul-float/2addr v3, v7

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 880
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    const v3, -0x63697c

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    if-gtz v19, :cond_7

    .line 881
    const-string v2, "\u041c\u0410\u041a\u0421."

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_7
    iget-wide v2, v0, Lru/stalker/anomaly/HubViews$LevelRing;->xp:J

    sub-long/2addr v2, v15

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    sub-long v17, v17, v15

    invoke-static/range {v17 .. v18}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_6
    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v7, v3

    add-float/2addr v10, v7

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v9, v10, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 882
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$LevelRing;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method
