.class final Lru/stalker/anomaly/SocialViews$Pips;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pips"
.end annotation


# instance fields
.field days:I

.field private final p:Landroid/graphics/Paint;

.field total:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 2564
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x7

    .line 2561
    iput p1, p0, Lru/stalker/anomaly/SocialViews$Pips;->total:I

    .line 2562
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2567
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pips;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2568
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pips;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$Pips;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget v6, v0, Lru/stalker/anomaly/SocialViews$Pips;->total:I

    add-int/lit8 v7, v6, -0x1

    int-to-float v7, v7

    mul-float/2addr v7, v4

    sub-float/2addr v5, v7

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 2569
    iget v6, v0, Lru/stalker/anomaly/SocialViews$Pips;->days:I

    const/4 v7, 0x0

    if-gtz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    add-int/lit8 v6, v6, -0x1

    iget v8, v0, Lru/stalker/anomaly/SocialViews$Pips;->total:I

    rem-int/2addr v6, v8

    add-int/lit8 v6, v6, 0x1

    .line 2570
    :goto_0
    iget v8, v0, Lru/stalker/anomaly/SocialViews$Pips;->total:I

    if-ge v7, v8, :cond_3

    const/high16 v8, 0x40000000    # 2.0f

    div-float v9, v5, v8

    int-to-float v10, v7

    add-float v11, v5, v4

    mul-float/2addr v10, v11

    add-float/2addr v10, v9

    div-float v8, v3, v8

    if-ge v7, v6, :cond_1

    .line 2573
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/RadialGradient;

    const v13, 0x3e19999a    # 0.15f

    mul-float/2addr v13, v5

    move v14, v13

    sub-float v13, v10, v14

    sub-float v14, v8, v14

    const v15, 0x3f333333    # 0.7f

    mul-float/2addr v15, v5

    const v17, -0x4ea2e7

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, -0x54981

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2574
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2575
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_1

    .line 2577
    :cond_1
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    const v12, -0xf4f5f8

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 2578
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2580
    :goto_1
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2581
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v2, v12}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2582
    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    if-ge v7, v6, :cond_2

    const v12, -0x3304345c

    goto :goto_2

    :cond_2
    const v12, 0x55e8893c

    :goto_2
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v11, 0x3f000000    # 0.5f

    .line 2583
    invoke-static {v2, v11}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v11

    sub-float/2addr v9, v11

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2584
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$Pips;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method
