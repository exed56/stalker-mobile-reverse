.class final Lru/stalker/soc/MpLobby$SkinCard;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SkinCard"
.end annotation


# instance fields
.field big:Z

.field final desc:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field owned:Z

.field private final paint:Landroid/graphics/Paint;

.field final price:I

.field final rank:Ljava/lang/String;

.field private final rect:Landroid/graphics/RectF;

.field private final shot:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lru/stalker/soc/MpLobby;

.field worn:Z


# direct methods
.method constructor <init>(Lru/stalker/soc/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 9

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    move-object/from16 v7, p7

    .line 2491
    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/MpLobby$SkinCard;-><init>(Lru/stalker/soc/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method

.method constructor <init>(Lru/stalker/soc/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 1

    .line 2494
    iput-object p1, p0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    .line 2495
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2487
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    .line 2488
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    .line 2496
    iput-boolean p8, p0, Lru/stalker/soc/MpLobby$SkinCard;->big:Z

    .line 2497
    iput-object p3, p0, Lru/stalker/soc/MpLobby$SkinCard;->id:Ljava/lang/String;

    .line 2498
    iput-object p4, p0, Lru/stalker/soc/MpLobby$SkinCard;->name:Ljava/lang/String;

    .line 2499
    iput-object p5, p0, Lru/stalker/soc/MpLobby$SkinCard;->desc:Ljava/lang/String;

    .line 2500
    iput p6, p0, Lru/stalker/soc/MpLobby$SkinCard;->price:I

    .line 2501
    iput-object p7, p0, Lru/stalker/soc/MpLobby$SkinCard;->rank:Ljava/lang/String;

    .line 2502
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "soc__skin_"

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "drawable"

    const-string p5, "ru.stalker.soc"

    invoke-virtual {p1, p3, p4, p5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    .line 2506
    new-instance p3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    if-eqz p8, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    const/4 p4, 0x2

    .line 2507
    :goto_0
    iput p4, p3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 2508
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {p2, p1, p3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    :cond_1
    const/4 p1, 0x0

    .line 2510
    :goto_1
    iput-object p1, p0, Lru/stalker/soc/MpLobby$SkinCard;->shot:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2514
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$SkinCard;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$SkinCard;->getHeight()I

    move-result v2

    int-to-float v12, v2

    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    int-to-float v2, v2

    .line 2515
    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/soc/MpLobby;->-$$Nest$smrankColor(Ljava/lang/String;)I

    move-result v4

    .line 2516
    const-string v5, "legend"

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const-string v5, "elite"

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    iget v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->price:I

    const/4 v6, 0x0

    if-lez v5, :cond_0

    const/4 v5, 0x1

    move/from16 v18, v5

    goto :goto_0

    :cond_0
    move/from16 v18, v6

    .line 2517
    :goto_0
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v8, v7, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2518
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2519
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move v9, v8

    new-instance v8, Landroid/graphics/LinearGradient;

    const v14, -0xedeae9

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v10, v9

    const/4 v9, 0x0

    move v11, v10

    const/4 v10, 0x0

    move v13, v11

    const/4 v11, 0x0

    move/from16 v19, v13

    const v13, -0xddd8d5

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2520
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2, v2, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v8, 0x40000000    # 2.0f

    if-eqz v18, :cond_3

    .line 2523
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/RadialGradient;

    div-float v21, v7, v8

    const v9, 0x3f1eb852    # 0.62f

    mul-float v22, v12, v9

    invoke-static {v7, v12}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float v23, v10, v9

    if-eqz v16, :cond_1

    const/16 v9, 0x66

    goto :goto_1

    :cond_1
    if-eqz v17, :cond_2

    const/16 v9, 0x4c

    goto :goto_1

    :cond_2
    const/16 v9, 0x30

    :goto_1
    invoke-static {v4, v9}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v24

    .line 2524
    invoke-static {v4, v6}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v25

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v20 .. v26}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v6, v20

    .line 2523
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2525
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2, v2, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2527
    :cond_3
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2528
    iget-boolean v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->big:Z

    if-eqz v5, :cond_4

    const/4 v10, 0x0

    goto :goto_2

    :cond_4
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-static {v5, v6}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v5

    int-to-float v5, v5

    move v10, v5

    .line 2529
    :goto_2
    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->shot:Landroid/graphics/Bitmap;

    const/high16 v13, 0x40800000    # 4.0f

    if-eqz v5, :cond_5

    .line 2530
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->shot:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 2531
    iget-object v15, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v15, v13}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v15

    int-to-float v15, v15

    sub-float v15, v7, v15

    const v19, 0xffffff

    sub-float v11, v12, v10

    iget-object v14, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v14, v3}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v14

    int-to-float v14, v14

    sub-float v14, v11, v14

    div-float/2addr v15, v5

    div-float v3, v14, v6

    .line 2532
    invoke-static {v15, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v5, v3

    mul-float/2addr v6, v3

    sub-float v3, v7, v5

    div-float/2addr v3, v8

    .line 2534
    iget-object v15, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v15, v13}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v15

    int-to-float v15, v15

    sub-float/2addr v14, v6

    add-float/2addr v15, v14

    .line 2535
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2536
    iget-object v14, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v14, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v14

    int-to-float v14, v14

    iget-object v13, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v13, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v13

    int-to-float v13, v13

    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v9, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v9

    int-to-float v9, v9

    sub-float v9, v7, v9

    invoke-virtual {v1, v14, v13, v9, v11}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2537
    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->shot:Landroid/graphics/Bitmap;

    new-instance v11, Landroid/graphics/RectF;

    add-float/2addr v5, v3

    add-float/2addr v6, v15

    invoke-direct {v11, v3, v15, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v9, v5, v11, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2538
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    move v13, v2

    move/from16 v20, v4

    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v21, 0x40c00000    # 6.0f

    goto/16 :goto_3

    :cond_5
    const v19, 0xffffff

    .line 2541
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    and-int v5, v4, v19

    const/high16 v6, 0x40000000    # 2.0f

    or-int/2addr v5, v6

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    div-float v9, v7, v8

    .line 2542
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v3, v5}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v5, v12, v10

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v6, v11}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v6, v5

    add-float/2addr v6, v3

    const v13, 0x3dcccccd    # 0.1f

    mul-float/2addr v13, v5

    .line 2543
    iget-object v14, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v6, v13, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2544
    new-instance v6, Landroid/graphics/RectF;

    const v13, 0x3e2e147b    # 0.17f

    mul-float/2addr v13, v5

    sub-float v14, v9, v13

    const/high16 v15, 0x3e800000    # 0.25f

    mul-float/2addr v15, v5

    add-float/2addr v15, v3

    add-float/2addr v13, v9

    const v20, 0x3f2e147b    # 0.68f

    mul-float v20, v20, v5

    add-float v8, v3, v20

    invoke-direct {v6, v14, v15, v13, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v8, v13}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v14, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v14, v13}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v14

    int-to-float v14, v14

    iget-object v15, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v8, v14, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v6, 0x3e051eb8    # 0.13f

    mul-float v8, v5, v6

    move v6, v2

    sub-float v2, v9, v8

    const v14, 0x3f28f5c3    # 0.66f

    mul-float/2addr v14, v5

    add-float/2addr v14, v3

    const v15, 0x3cf5c28f    # 0.03f

    mul-float/2addr v15, v5

    move/from16 v20, v4

    sub-float v4, v9, v15

    add-float/2addr v5, v3

    move v3, v6

    .line 2545
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move/from16 v21, v13

    move v13, v3

    move v3, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-float v2, v9, v15

    add-float v4, v9, v8

    .line 2546
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_3
    if-eqz v16, :cond_7

    .line 2549
    iget-boolean v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->big:Z

    if-nez v2, :cond_7

    .line 2550
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xd48

    rem-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x45548000    # 3400.0f

    div-float/2addr v2, v3

    const v3, 0x3ed70a3d    # 0.42f

    cmpg-float v4, v2, v3

    if-gez v4, :cond_6

    neg-float v4, v7

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v4, v5

    const v5, 0x4019999a    # 2.4f

    mul-float/2addr v5, v7

    div-float/2addr v2, v3

    mul-float/2addr v5, v2

    add-float v26, v4, v5

    .line 2553
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    new-instance v25, Landroid/graphics/LinearGradient;

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v7

    add-float v28, v26, v3

    const v3, 0x3f19999a    # 0.6f

    mul-float v29, v12, v3

    const v3, 0x46fff2c8

    move/from16 v4, v19

    filled-new-array {v4, v3, v4}, [I

    move-result-object v30

    const/16 v31, 0x0

    sget-object v32, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v27, 0x0

    invoke-direct/range {v25 .. v32}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v25

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2555
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v13, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2556
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    .line 2558
    :goto_4
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$SkinCard;->postInvalidateOnAnimation()V

    goto :goto_5

    :cond_7
    const/4 v5, 0x0

    .line 2560
    :goto_5
    iget-boolean v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->big:Z

    const v3, -0xb3269c

    const/high16 v4, 0x3f000000    # 0.5f

    const v6, -0xd4dcd

    const/high16 v8, 0x40a00000    # 5.0f

    const/high16 v9, 0x41200000    # 10.0f

    if-nez v2, :cond_10

    .line 2561
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move v14, v8

    new-instance v8, Landroid/graphics/LinearGradient;

    sub-float v19, v12, v10

    iget-object v10, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v15, 0x41900000    # 18.0f

    invoke-static {v10, v15}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v10

    int-to-float v10, v10

    sub-float v10, v19, v10

    move/from16 v23, v14

    const/high16 v14, -0x10000000

    move/from16 v25, v15

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v26, v9

    const/4 v9, 0x0

    move/from16 v27, v11

    const/4 v11, 0x0

    move/from16 v28, v13

    const/4 v13, 0x0

    move/from16 v5, v25

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2562
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v2, v5}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v19, v2

    move v8, v6

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move v9, v3

    move v3, v2

    const/4 v2, 0x0

    move v10, v5

    move v11, v8

    move v5, v12

    move/from16 v13, v28

    move v8, v4

    move v4, v7

    move/from16 v7, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v12, v4

    .line 2563
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2564
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const v4, -0x17110e

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2565
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v3, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2566
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2567
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v2, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    int-to-float v2, v2

    .line 2568
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2569
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->name:Ljava/lang/String;

    sget-object v6, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 2570
    :goto_6
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    iget-object v15, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v15, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v15

    int-to-float v15, v15

    sub-float v15, v12, v15

    cmpl-float v6, v6, v15

    if-lez v6, :cond_8

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    cmpl-float v6, v2, v6

    if-lez v6, :cond_8

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v2, v6

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v4, -0x17110e

    goto :goto_6

    :cond_8
    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v12, v2

    .line 2571
    iget-object v15, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x41800000    # 16.0f

    invoke-static {v15, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v14

    int-to-float v14, v14

    sub-float v14, v5, v14

    iget-object v15, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2573
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-object v14, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v14, v15}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2574
    iget-boolean v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->worn:Z

    if-eqz v3, :cond_9

    .line 2575
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2576
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v3, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v5, v3

    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const-string v8, "\u041d\u0410\u0414\u0415\u0422\u0410"

    invoke-virtual {v1, v8, v6, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_9
    const/high16 v14, 0x40a00000    # 5.0f

    .line 2577
    iget-boolean v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->owned:Z

    if-eqz v3, :cond_b

    .line 2578
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const v8, -0x655852

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2579
    iget v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->price:I

    if-lez v3, :cond_a

    const-string v3, "\u041a\u0423\u041f\u041b\u0415\u041d\u0410"

    goto :goto_7

    :cond_a
    const-string v3, "\u041d\u0410\u0414\u0415\u0422\u042c"

    :goto_7
    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v8, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v5, v8

    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_8

    .line 2581
    :cond_b
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 2582
    iget v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->price:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0416\u0415\u0422\u041e\u041d\u041e\u0412"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2583
    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v8, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v5, v8

    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_8
    if-eqz v18, :cond_e

    if-eqz v16, :cond_c

    .line 2587
    const-string v3, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410"

    goto :goto_9

    :cond_c
    if-eqz v17, :cond_d

    const-string v3, "\u042d\u041b\u0418\u0422\u0410"

    goto :goto_9

    :cond_d
    const-string v3, "\u041e\u0421\u041e\u0411\u0410\u042f"

    .line 2588
    :goto_9
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v9, 0x41080000    # 8.5f

    invoke-static {v8, v9}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2589
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2590
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    .line 2591
    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const/16 v9, 0xe6

    invoke-static {v7, v9}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2592
    new-instance v8, Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v9, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v11, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v11, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v11, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v11, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v6

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v15}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v11, v6

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x41a80000    # 21.0f

    invoke-static {v6, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v8, v9, v4, v11, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v4, v2}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v2}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v9, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v4, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2593
    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const v6, -0xf4f3f3

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2594
    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v4, v6}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v10}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2596
    :cond_e
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2597
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v4, v15}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2598
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    if-eqz v18, :cond_f

    move v4, v7

    goto :goto_a

    :cond_f
    const v4, -0x17110e

    :goto_a
    const/16 v6, 0xcc

    invoke-static {v4, v6}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2599
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v12, v3

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v4, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v19, v4

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const-string v8, "3D"

    invoke-virtual {v1, v8, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2600
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_b

    :cond_10
    move v15, v9

    move v5, v12

    const/high16 v2, 0x40000000    # 2.0f

    move v12, v7

    move/from16 v7, v20

    .line 2603
    :goto_b
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2604
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 2605
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v4, v15}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v15}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v12, v6

    iget-object v8, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v8, v9}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v8

    int-to-float v8, v8

    const/4 v10, 0x0

    invoke-direct {v3, v4, v10, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v4, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v10, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v6, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2606
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2607
    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->worn:Z

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz v4, :cond_11

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v4, v2}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    :goto_c
    int-to-float v2, v2

    goto :goto_d

    :cond_11
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    if-eqz v16, :cond_12

    const v4, 0x3fcccccd    # 1.6f

    invoke-static {v2, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    goto :goto_c

    :cond_12
    invoke-static {v2, v10}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    goto :goto_c

    :goto_d
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2608
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->worn:Z

    if-eqz v3, :cond_13

    const v3, -0xb3269c

    goto :goto_e

    :cond_13
    if-eqz v16, :cond_14

    const/16 v3, 0xd0

    const v11, -0xd4dcd

    invoke-static {v11, v3}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v3

    goto :goto_e

    :cond_14
    if-eqz v17, :cond_15

    const/16 v3, 0x90

    invoke-static {v7, v3}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v3

    goto :goto_e

    :cond_15
    const v3, 0x30ffffff

    :goto_e
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2609
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 2610
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v13, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v16, :cond_16

    .line 2611
    iget-boolean v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->worn:Z

    if-nez v2, :cond_16

    .line 2613
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const v4, 0x400ccccd    # 2.2f

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2614
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const v11, -0xd4dcd

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 2615
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v2, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    int-to-float v7, v2

    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v2, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v3, v5, v2

    sub-float v5, v3, v7

    .line 2616
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move v4, v2

    move/from16 v33, v5

    move v5, v3

    move/from16 v3, v33

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v11, v3

    move v3, v5

    add-float v4, v2, v7

    .line 2617
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v2, v12, v2

    sub-float v1, v2, v7

    .line 2618
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move v4, v2

    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v2, v4

    .line 2619
    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2621
    :cond_16
    iget-boolean v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->owned:Z

    if-nez v1, :cond_17

    iget-boolean v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->big:Z

    if-nez v1, :cond_17

    .line 2623
    iget-object v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2624
    iget-object v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const v3, 0x3fb33333    # 1.4f

    invoke-static {v2, v3}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2625
    iget-object v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const v11, -0xd4dcd

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 2626
    iget-object v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {v1, v2}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v7, v12, v1

    iget-object v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v1, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v1

    int-to-float v11, v1

    .line 2627
    new-instance v2, Landroid/graphics/RectF;

    iget-object v1, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v1, v3}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v7, v1

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v4, v14}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v11, v4

    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v5, v3}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v7

    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v5, v9}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v11

    invoke-direct {v2, v1, v4, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x43340000    # 180.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 2628
    iget-object v2, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2629
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v4, 0x40b00000    # 5.5f

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v7, v3

    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v5, v10}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v11, v5

    iget-object v6, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v6, v4}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v7, v4

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-static {v4, v6}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v11, v4

    invoke-direct {v2, v3, v5, v7, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v3, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/soc/MpLobby$SkinCard;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v4, v8}, Lru/stalker/soc/MpLobby;->-$$Nest$mpx(Lru/stalker/soc/MpLobby;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/soc/MpLobby$SkinCard;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_17
    return-void
.end method
