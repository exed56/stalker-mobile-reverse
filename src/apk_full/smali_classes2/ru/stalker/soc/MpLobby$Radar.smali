.class final Lru/stalker/soc/MpLobby$Radar;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Radar"
.end annotation


# instance fields
.field private final blips:[[F

.field private final p:Landroid/graphics/Paint;

.field spin:Z

.field private final t0:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 2314
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2310
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    .line 2311
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/MpLobby$Radar;->t0:J

    const/4 p1, 0x2

    .line 2312
    new-array v0, p1, [F

    fill-array-data v0, :array_0

    new-array v1, p1, [F

    fill-array-data v1, :array_1

    new-array v2, p1, [F

    fill-array-data v2, :array_2

    new-array p1, p1, [F

    fill-array-data p1, :array_3

    filled-new-array {v0, v1, v2, p1}, [[F

    move-result-object p1

    iput-object p1, p0, Lru/stalker/soc/MpLobby$Radar;->blips:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f0ccccd    # 0.55f
        0x3f19999a    # 0.6f
    .end array-data

    :array_1
    .array-data 4
        0x3e99999a    # 0.3f
        0x4019999a    # 2.4f
    .end array-data

    :array_2
    .array-data 4
        0x3f400000    # 0.75f
        0x40833333    # 4.1f
    .end array-data

    :array_3
    .array-data 4
        0x3ee66666    # 0.45f
        0x40a9999a    # 5.3f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2317
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Radar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Radar;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v6, v2, v4

    div-float v7, v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    div-float/2addr v2, v4

    const v3, 0x3f70a3d7    # 0.94f

    mul-float v8, v2, v3

    .line 2318
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/soc/MpLobby$Radar;->t0:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 2319
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2320
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    const v12, -0x491fc6

    const v4, 0x3e0f5c29    # 0.14f

    const/16 v9, 0xf0

    invoke-static {v12, v4, v9}, Lru/stalker/soc/MpLobby;->shade(IFI)I

    move-result v4

    const v13, 0x3da3d70a    # 0.08f

    invoke-static {v12, v13, v9}, Lru/stalker/soc/MpLobby;->shade(IFI)I

    move-result v10

    const v14, 0x3d0f5c29    # 0.035f

    invoke-static {v12, v14, v9}, Lru/stalker/soc/MpLobby;->shade(IFI)I

    move-result v9

    filled-new-array {v4, v10, v9}, [I

    move-result-object v9

    const/4 v4, 0x3

    new-array v10, v4, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move/from16 v20, v6

    move-object v6, v5

    move v5, v7

    move/from16 v7, v20

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2321
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v5, v8, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2322
    iget-object v3, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2323
    iget-boolean v3, v0, Lru/stalker/soc/MpLobby$Radar;->spin:Z

    const/high16 v9, 0x43b40000    # 360.0f

    if-eqz v3, :cond_0

    const/high16 v3, 0x42dc0000    # 110.0f

    mul-float/2addr v2, v3

    rem-float/2addr v2, v9

    goto :goto_0

    :cond_0
    const/high16 v2, 0x43960000    # 300.0f

    :goto_0
    move v10, v2

    .line 2324
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2325
    invoke-virtual {v1, v10, v7, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 2326
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/SweepGradient;

    const/4 v11, 0x0

    invoke-static {v12, v11}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v15

    move/from16 v16, v9

    invoke-static {v12, v11}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v9

    move/from16 v17, v11

    const/16 v11, 0x66

    invoke-static {v12, v11}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v11

    move/from16 v18, v13

    const/16 v13, 0xcc

    move/from16 v19, v14

    const v14, -0x2700a6

    invoke-static {v14, v13}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v13

    filled-new-array {v15, v9, v11, v13}, [I

    move-result-object v9

    const/4 v11, 0x4

    new-array v11, v11, [F

    fill-array-data v11, :array_1

    invoke-direct {v3, v7, v5, v9, v11}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2327
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v5, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2328
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2329
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2330
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2331
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const/16 v3, 0x55

    invoke-static {v12, v3}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2332
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const v3, 0x3c03126f    # 0.008f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2333
    new-array v2, v4, [F

    fill-array-data v2, :array_2

    move/from16 v3, v17

    :goto_1
    if-ge v3, v4, :cond_1

    aget v6, v2, v3

    mul-float/2addr v6, v8

    iget-object v9, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v5, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    sub-float v2, v7, v8

    add-float v4, v7, v8

    .line 2334
    iget-object v6, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v9, v3

    sub-float v3, v9, v8

    add-float v5, v9, v8

    .line 2335
    iget-object v6, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    move v4, v7

    move-object/from16 v1, p1

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2336
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const v2, 0x3c449ba6    # 0.012f

    mul-float v11, v8, v2

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2337
    iget-object v1, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const/16 v2, 0x99

    invoke-static {v12, v2}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v13, v17

    :goto_2
    const/16 v1, 0x48

    if-ge v13, v1, :cond_3

    mul-int/lit8 v1, v13, 0x5

    int-to-double v1, v1

    .line 2339
    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    .line 2340
    rem-int/lit8 v3, v13, 0x6

    if-nez v3, :cond_2

    const v3, 0x3f666666    # 0.9f

    goto :goto_3

    :cond_2
    const v3, 0x3f733333    # 0.95f

    .line 2341
    :goto_3
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v8

    mul-float/2addr v4, v3

    add-float v6, v7, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v8

    mul-float/2addr v4, v3

    add-float v3, v9, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v8

    add-float/2addr v4, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v8

    add-float v5, v9, v1

    move v2, v6

    iget-object v6, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_3
    move-object/from16 v1, p1

    .line 2343
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const v3, 0x3cf5c28f    # 0.03f

    mul-float/2addr v3, v8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2344
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 2345
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    mul-float v3, v8, v18

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4, v14}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 2346
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2347
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 2348
    iget-boolean v2, v0, Lru/stalker/soc/MpLobby$Radar;->spin:Z

    if-eqz v2, :cond_5

    .line 2349
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2350
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->blips:[[F

    array-length v3, v2

    move/from16 v4, v17

    :goto_4
    if-ge v4, v3, :cond_5

    aget-object v5, v2, v4

    const/4 v6, 0x1

    .line 2351
    aget v12, v5, v6

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v12

    double-to-float v12, v12

    sub-float v12, v10, v12

    rem-float v12, v12, v16

    add-float v12, v12, v16

    rem-float v12, v12, v16

    const/high16 v13, 0x43200000    # 160.0f

    cmpl-float v15, v12, v13

    if-lez v15, :cond_4

    goto :goto_5

    .line 2353
    :cond_4
    iget-object v15, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    div-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float/2addr v13, v12

    const/high16 v12, 0x437f0000    # 255.0f

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v14, v12}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v12

    invoke-virtual {v15, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 2354
    aget v12, v5, v6

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v12, v8

    aget v13, v5, v17

    mul-float/2addr v12, v13

    add-float/2addr v12, v7

    aget v6, v5, v6

    float-to-double v14, v6

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v6, v14

    mul-float/2addr v6, v8

    aget v5, v5, v17

    mul-float/2addr v6, v5

    add-float v5, v9, v6

    mul-float v6, v8, v19

    iget-object v14, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v5, v6, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_5
    add-int/lit8 v4, v4, 0x1

    const v14, -0x2700a6

    goto :goto_4

    .line 2357
    :cond_5
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2358
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2359
    iget-object v2, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    const v13, -0x2700a6

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColor(I)V

    float-to-double v2, v10

    .line 2360
    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 2361
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v8

    add-float/2addr v4, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v8

    add-float v5, v9, v2

    iget-object v6, v0, Lru/stalker/soc/MpLobby$Radar;->p:Landroid/graphics/Paint;

    move v2, v7

    move v3, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2362
    iget-boolean v1, v0, Lru/stalker/soc/MpLobby$Radar;->spin:Z

    if-nez v1, :cond_7

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Radar;->isShown()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_6

    :cond_6
    return-void

    :cond_7
    :goto_6
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Radar;->postInvalidateOnAnimation()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f733333    # 0.95f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f0ccccd    # 0.55f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method
