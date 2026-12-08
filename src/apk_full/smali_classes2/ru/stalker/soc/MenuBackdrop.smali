.class final Lru/stalker/soc/MenuBackdrop;
.super Landroid/view/View;
.source "MenuBackdrop.java"


# static fields
.field static final BG:I = -0xf4f4f8

.field private static final EMBERS:I = 0x16

.field private static final FADE:J = 0xa28L

.field private static final FIRES:[[F

.field private static final HOLD:J = 0x3e80L

.field private static final SCENES:[I

.field private static final ZOOM:F = 0.07f


# instance fields
.field private final bmp:[Landroid/graphics/Bitmap;

.field private final ember:Landroid/graphics/Paint;

.field private emberScene:I

.field private emberSrc:I

.field private emberX:F

.field private emberY:F

.field private final evx:[F

.field private final evy:[F

.field private final ex:[F

.field private final ey:[F

.field private generation:I

.field private final glow:Landroid/graphics/Paint;

.field private lastFrame:J

.field private final life:[F

.field private final m:Landroid/graphics/Matrix;

.field private final maxLife:[F

.field private final paint:Landroid/graphics/Paint;

.field private final pt:[F

.field private final rnd:Ljava/util/Random;

.field private running:Z

.field private final shade:Landroid/graphics/Paint;

.field private shownAt:J

.field private final size:[F

.field private final start:J

.field private final tick:Ljava/lang/Runnable;

.field private final vignette:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f011261

    const v1, 0x7f011262

    const v2, 0x7f011260

    .line 24
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/soc/MenuBackdrop;->SCENES:[I

    const/4 v0, 0x3

    .line 26
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const/4 v2, 0x6

    new-array v2, v2, [F

    fill-array-data v2, :array_1

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Lru/stalker/soc/MenuBackdrop;->FIRES:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f49ba5e    # 0.788f
        0x3e99999a    # 0.3f
    .end array-data

    :array_1
    .array-data 4
        0x3e656042    # 0.224f
        0x3f558106    # 0.834f
        0x3e851eb8    # 0.26f
        0x3d978d50    # 0.074f
        0x3f3f3b64    # 0.747f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_2
    .array-data 4
        0x3e47ae14    # 0.195f
        0x3f38d4fe    # 0.722f
        0x3e2e147b    # 0.17f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 53
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 35
    sget-object p1, Lru/stalker/soc/MenuBackdrop;->SCENES:[I

    array-length p1, p1

    new-array p1, p1, [Landroid/graphics/Bitmap;

    iput-object p1, p0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    .line 36
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MenuBackdrop;->paint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MenuBackdrop;->shade:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MenuBackdrop;->vignette:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MenuBackdrop;->glow:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MenuBackdrop;->ember:Landroid/graphics/Paint;

    .line 38
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->m:Landroid/graphics/Matrix;

    .line 39
    new-array v0, v0, [F

    iput-object v0, p0, Lru/stalker/soc/MenuBackdrop;->pt:[F

    const/16 v0, 0x16

    .line 40
    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->ex:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->ey:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->evx:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->evy:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->life:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/soc/MenuBackdrop;->maxLife:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lru/stalker/soc/MenuBackdrop;->size:[F

    .line 42
    new-instance v0, Ljava/util/Random;

    const-wide/16 v1, 0x7

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    iput-object v0, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/MenuBackdrop;->start:J

    const/4 v0, -0x1

    .line 47
    iput v0, p0, Lru/stalker/soc/MenuBackdrop;->emberScene:I

    iput v0, p0, Lru/stalker/soc/MenuBackdrop;->emberSrc:I

    .line 49
    new-instance v0, Lru/stalker/soc/MenuBackdrop$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lru/stalker/soc/MenuBackdrop$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/MenuBackdrop;)V

    iput-object v0, p0, Lru/stalker/soc/MenuBackdrop;->tick:Ljava/lang/Runnable;

    const v0, -0x6600b0

    .line 54
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private drawScene(Landroid/graphics/Canvas;IFIF)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p4

    .line 109
    iget-object v4, v0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v4, v4, v2

    if-nez v4, :cond_0

    goto/16 :goto_1

    :cond_0
    move/from16 v4, p3

    .line 110
    invoke-direct {v0, v2, v4}, Lru/stalker/soc/MenuBackdrop;->sceneMatrix(IF)V

    .line 111
    iget-object v4, v0, Lru/stalker/soc/MenuBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 112
    iget-object v4, v0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v4, v4, v2

    iget-object v5, v0, Lru/stalker/soc/MenuBackdrop;->m:Landroid/graphics/Matrix;

    iget-object v6, v0, Lru/stalker/soc/MenuBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 113
    invoke-virtual {v0}, Lru/stalker/soc/MenuBackdrop;->getHeight()I

    move-result v4

    .line 114
    sget-object v5, Lru/stalker/soc/MenuBackdrop;->FIRES:[[F

    aget-object v5, v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    add-int/lit8 v8, v7, 0x2

    .line 115
    array-length v9, v5

    if-ge v8, v9, :cond_2

    .line 116
    iget-object v9, v0, Lru/stalker/soc/MenuBackdrop;->pt:[F

    aget v10, v5, v7

    iget-object v11, v0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v11, v11, v2

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v10, v11

    aput v10, v9, v6

    .line 117
    iget-object v9, v0, Lru/stalker/soc/MenuBackdrop;->pt:[F

    add-int/lit8 v10, v7, 0x1

    aget v10, v5, v10

    iget-object v11, v0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v11, v11, v2

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v10, v11

    const/4 v11, 0x1

    aput v10, v9, v11

    .line 118
    iget-object v9, v0, Lru/stalker/soc/MenuBackdrop;->m:Landroid/graphics/Matrix;

    iget-object v10, v0, Lru/stalker/soc/MenuBackdrop;->pt:[F

    invoke-virtual {v9, v10}, Landroid/graphics/Matrix;->mapPoints([F)V

    move/from16 v9, p5

    float-to-double v12, v9

    const-wide v14, 0x401d333333333333L    # 7.3

    mul-double/2addr v14, v12

    move/from16 p3, v11

    move-wide/from16 v16, v12

    int-to-double v11, v7

    add-double/2addr v14, v11

    .line 120
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v10, v13

    const v13, 0x3e3851ec    # 0.18f

    mul-float/2addr v10, v13

    const v13, 0x3f1eb852    # 0.62f

    add-float/2addr v10, v13

    const-wide v13, 0x402b666666666666L    # 13.7

    mul-double v13, v13, v16

    const-wide v18, 0x3ff4cccccccccccdL    # 1.3

    add-double v13, v13, v18

    add-double/2addr v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const v12, 0x3de147ae    # 0.11f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    const-wide v11, 0x403719999999999aL    # 23.1

    mul-double v12, v16, v11

    const-wide v14, 0x3fd999999999999aL    # 0.4

    add-double/2addr v12, v14

    .line 121
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    const v12, 0x3d8f5c29    # 0.07f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    .line 122
    aget v8, v5, v8

    int-to-float v11, v4

    mul-float/2addr v8, v11

    .line 123
    iget-object v11, v0, Lru/stalker/soc/MenuBackdrop;->glow:Landroid/graphics/Paint;

    const/high16 v12, 0x43160000    # 150.0f

    mul-float/2addr v10, v12

    int-to-float v12, v3

    mul-float/2addr v10, v12

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/16 v12, 0xff

    invoke-static {v12, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 124
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 125
    iget-object v10, v0, Lru/stalker/soc/MenuBackdrop;->pt:[F

    aget v11, v10, v6

    aget v10, v10, p3

    invoke-virtual {v1, v11, v10}, Landroid/graphics/Canvas;->translate(FF)V

    .line 126
    invoke-virtual {v1, v8, v8}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 v8, 0x3f800000    # 1.0f

    .line 127
    iget-object v10, v0, Lru/stalker/soc/MenuBackdrop;->glow:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v11, v8, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 128
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    if-nez v7, :cond_1

    const/16 v8, 0x7f

    if-le v3, v8, :cond_1

    .line 131
    iget-object v8, v0, Lru/stalker/soc/MenuBackdrop;->pt:[F

    aget v10, v8, v6

    iput v10, v0, Lru/stalker/soc/MenuBackdrop;->emberX:F

    .line 132
    aget v8, v8, p3

    iput v8, v0, Lru/stalker/soc/MenuBackdrop;->emberY:F

    .line 133
    iput v2, v0, Lru/stalker/soc/MenuBackdrop;->emberSrc:I

    :cond_1
    add-int/lit8 v7, v7, 0x3

    goto/16 :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private load()V
    .locals 3

    .line 58
    iget v0, p0, Lru/stalker/soc/MenuBackdrop;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lru/stalker/soc/MenuBackdrop;->generation:I

    .line 59
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/soc/MenuBackdrop$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/MenuBackdrop$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/MenuBackdrop;I)V

    const-string v0, "menu-backdrop"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 72
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private release()V
    .locals 3

    .line 76
    iget v0, p0, Lru/stalker/soc/MenuBackdrop;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lru/stalker/soc/MenuBackdrop;->generation:I

    .line 77
    iget-object v0, p0, Lru/stalker/soc/MenuBackdrop;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/soc/MenuBackdrop;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, -0x1

    .line 78
    iput v0, p0, Lru/stalker/soc/MenuBackdrop;->emberSrc:I

    iput v0, p0, Lru/stalker/soc/MenuBackdrop;->emberScene:I

    const/4 v0, 0x0

    .line 80
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private sceneMatrix(IF)V
    .locals 6

    .line 97
    iget-object v0, p0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    .line 98
    invoke-virtual {p0}, Lru/stalker/soc/MenuBackdrop;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lru/stalker/soc/MenuBackdrop;->getHeight()I

    move-result v2

    int-to-float v1, v1

    .line 99
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v2, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 100
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 101
    iget-object v3, p0, Lru/stalker/soc/MenuBackdrop;->m:Landroid/graphics/Matrix;

    invoke-virtual {v3, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 102
    iget-object v3, p0, Lru/stalker/soc/MenuBackdrop;->m:Landroid/graphics/Matrix;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 103
    sget-object v3, Lru/stalker/soc/MenuBackdrop;->FIRES:[[F

    aget-object v4, v3, p1

    const/4 v5, 0x0

    aget v4, v4, v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v4, v5

    mul-float/2addr v4, v1

    aget-object p1, v3, p1

    const/4 v3, 0x1

    aget p1, p1, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    mul-float/2addr p1, v1

    add-float/2addr v2, p1

    const p1, 0x46915000    # 18600.0f

    div-float/2addr p2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    .line 104
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const v0, 0x3d8f5c29    # 0.07f

    mul-float/2addr p2, v0

    add-float/2addr p2, p1

    .line 105
    iget-object p1, p0, Lru/stalker/soc/MenuBackdrop;->m:Landroid/graphics/Matrix;

    invoke-virtual {p1, p2, p2, v4, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    return-void
.end method

.method private spawn(IZ)V
    .locals 7

    .line 139
    invoke-virtual {p0}, Lru/stalker/soc/MenuBackdrop;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 140
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->ex:[F

    iget v2, p0, Lru/stalker/soc/MenuBackdrop;->emberX:F

    iget-object v3, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    aput v2, v1, p1

    .line 141
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->ey:[F

    iget v2, p0, Lru/stalker/soc/MenuBackdrop;->emberY:F

    iget-object v3, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    mul-float/2addr v3, v0

    const v6, 0x3ca3d70a    # 0.02f

    mul-float/2addr v3, v6

    sub-float/2addr v2, v3

    aput v2, v1, p1

    .line 142
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->evx:[F

    iget-object v2, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    sub-float/2addr v2, v4

    mul-float/2addr v2, v0

    const v3, 0x3cf5c28f    # 0.03f

    mul-float/2addr v2, v3

    aput v2, v1, p1

    .line 143
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->evy:[F

    iget-object v2, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x3db851ec    # 0.09f

    mul-float/2addr v2, v3

    add-float/2addr v2, v5

    neg-float v2, v2

    mul-float/2addr v2, v0

    aput v2, v1, p1

    .line 144
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->maxLife:[F

    iget-object v2, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x3fe66666    # 1.8f

    mul-float/2addr v2, v3

    const v3, 0x3f99999a    # 1.2f

    add-float/2addr v2, v3

    aput v2, v1, p1

    .line 145
    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->life:[F

    if-eqz p2, :cond_0

    iget-object p2, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    iget-object v2, p0, Lru/stalker/soc/MenuBackdrop;->maxLife:[F

    aget v2, v2, p1

    mul-float/2addr p2, v2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    aput p2, v1, p1

    .line 146
    iget-object p2, p0, Lru/stalker/soc/MenuBackdrop;->size:[F

    iget-object v1, p0, Lru/stalker/soc/MenuBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v2, 0x3b378034    # 0.0028f

    mul-float/2addr v1, v2

    const v2, 0x3b1d4952    # 0.0024f

    add-float/2addr v1, v2

    mul-float/2addr v0, v1

    aput v0, p2, p1

    return-void
.end method


# virtual methods
.method synthetic lambda$load$0$ru-stalker-soc-MenuBackdrop(ILandroid/graphics/Bitmap;I)V
    .locals 1

    .line 66
    iget v0, p0, Lru/stalker/soc/MenuBackdrop;->generation:I

    if-ne p1, v0, :cond_2

    iget-boolean p1, p0, Lru/stalker/soc/MenuBackdrop;->running:Z

    if-nez p1, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    iget-object p1, p0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aput-object p2, p1, p3

    if-nez p3, :cond_1

    .line 68
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/soc/MenuBackdrop;->shownAt:J

    .line 69
    :cond_1
    invoke-virtual {p0}, Lru/stalker/soc/MenuBackdrop;->invalidate()V

    return-void

    :cond_2
    :goto_0
    if-eqz p2, :cond_3

    .line 66
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-void
.end method

.method synthetic lambda$load$1$ru-stalker-soc-MenuBackdrop(I)V
    .locals 4

    .line 60
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 61
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 62
    :goto_0
    sget-object v2, Lru/stalker/soc/MenuBackdrop;->SCENES:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 63
    invoke-virtual {p0}, Lru/stalker/soc/MenuBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    aget v2, v2, v1

    invoke-static {v3, v2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 65
    new-instance v3, Lru/stalker/soc/MenuBackdrop$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, v2, v1}, Lru/stalker/soc/MenuBackdrop$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/MenuBackdrop;ILandroid/graphics/Bitmap;I)V

    invoke-virtual {p0, v3}, Lru/stalker/soc/MenuBackdrop;->post(Ljava/lang/Runnable;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 207
    iput-boolean v0, p0, Lru/stalker/soc/MenuBackdrop;->running:Z

    .line 208
    invoke-direct {p0}, Lru/stalker/soc/MenuBackdrop;->release()V

    .line 209
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 151
    invoke-virtual {v0}, Lru/stalker/soc/MenuBackdrop;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lru/stalker/soc/MenuBackdrop;->getHeight()I

    move-result v7

    const v2, -0xf4f4f8

    .line 152
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 154
    iget-wide v4, v0, Lru/stalker/soc/MenuBackdrop;->lastFrame:J

    const-wide/16 v8, 0x0

    cmp-long v10, v4, v8

    const/high16 v11, 0x447a0000    # 1000.0f

    if-nez v10, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    sub-long v4, v2, v4

    long-to-float v4, v4

    div-float/2addr v4, v11

    const v5, 0x3dcccccd    # 0.1f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    :goto_0
    move v10, v4

    .line 155
    iput-wide v2, v0, Lru/stalker/soc/MenuBackdrop;->lastFrame:J

    .line 156
    iget-wide v4, v0, Lru/stalker/soc/MenuBackdrop;->start:J

    sub-long v4, v2, v4

    long-to-float v4, v4

    div-float v5, v4, v11

    .line 158
    iget-object v4, v0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    const/4 v11, 0x0

    aget-object v4, v4, v11

    if-eqz v4, :cond_5

    .line 159
    iget-wide v12, v0, Lru/stalker/soc/MenuBackdrop;->shownAt:J

    sub-long/2addr v2, v12

    const-wide/16 v12, 0x3e80

    .line 160
    div-long v14, v2, v12

    sget-object v4, Lru/stalker/soc/MenuBackdrop;->SCENES:[I

    array-length v8, v4

    int-to-long v8, v8

    rem-long/2addr v14, v8

    long-to-int v8, v14

    add-int/lit8 v9, v8, 0x1

    array-length v4, v4

    rem-int/2addr v9, v4

    .line 161
    rem-long v14, v2, v12

    move-wide/from16 v18, v12

    const-wide/16 v12, 0xff

    mul-long v20, v2, v12

    const-wide/16 v22, 0x4b0

    .line 163
    div-long v0, v20, v22

    invoke-static {v12, v13, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v4, v0

    cmp-long v0, v2, v18

    const-wide/16 v18, 0xa28

    if-ltz v0, :cond_1

    move-wide/from16 v16, v18

    goto :goto_1

    :cond_1
    const-wide/16 v16, 0x0

    :goto_1
    add-long v0, v14, v16

    long-to-float v3, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    .line 164
    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/MenuBackdrop;->drawScene(Landroid/graphics/Canvas;IFIF)V

    move v8, v4

    const-wide/16 v1, 0x3458

    cmp-long v3, v14, v1

    if-lez v3, :cond_2

    .line 165
    iget-object v3, v0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v9

    if-eqz v3, :cond_2

    sub-long/2addr v14, v1

    long-to-float v3, v14

    mul-long/2addr v14, v12

    .line 166
    div-long v14, v14, v18

    long-to-int v4, v14

    move-object/from16 v1, p1

    move v2, v9

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/MenuBackdrop;->drawScene(Landroid/graphics/Canvas;IFIF)V

    goto :goto_2

    :cond_2
    move-object/from16 v1, p1

    :goto_2
    move-object v9, v0

    .line 168
    iget v0, v9, Lru/stalker/soc/MenuBackdrop;->emberSrc:I

    const/16 v2, 0x16

    if-ltz v0, :cond_3

    iget v3, v9, Lru/stalker/soc/MenuBackdrop;->emberScene:I

    if-eq v0, v3, :cond_3

    .line 169
    iput v0, v9, Lru/stalker/soc/MenuBackdrop;->emberScene:I

    move v0, v11

    :goto_3
    if-ge v0, v2, :cond_3

    const/4 v3, 0x1

    .line 170
    invoke-direct {v9, v0, v3}, Lru/stalker/soc/MenuBackdrop;->spawn(IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    move v0, v11

    :goto_4
    if-ge v0, v2, :cond_6

    .line 172
    iget v3, v9, Lru/stalker/soc/MenuBackdrop;->emberScene:I

    if-ltz v3, :cond_6

    .line 173
    iget-object v3, v9, Lru/stalker/soc/MenuBackdrop;->life:[F

    aget v4, v3, v0

    add-float/2addr v4, v10

    aput v4, v3, v0

    .line 174
    iget-object v3, v9, Lru/stalker/soc/MenuBackdrop;->maxLife:[F

    aget v3, v3, v0

    cmpl-float v3, v4, v3

    if-ltz v3, :cond_4

    invoke-direct {v9, v0, v11}, Lru/stalker/soc/MenuBackdrop;->spawn(IZ)V

    .line 175
    :cond_4
    iget-object v3, v9, Lru/stalker/soc/MenuBackdrop;->life:[F

    aget v3, v3, v0

    iget-object v4, v9, Lru/stalker/soc/MenuBackdrop;->maxLife:[F

    aget v4, v4, v0

    div-float/2addr v3, v4

    .line 176
    iget-object v4, v9, Lru/stalker/soc/MenuBackdrop;->ex:[F

    aget v12, v4, v0

    iget-object v13, v9, Lru/stalker/soc/MenuBackdrop;->evx:[F

    aget v13, v13, v0

    float-to-double v14, v5

    const-wide v16, 0x4000cccccccccccdL    # 2.1

    mul-double v14, v14, v16

    move/from16 v17, v3

    int-to-double v2, v0

    add-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    int-to-float v3, v7

    mul-float/2addr v2, v3

    const v3, 0x3c449ba6    # 0.012f

    mul-float/2addr v2, v3

    add-float/2addr v13, v2

    mul-float/2addr v13, v10

    add-float/2addr v12, v13

    aput v12, v4, v0

    .line 177
    iget-object v2, v9, Lru/stalker/soc/MenuBackdrop;->ey:[F

    aget v3, v2, v0

    iget-object v4, v9, Lru/stalker/soc/MenuBackdrop;->evy:[F

    aget v4, v4, v0

    mul-float/2addr v4, v10

    add-float/2addr v3, v4

    aput v3, v2, v0

    .line 178
    iget-object v2, v9, Lru/stalker/soc/MenuBackdrop;->ember:Landroid/graphics/Paint;

    const/high16 v3, 0x43660000    # 230.0f

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v12, v4, v17

    mul-float/2addr v12, v3

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v3, v3, v17

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v12, v3

    int-to-float v3, v8

    mul-float/2addr v12, v3

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v12, v3

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 179
    iget-object v2, v9, Lru/stalker/soc/MenuBackdrop;->ex:[F

    aget v2, v2, v0

    iget-object v3, v9, Lru/stalker/soc/MenuBackdrop;->ey:[F

    aget v3, v3, v0

    iget-object v4, v9, Lru/stalker/soc/MenuBackdrop;->size:[F

    aget v4, v4, v0

    const v12, 0x3f19999a    # 0.6f

    mul-float v12, v12, v17

    const v13, 0x3f99999a    # 1.2f

    sub-float/2addr v13, v12

    mul-float/2addr v4, v13

    iget-object v12, v9, Lru/stalker/soc/MenuBackdrop;->ember:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x16

    goto/16 :goto_4

    :cond_5
    move-object v9, v0

    :cond_6
    int-to-float v3, v6

    int-to-float v4, v7

    .line 182
    iget-object v5, v9, Lru/stalker/soc/MenuBackdrop;->shade:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 183
    iget-object v5, v9, Lru/stalker/soc/MenuBackdrop;->vignette:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 184
    iget-boolean v0, v9, Lru/stalker/soc/MenuBackdrop;->running:Z

    if-eqz v0, :cond_7

    .line 185
    iget-object v0, v9, Lru/stalker/soc/MenuBackdrop;->tick:Ljava/lang/Runnable;

    invoke-virtual {v9, v0}, Lru/stalker/soc/MenuBackdrop;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 186
    iget-object v0, v9, Lru/stalker/soc/MenuBackdrop;->tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x21

    invoke-virtual {v9, v0, v1, v2}, Lru/stalker/soc/MenuBackdrop;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 11

    .line 86
    iget-object p3, p0, Lru/stalker/soc/MenuBackdrop;->shade:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    int-to-float v3, p1

    const p4, 0x3eeb851f    # 0.46f

    mul-float v1, v3, p4

    const p4, -0x66f4f4f8

    const v2, -0x27f4f4f8

    const v4, 0xb0b08

    filled-new-array {v4, p4, v2}, [I

    move-result-object v5

    const/4 p4, 0x3

    new-array v6, p4, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 89
    iget-object p3, p0, Lru/stalker/soc/MenuBackdrop;->vignette:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RadialGradient;

    const v0, 0x3ea3d70a    # 0.32f

    mul-float v5, v3, v0

    int-to-float v0, p2

    const v1, 0x3ef5c28f    # 0.48f

    mul-float v6, v0, v1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f400000    # 0.75f

    mul-float v7, p1, p2

    const/4 p1, 0x0

    const/high16 p2, -0x50000000

    filled-new-array {p1, p1, p2}, [I

    move-result-object v8

    new-array v9, p4, [F

    fill-array-data v9, :array_1

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 91
    iget-object p1, p0, Lru/stalker/soc/MenuBackdrop;->glow:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    const p2, 0x66ff6a1a

    const p3, 0xff5000

    const v1, -0x7300c6

    filled-new-array {v1, p2, p3}, [I

    move-result-object v4

    new-array v5, p4, [F

    fill-array-data v5, :array_2

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 4

    .line 192
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-eqz p1, :cond_2

    .line 194
    iget-boolean v2, p0, Lru/stalker/soc/MenuBackdrop;->running:Z

    if-nez v2, :cond_2

    .line 195
    iput-boolean v0, p0, Lru/stalker/soc/MenuBackdrop;->running:Z

    const-wide/16 v2, 0x0

    .line 196
    iput-wide v2, p0, Lru/stalker/soc/MenuBackdrop;->lastFrame:J

    .line 197
    iget-object p1, p0, Lru/stalker/soc/MenuBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object p1, p1, v1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lru/stalker/soc/MenuBackdrop;->load()V

    .line 198
    :cond_1
    invoke-virtual {p0}, Lru/stalker/soc/MenuBackdrop;->invalidate()V

    return-void

    :cond_2
    if-nez p1, :cond_3

    .line 199
    iget-boolean p1, p0, Lru/stalker/soc/MenuBackdrop;->running:Z

    if-eqz p1, :cond_3

    .line 200
    iput-boolean v1, p0, Lru/stalker/soc/MenuBackdrop;->running:Z

    .line 201
    invoke-direct {p0}, Lru/stalker/soc/MenuBackdrop;->release()V

    :cond_3
    return-void
.end method
