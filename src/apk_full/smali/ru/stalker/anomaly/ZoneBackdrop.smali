.class final Lru/stalker/anomaly/ZoneBackdrop;
.super Landroid/view/View;
.source "ZoneBackdrop.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ZoneBackdrop$Listener;
    }
.end annotation


# static fields
.field static final BG:I = -0xf8f7f6

.field private static final FADE:J = 0x960L

.field private static final FOCUS:[[F

.field private static final FX:[I

.field static final FX_DUSK:I = 0x0

.field static final FX_EMISSION:I = 0x1

.field static final FX_FOG:I = 0x3

.field static final FX_NIGHT:I = 0x2

.field private static final HOLD:J = 0x4268L

.field private static final MOTES:I = 0x2a

.field static final PLACES:[[Ljava/lang/String;

.field static final SCENES:[I

.field private static final SPARKS:I = 0x12


# instance fields
.field private final bmp:[Landroid/graphics/Bitmap;

.field private final bolt:Landroid/graphics/Paint;

.field private final boltPath:Landroid/graphics/Path;

.field private current:I

.field private final dot:Landroid/graphics/Paint;

.field private final fill:Landroid/graphics/Paint;

.field private flashAt:J

.field private final fog:Landroid/graphics/Paint;

.field private fogBmp:Landroid/graphics/Bitmap;

.field private generation:I

.field private final glow:Landroid/graphics/Paint;

.field private final gm:Landroid/graphics/Matrix;

.field private final grain:Landroid/graphics/Paint;

.field private grainBmp:Landroid/graphics/Bitmap;

.field private grainShader:Landroid/graphics/BitmapShader;

.field private lastFrame:J

.field private lastReported:I

.field private final lines:Landroid/graphics/Paint;

.field private listener:Lru/stalker/anomaly/ZoneBackdrop$Listener;

.field private final loading:[Z

.field private final m:Landroid/graphics/Matrix;

.field private final mp:[F

.field private final ms:[F

.field private final mvx:[F

.field private final mvy:[F

.field private final mx:[F

.field private final my:[F

.field private nextFlash:J

.field private final paint:Landroid/graphics/Paint;

.field private final pt:[F

.field private final ray:Landroid/graphics/Paint;

.field private final rayPath:Landroid/graphics/Path;

.field private final rnd:Ljava/util/Random;

.field private running:Z

.field private sceneStart:J

.field private final scrimBottom:Landroid/graphics/Paint;

.field private final scrimLeft:Landroid/graphics/Paint;

.field private final sl:[F

.field private final svx:[F

.field private final svy:[F

.field private final sx:[F

.field private final sy:[F

.field private final tick:Ljava/lang/Runnable;

.field private final vignette:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const v0, 0x7f010002

    const v1, 0x7f010003

    const v2, 0x7f010001

    .line 28
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ZoneBackdrop;->SCENES:[I

    .line 29
    const-string v0, "\u041a\u041e\u0420\u0414\u041e\u041d"

    const-string v1, "\u041f\u0441\u0438-\u0448\u0442\u043e\u0440\u043c \u00b7 \u0434\u043e \u0443\u043a\u0440\u044b\u0442\u0438\u044f \u0434\u0430\u043b\u0435\u043a\u043e"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u041f\u0420\u0418\u041f\u042f\u0422\u042c"

    const-string v2, "\u041d\u0435\u0431\u043e \u0433\u043e\u0440\u0438\u0442 \u0444\u0438\u043e\u043b\u0435\u0442\u043e\u0432\u044b\u043c \u00b7 \u0442\u0438\u0445\u043e"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0420\u0418\u0412\u0410\u041b \u0423 \u041a\u041e\u0421\u0422\u0420\u0410"

    const-string v3, "\u041d\u043e\u0447\u044c \u00b7 \u0433\u0438\u0442\u0430\u0440\u0430 \u0438 \u0431\u0430\u0439\u043a\u0438"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    const/4 v0, 0x1

    .line 34
    filled-new-array {v0, v0, v0}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ZoneBackdrop;->FX:[I

    const/4 v0, 0x2

    .line 35
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ZoneBackdrop;->FOCUS:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f420c4a    # 0.758f
        0x3e28f5c3    # 0.165f
    .end array-data

    :array_1
    .array-data 4
        0x3f3df3b6    # 0.742f
        0x3d6d9168    # 0.058f
    .end array-data

    :array_2
    .array-data 4
        0x3eed0e56    # 0.463f
        0x3e333333    # 0.175f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 8

    .line 62
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 41
    sget-object p1, Lru/stalker/anomaly/ZoneBackdrop;->SCENES:[I

    array-length v0, p1

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    .line 42
    array-length v0, p1

    new-array v0, v0, [Z

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->loading:[Z

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->fog:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->scrimLeft:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->scrimBottom:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->vignette:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->lines:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->ray:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->m:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->gm:Landroid/graphics/Matrix;

    .line 47
    new-array v0, v1, [F

    iput-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    const/16 v0, 0x2a

    .line 48
    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->mx:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->my:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->mvx:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->mvy:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->ms:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->mp:[F

    const/16 v1, 0x12

    .line 49
    new-array v3, v1, [F

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->sx:[F

    new-array v3, v1, [F

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->sy:[F

    new-array v3, v1, [F

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->svx:[F

    new-array v3, v1, [F

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->svy:[F

    new-array v3, v1, [F

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->sl:[F

    .line 50
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    .line 51
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    const/4 v3, 0x0

    .line 56
    iput v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    const/4 v4, -0x1

    iput v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->lastReported:I

    const-wide/32 v4, -0x186a0

    .line 58
    iput-wide v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->flashAt:J

    .line 59
    new-instance v4, Lru/stalker/anomaly/ZoneBackdrop$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/ZoneBackdrop$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ZoneBackdrop;)V

    iput-object v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->tick:Ljava/lang/Runnable;

    .line 63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    div-long/2addr v4, v6

    array-length p1, p1

    int-to-long v6, p1

    rem-long/2addr v4, v6

    long-to-int p1, v4

    iput p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    move p1, v3

    :goto_0
    if-ge p1, v0, :cond_0

    .line 64
    invoke-direct {p0, p1, v2}, Lru/stalker/anomaly/ZoneBackdrop;->seedMote(IZ)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v3, v1, :cond_1

    .line 65
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->sl:[F

    const/high16 v0, -0x40800000    # -1.0f

    aput v0, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 66
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 67
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 68
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private coverScale(Landroid/graphics/Bitmap;)F
    .locals 2

    .line 218
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private drawAnomaly(Landroid/graphics/Canvas;FFFF)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    float-to-double v2, v2

    const-wide v4, 0x4002666666666666L    # 2.3

    mul-double/2addr v4, v2

    .line 352
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v5

    const v5, 0x3f266666    # 0.65f

    add-float/2addr v4, v5

    const-wide v5, 0x401c666666666666L    # 7.1

    mul-double/2addr v2, v5

    const-wide v5, 0x3ff3333333333333L    # 1.2

    add-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v2, v3

    add-float v9, v4, v2

    .line 353
    invoke-virtual {v0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v3

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v9

    const v10, 0x3f666666    # 0.9f

    add-float/2addr v3, v10

    mul-float v5, v2, v3

    .line 354
    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    const v3, 0x28aa46e0

    const v4, 0xaa46e0

    const v6, -0x7739a301

    filled-new-array {v6, v3, v4}, [I

    move-result-object v6

    const/4 v3, 0x3

    new-array v7, v3, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 355
    iget-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float v6, v6, p5

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 356
    iget-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 357
    invoke-virtual {v0}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    const/16 v9, 0x12

    if-ge v8, v9, :cond_2

    .line 359
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sl:[F

    aget v11, v9, v8

    const/4 v12, 0x0

    cmpg-float v12, v11, v12

    const v13, 0x3f4ccccd    # 0.8f

    const/high16 v14, 0x3f000000    # 0.5f

    if-gtz v12, :cond_0

    .line 360
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v9}, Ljava/util/Random;->nextFloat()F

    move-result v9

    const v11, 0x3d75c28f    # 0.06f

    cmpg-float v9, v9, v11

    if-gez v9, :cond_1

    .line 361
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sx:[F

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    sub-float/2addr v11, v14

    mul-float/2addr v11, v5

    mul-float/2addr v11, v10

    add-float/2addr v11, v3

    aput v11, v9, v8

    .line 362
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sy:[F

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    const v12, 0x3e99999a    # 0.3f

    sub-float/2addr v11, v12

    mul-float/2addr v11, v5

    mul-float/2addr v11, v14

    add-float/2addr v11, v4

    aput v11, v9, v8

    .line 363
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->svx:[F

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    sub-float/2addr v11, v14

    const/high16 v12, 0x41f00000    # 30.0f

    mul-float/2addr v11, v12

    mul-float/2addr v11, v2

    aput v11, v9, v8

    .line 364
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->svy:[F

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    const/high16 v12, 0x42700000    # 60.0f

    mul-float/2addr v11, v12

    const/high16 v12, 0x41a00000    # 20.0f

    add-float/2addr v11, v12

    neg-float v11, v11

    mul-float/2addr v11, v2

    aput v11, v9, v8

    .line 365
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sl:[F

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    mul-float/2addr v11, v13

    const v12, 0x3ecccccd    # 0.4f

    add-float/2addr v11, v12

    aput v11, v9, v8

    goto :goto_1

    :cond_0
    const v12, 0x3d072b02    # 0.033f

    sub-float/2addr v11, v12

    .line 369
    aput v11, v9, v8

    .line 370
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sx:[F

    aget v11, v9, v8

    iget-object v15, v0, Lru/stalker/anomaly/ZoneBackdrop;->svx:[F

    aget v15, v15, v8

    mul-float/2addr v15, v12

    iget-object v10, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v10}, Ljava/util/Random;->nextFloat()F

    move-result v10

    sub-float/2addr v10, v14

    const/high16 v14, 0x40400000    # 3.0f

    mul-float/2addr v10, v14

    mul-float/2addr v10, v2

    add-float/2addr v15, v10

    add-float/2addr v11, v15

    aput v11, v9, v8

    .line 371
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sy:[F

    aget v10, v9, v8

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->svy:[F

    aget v11, v11, v8

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    aput v10, v9, v8

    .line 372
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    const v10, -0x194701

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 373
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    iget-object v10, v0, Lru/stalker/anomaly/ZoneBackdrop;->sl:[F

    aget v10, v10, v8

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v10, v11

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    mul-float/2addr v10, v6

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/16 v11, 0xff

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 374
    iget-object v9, v0, Lru/stalker/anomaly/ZoneBackdrop;->sx:[F

    aget v9, v9, v8

    iget-object v10, v0, Lru/stalker/anomaly/ZoneBackdrop;->sy:[F

    aget v10, v10, v8

    iget-object v11, v0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    add-float/2addr v11, v13

    mul-float/2addr v11, v2

    iget-object v12, v0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v11, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    :goto_1
    add-int/lit8 v8, v8, 0x1

    const v10, 0x3f666666    # 0.9f

    goto/16 :goto_0

    :cond_2
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawEmission(Landroid/graphics/Canvas;FFJFF)V
    .locals 13

    .line 379
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v1

    move/from16 v2, p6

    float-to-double v2, v2

    const-wide v4, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v2, v4

    .line 380
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float/2addr v2, v3

    int-to-float v1, v1

    const v4, 0x3f19999a    # 0.6f

    mul-float v8, v1, v4

    .line 382
    iget-object v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    const v6, 0x22b120ff

    const v7, 0xb120ff

    const v9, 0x66b730ff

    filled-new-array {v9, v6, v7}, [I

    move-result-object v9

    const/4 v12, 0x3

    new-array v10, v12, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v6, p2

    move/from16 v7, p3

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 383
    iget-object v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float v5, v5, p7

    mul-float/2addr v2, v3

    add-float/2addr v2, v3

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 384
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v7, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 385
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 386
    iget-wide v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->nextFlash:J

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-nez v2, :cond_0

    const-wide/16 v8, 0x5dc

    add-long/2addr v8, v6

    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    const/16 v4, 0x9c4

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-long v10, v2

    add-long/2addr v8, v10

    iput-wide v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->nextFlash:J

    .line 387
    :cond_0
    iget-wide v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->nextFlash:J

    cmp-long v2, v6, v8

    const v4, 0x3eb33333    # 0.35f

    if-ltz v2, :cond_1

    .line 388
    iput-wide v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->flashAt:J

    const-wide/16 v8, 0xbb8

    add-long/2addr v8, v6

    .line 389
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    const/16 v10, 0x1194

    invoke-virtual {v2, v10}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-long v10, v2

    add-long/2addr v8, v10

    iput-wide v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->nextFlash:J

    int-to-float v2, v0

    .line 390
    iget-object v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v8}, Ljava/util/Random;->nextFloat()F

    move-result v8

    mul-float/2addr v8, v3

    const v3, 0x3ed70a3d    # 0.42f

    add-float/2addr v8, v3

    mul-float/2addr v2, v8

    const v3, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v1

    iget-object v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v8}, Ljava/util/Random;->nextFloat()F

    move-result v8

    const v9, 0x3e4ccccd    # 0.2f

    mul-float/2addr v8, v9

    add-float/2addr v8, v4

    mul-float/2addr v8, v1

    invoke-direct {p0, v2, v3, v8}, Lru/stalker/anomaly/ZoneBackdrop;->makeBolt(FFF)V

    .line 392
    :cond_1
    iget-wide v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->flashAt:J

    sub-long/2addr v6, v2

    const-wide/16 v2, 0x1a4

    cmp-long v2, v6, v2

    if-gez v2, :cond_b

    const-wide/16 v2, 0x46

    cmp-long v2, v6, v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-gez v2, :cond_2

    move v4, v3

    goto :goto_0

    :cond_2
    const-wide/16 v8, 0x8c

    cmp-long v2, v6, v8

    if-gez v2, :cond_3

    goto :goto_0

    :cond_3
    const-wide/16 v8, 0xd2

    cmp-long v2, v6, v8

    if-gez v2, :cond_4

    const v4, 0x3f59999a    # 0.85f

    goto :goto_0

    :cond_4
    sub-long/2addr v6, v8

    long-to-float v2, v6

    const/high16 v4, 0x43520000    # 210.0f

    div-float/2addr v2, v4

    sub-float v4, v3, v2

    .line 395
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v12, :cond_a

    .line 397
    iget-object v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    const/4 v7, 0x2

    if-ne v3, v7, :cond_5

    const v7, -0x40b01

    goto :goto_2

    :cond_5
    const v7, -0x297501

    :goto_2
    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 398
    iget-object v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    const/4 v7, 0x1

    if-nez v3, :cond_6

    const/high16 v8, 0x41100000    # 9.0f

    goto :goto_3

    :cond_6
    if-ne v3, v7, :cond_7

    const/high16 v8, 0x40800000    # 4.0f

    goto :goto_3

    :cond_7
    const v8, 0x3fcccccd    # 1.6f

    :goto_3
    mul-float/2addr v8, v2

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 399
    iget-object v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    mul-float v8, v5, v4

    if-nez v3, :cond_8

    const v7, 0x3df5c28f    # 0.12f

    goto :goto_4

    :cond_8
    if-ne v3, v7, :cond_9

    const v7, 0x3e99999a    # 0.3f

    goto :goto_4

    :cond_9
    const v7, 0x3f733333    # 0.95f

    :goto_4
    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 400
    iget-object v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    iget-object v7, p0, Lru/stalker/anomaly/ZoneBackdrop;->bolt:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 402
    :cond_a
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    const v3, -0xb1f01

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 403
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    const/high16 v3, 0x428c0000    # 70.0f

    mul-float v3, v3, p7

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    int-to-float v0, v0

    .line 404
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object p2, p1

    move/from16 p5, v0

    move/from16 p6, v1

    move-object/from16 p7, v2

    move/from16 p3, v3

    move/from16 p4, v4

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_b
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawFog(Landroid/graphics/Canvas;FFF)V
    .locals 12

    .line 333
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    cmpg-float v1, p3, v0

    if-gtz v1, :cond_0

    goto/16 :goto_4

    .line 334
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v2

    int-to-float v3, v2

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v3

    .line 335
    iget-object v5, p0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    iget-object v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    const v6, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x2

    if-ge v6, v7, :cond_4

    if-nez v6, :cond_1

    const/high16 v7, 0x41100000    # 9.0f

    goto :goto_1

    :cond_1
    const/high16 v7, 0x41800000    # 16.0f

    :goto_1
    mul-float/2addr v7, p2

    .line 338
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v7, v8

    rem-float/2addr v7, v5

    mul-float v8, v3, p4

    mul-int v9, v6, v2

    int-to-float v9, v9

    const v10, 0x3df5c28f    # 0.12f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    .line 340
    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->fog:Landroid/graphics/Paint;

    const/high16 v10, 0x437f0000    # 255.0f

    mul-float/2addr v10, p3

    if-nez v6, :cond_2

    const v11, 0x3ee66666    # 0.45f

    goto :goto_2

    :cond_2
    const v11, 0x3e99999a    # 0.3f

    :goto_2
    mul-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    neg-float v7, v7

    :goto_3
    int-to-float v9, v1

    cmpg-float v9, v7, v9

    if-gez v9, :cond_3

    .line 342
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 343
    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->translate(FF)V

    .line 344
    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float v9, v5, v9

    iget-object v10, p0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    div-float v10, v4, v10

    invoke-virtual {p1, v9, v10}, Landroid/graphics/Canvas;->scale(FF)V

    .line 345
    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    iget-object v10, p0, Lru/stalker/anomaly/ZoneBackdrop;->fog:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v0, v0, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 346
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    add-float/2addr v7, v5

    goto :goto_3

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method private drawMotes(Landroid/graphics/Canvas;FF)V
    .locals 11

    .line 430
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v1

    .line 431
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 432
    sget-object v3, Lru/stalker/anomaly/ZoneBackdrop;->FX:[I

    iget v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    aget v3, v3, v4

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    const v5, -0x215f01

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    if-ne v3, v5, :cond_1

    const v5, -0x164001

    goto :goto_0

    :cond_1
    const/4 v5, 0x3

    if-ne v3, v5, :cond_2

    const v5, -0xc1906

    goto :goto_0

    :cond_2
    const v5, -0x123401

    .line 434
    :goto_0
    iget-object v6, p0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    const/16 v7, 0x2a

    if-ge v6, v7, :cond_6

    .line 436
    iget-object v7, p0, Lru/stalker/anomaly/ZoneBackdrop;->mx:[F

    aget v8, v7, v6

    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->mvx:[F

    aget v9, v9, v6

    mul-float/2addr v9, p2

    if-ne v3, v4, :cond_3

    const/high16 v10, 0x40400000    # 3.0f

    goto :goto_2

    :cond_3
    const/high16 v10, 0x3f800000    # 1.0f

    :goto_2
    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    aput v8, v7, v6

    .line 437
    iget-object v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->my:[F

    aget v9, v8, v6

    iget-object v10, p0, Lru/stalker/anomaly/ZoneBackdrop;->mvy:[F

    aget v10, v10, v6

    mul-float/2addr v10, p2

    add-float/2addr v9, v10

    aput v9, v8, v6

    const v8, -0x42b33333    # -0.05f

    cmpg-float v8, v9, v8

    if-ltz v8, :cond_4

    .line 438
    aget v7, v7, v6

    const v8, 0x3f866666    # 1.05f

    cmpl-float v7, v7, v8

    if-lez v7, :cond_5

    :cond_4
    invoke-direct {p0, v6, v5}, Lru/stalker/anomaly/ZoneBackdrop;->seedMote(IZ)V

    :cond_5
    float-to-double v7, p3

    const-wide v9, 0x3ffb333333333333L    # 1.7

    mul-double/2addr v7, v9

    .line 439
    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->mp:[F

    aget v9, v9, v6

    float-to-double v9, v9

    add-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    add-float/2addr v7, v8

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v7, v8

    const v8, 0x3eb33333    # 0.35f

    add-float/2addr v7, v8

    .line 440
    iget-object v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    const/high16 v9, 0x42f00000    # 120.0f

    mul-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 441
    iget-object v7, p0, Lru/stalker/anomaly/ZoneBackdrop;->mx:[F

    aget v7, v7, v6

    int-to-float v8, v0

    mul-float/2addr v7, v8

    iget-object v8, p0, Lru/stalker/anomaly/ZoneBackdrop;->my:[F

    aget v8, v8, v6

    int-to-float v9, v1

    mul-float/2addr v8, v9

    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->ms:[F

    aget v9, v9, v6

    mul-float/2addr v9, v2

    iget-object v10, p0, Lru/stalker/anomaly/ZoneBackdrop;->dot:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method

.method private drawRays(Landroid/graphics/Canvas;FFFF)V
    .locals 22

    move-object/from16 v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    .line 315
    invoke-virtual {v0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v4, 0x3fa66666    # 1.3f

    mul-float v9, v1, v4

    const/4 v1, 0x0

    move v10, v1

    :goto_0
    const/4 v1, 0x6

    if-ge v10, v1, :cond_0

    mul-int/lit8 v1, v10, 0xd

    add-int/lit8 v1, v1, 0x70

    int-to-double v4, v1

    move/from16 v11, p4

    float-to-double v12, v11

    const-wide v6, 0x3fc0a3d70a3d70a4L    # 0.13

    mul-double/2addr v6, v12

    int-to-double v14, v10

    add-double/2addr v6, v14

    .line 318
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide/high16 v16, 0x4008000000000000L    # 3.0

    mul-double v6, v6, v16

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    const-wide v6, 0x3fcae147ae147ae1L    # 0.21

    mul-double/2addr v6, v12

    const-wide v16, 0x3ffb333333333333L    # 1.7

    mul-double v16, v16, v14

    add-double v6, v6, v16

    .line 319
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide v16, 0x3ff6666666666666L    # 1.4

    mul-double v6, v6, v16

    const-wide v16, 0x400199999999999aL    # 2.2

    add-double v6, v6, v16

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    .line 320
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 321
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 322
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    sub-double v16, v4, v6

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    float-to-double v2, v9

    move-wide/from16 v20, v2

    mul-double v2, v18, v20

    double-to-float v2, v2

    add-float v2, p2, v2

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v18, v4

    mul-double v3, v16, v20

    double-to-float v3, v3

    add-float v3, p3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 323
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    add-double v4, v18, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double v2, v2, v20

    double-to-float v2, v2

    add-float v2, p2, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double v3, v3, v20

    double-to-float v3, v3

    add-float v3, p3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 324
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 325
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    mul-double v1, v1, v20

    double-to-float v1, v1

    add-float v4, p2, v1

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double v1, v1, v20

    double-to-float v1, v1

    add-float v5, p3, v1

    .line 326
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->ray:Landroid/graphics/Paint;

    move-object v2, v1

    new-instance v1, Landroid/graphics/LinearGradient;

    const v7, 0xe1a8ff

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v6, 0x30e1a8ff

    move/from16 v3, p3

    move/from16 v16, v9

    move-object v9, v2

    move/from16 v2, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 327
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->ray:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float v2, v2, p5

    const-wide v3, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v12, v3

    const-wide v3, 0x4000cccccccccccdL    # 2.1

    mul-double/2addr v14, v3

    add-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v4

    const v4, 0x3f0ccccd    # 0.55f

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 328
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->rayPath:Landroid/graphics/Path;

    iget-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->ray:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v9, v16

    goto/16 :goto_0

    :cond_0
    return-void
.end method

.method private drawScene(Landroid/graphics/Canvas;IJIFF)V
    .locals 8

    .line 291
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p2

    if-eqz v0, :cond_5

    if-gtz p5, :cond_0

    goto/16 :goto_0

    :cond_0
    long-to-float v0, p3

    .line 292
    invoke-direct {p0, p2, v0}, Lru/stalker/anomaly/ZoneBackdrop;->sceneMatrix(IF)V

    .line 293
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 294
    iget-object p5, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object p5, p5, p2

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->m:Landroid/graphics/Matrix;

    iget-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 295
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ZoneBackdrop;->mapFocus(I)V

    .line 296
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    .line 297
    sget-object p5, Lru/stalker/anomaly/ZoneBackdrop;->FX:[I

    aget p2, p5, p2

    const/4 p5, 0x0

    const/4 v7, 0x1

    if-eqz p2, :cond_4

    if-eq p2, v7, :cond_3

    const/4 p3, 0x2

    if-eq p2, p3, :cond_2

    const/4 p3, 0x3

    if-eq p2, p3, :cond_1

    goto :goto_0

    .line 301
    :cond_1
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    aget v2, p2, p5

    aget v3, p2, v7

    const v6, -0x133701

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ZoneBackdrop;->drawSun(Landroid/graphics/Canvas;FFFFI)V

    const p2, 0x3ef5c28f    # 0.48f

    invoke-direct {p0, p1, p6, p7, p2}, Lru/stalker/anomaly/ZoneBackdrop;->drawFog(Landroid/graphics/Canvas;FFF)V

    return-void

    .line 300
    :cond_2
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    aget v2, p2, p5

    aget v3, p2, v7

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ZoneBackdrop;->drawAnomaly(Landroid/graphics/Canvas;FFFF)V

    const p2, 0x3f0ccccd    # 0.55f

    mul-float/2addr p2, p7

    const p3, 0x3f3851ec    # 0.72f

    invoke-direct {p0, p1, p6, p2, p3}, Lru/stalker/anomaly/ZoneBackdrop;->drawFog(Landroid/graphics/Canvas;FFF)V

    return-void

    .line 299
    :cond_3
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    aget v2, p2, p5

    aget v3, p2, v7

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p3

    move v6, p6

    move v7, p7

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ZoneBackdrop;->drawEmission(Landroid/graphics/Canvas;FFJFF)V

    return-void

    .line 298
    :cond_4
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    aget v2, p2, p5

    aget v3, p2, v7

    const v6, -0x226001

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ZoneBackdrop;->drawSun(Landroid/graphics/Canvas;FFFFI)V

    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    aget v2, p2, p5

    aget v3, p2, v7

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ZoneBackdrop;->drawRays(Landroid/graphics/Canvas;FFFF)V

    :cond_5
    :goto_0
    return-void
.end method

.method private drawStatic(Landroid/graphics/Canvas;F)V
    .locals 10

    .line 446
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 447
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v1

    .line 448
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->gm:Landroid/graphics/Matrix;

    const/high16 v3, 0x40200000    # 2.5f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 449
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->gm:Landroid/graphics/Matrix;

    iget-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    const/16 v4, 0x190

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v5, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 450
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    iget-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->gm:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 451
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 452
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    const/high16 v3, 0x428c0000    # 70.0f

    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    int-to-float v7, v0

    int-to-float v8, v1

    .line 453
    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move p1, v8

    .line 454
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 456
    iget-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    mul-float v6, v1, p1

    iget-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    .line 457
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    add-float v8, v6, v1

    .line 458
    iget-object v9, p0, Lru/stalker/anomaly/ZoneBackdrop;->fill:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private drawSun(Landroid/graphics/Canvas;FFFFI)V
    .locals 8

    .line 307
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v0

    int-to-float v0, v0

    float-to-double v1, p4

    const-wide v3, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float p4, v1

    const v1, 0x3ca3d70a    # 0.02f

    mul-float/2addr p4, v1

    const v1, 0x3ed70a3d    # 0.42f

    add-float/2addr p4, v1

    mul-float v4, v0, p4

    .line 308
    iget-object p4, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/RadialGradient;

    const v0, 0xffffff

    and-int/2addr p6, v0

    const/high16 v0, 0x70000000

    or-int/2addr v0, p6

    const/high16 v2, 0x22000000

    or-int/2addr v2, p6

    filled-new-array {v0, v2, p6}, [I

    move-result-object v5

    const/4 p6, 0x3

    new-array v6, p6, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, p2

    move v3, p3

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 310
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    const/high16 p3, 0x437f0000    # 255.0f

    mul-float/2addr p5, p3

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 311
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->glow:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private load(I)V
    .locals 3

    .line 134
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->loading:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 135
    aput-boolean v1, v0, p1

    .line 136
    iget v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->generation:I

    .line 137
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/ZoneBackdrop$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/anomaly/ZoneBackdrop$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ZoneBackdrop;II)V

    const-string p1, "zone-backdrop"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 150
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private makeBolt(FFF)V
    .locals 7

    .line 409
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 410
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float/2addr p3, p2

    const/high16 v0, 0x41300000    # 11.0f

    div-float/2addr p3, v0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0xb

    if-ge v1, v2, :cond_2

    add-float/2addr p2, p3

    .line 415
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    mul-float/2addr v2, p3

    const v3, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v3

    add-float/2addr p1, v2

    .line 416
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    invoke-virtual {v2, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 417
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x3e6147ae    # 0.22f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    move v3, p1

    move v4, p2

    move v2, v0

    :goto_1
    const/4 v5, 0x3

    if-ge v2, v5, :cond_0

    .line 420
    iget-object v5, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x3e99999a    # 0.3f

    sub-float/2addr v5, v6

    mul-float/2addr v5, p3

    add-float/2addr v3, v5

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, p3

    add-float/2addr v4, v5

    .line 422
    iget-object v5, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 424
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->boltPath:Landroid/graphics/Path;

    invoke-virtual {v2, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private makeTextures()V
    .locals 21

    move-object/from16 v0, p0

    .line 90
    new-instance v1, Ljava/util/Random;

    const-wide/16 v2, 0xb

    invoke-direct {v1, v2, v3}, Ljava/util/Random;-><init>(J)V

    const/16 v2, 0x6400

    .line 92
    new-array v3, v2, [I

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0xff

    const/16 v7, 0x100

    if-ge v5, v2, :cond_0

    .line 94
    invoke-virtual {v1, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    .line 95
    invoke-static {v6, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    aput v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 97
    :cond_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v5, 0xa0

    invoke-static {v3, v5, v5, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->grainBmp:Landroid/graphics/Bitmap;

    .line 98
    new-instance v2, Landroid/graphics/BitmapShader;

    iget-object v3, v0, Lru/stalker/anomaly/ZoneBackdrop;->grainBmp:Landroid/graphics/Bitmap;

    sget-object v5, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v8, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v3, v5, v8}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    const/16 v2, 0x6000

    .line 100
    new-array v3, v2, [F

    const/4 v5, 0x0

    :goto_1
    const/4 v8, 0x4

    const/16 v9, 0x60

    if-ge v5, v8, :cond_6

    const/16 v8, 0x20

    shr-int/2addr v8, v5

    .line 103
    div-int v10, v7, v8

    add-int/lit8 v10, v10, 0x2

    div-int v11, v9, v8

    add-int/lit8 v12, v11, 0x2

    mul-int v13, v10, v12

    .line 104
    new-array v14, v13, [F

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v13, :cond_1

    .line 105
    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v16

    aput v16, v14, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_1
    const/4 v13, 0x0

    :goto_3
    if-ge v13, v10, :cond_2

    add-int/lit8 v15, v11, 0x1

    mul-int/2addr v15, v10

    add-int/2addr v15, v13

    .line 106
    aget v16, v14, v13

    aput v16, v14, v15

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_2
    const/4 v11, 0x0

    :goto_4
    const/4 v13, 0x1

    if-ge v11, v12, :cond_3

    mul-int v15, v11, v10

    add-int v16, v15, v10

    add-int/lit8 v16, v16, -0x1

    .line 107
    aget v13, v14, v15

    aput v13, v14, v16

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_3
    shl-int v11, v13, v5

    int-to-float v11, v11

    const/high16 v12, 0x3f800000    # 1.0f

    div-float/2addr v12, v11

    const/4 v11, 0x0

    :goto_5
    if-ge v11, v9, :cond_5

    const/4 v15, 0x0

    :goto_6
    if-ge v15, v7, :cond_4

    int-to-float v4, v15

    move/from16 v17, v13

    int-to-float v13, v8

    div-float/2addr v4, v13

    int-to-float v6, v11

    div-float/2addr v6, v13

    float-to-int v13, v4

    float-to-int v7, v6

    int-to-float v9, v13

    sub-float/2addr v4, v9

    int-to-float v9, v7

    sub-float/2addr v6, v9

    mul-float v9, v4, v4

    const/high16 v18, 0x40000000    # 2.0f

    mul-float v4, v4, v18

    const/high16 v19, 0x40400000    # 3.0f

    sub-float v4, v19, v4

    mul-float/2addr v9, v4

    mul-float v4, v6, v6

    mul-float v6, v6, v18

    sub-float v19, v19, v6

    mul-float v4, v4, v19

    mul-int v6, v7, v10

    add-int/2addr v6, v13

    .line 116
    aget v18, v14, v6

    add-int/lit8 v6, v6, 0x1

    aget v6, v14, v6

    add-int/lit8 v7, v7, 0x1

    mul-int/2addr v7, v10

    add-int/2addr v7, v13

    aget v13, v14, v7

    add-int/lit8 v7, v7, 0x1

    aget v7, v14, v7

    mul-int/lit16 v2, v11, 0x100

    add-int/2addr v2, v15

    .line 117
    aget v20, v3, v2

    sub-float v6, v6, v18

    mul-float/2addr v6, v9

    add-float v18, v18, v6

    sub-float/2addr v7, v13

    mul-float/2addr v7, v9

    add-float/2addr v13, v7

    sub-float v13, v13, v18

    mul-float/2addr v13, v4

    add-float v18, v18, v13

    mul-float v18, v18, v12

    add-float v20, v20, v18

    aput v20, v3, v2

    add-int/lit8 v15, v15, 0x1

    move/from16 v13, v17

    const/16 v2, 0x6000

    const/16 v6, 0xff

    const/16 v7, 0x100

    const/16 v9, 0x60

    goto :goto_6

    :cond_4
    move/from16 v17, v13

    add-int/lit8 v11, v11, 0x1

    const/16 v2, 0x6000

    const/16 v6, 0xff

    const/16 v7, 0x100

    const/16 v9, 0x60

    goto :goto_5

    :cond_5
    add-int/lit8 v5, v5, 0x1

    const/16 v2, 0x6000

    const/16 v6, 0xff

    const/16 v7, 0x100

    goto/16 :goto_1

    .line 121
    :cond_6
    new-array v1, v2, [I

    const/4 v2, 0x0

    :goto_7
    const/16 v4, 0x60

    if-ge v2, v4, :cond_8

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    int-to-double v6, v2

    mul-double/2addr v6, v4

    const/16 v4, 0x5f

    int-to-double v4, v4

    div-double/2addr v6, v4

    .line 123
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/4 v5, 0x0

    :goto_8
    const/16 v6, 0x100

    if-ge v5, v6, :cond_7

    mul-int/lit16 v6, v2, 0x100

    add-int/2addr v6, v5

    .line 125
    aget v7, v3, v6

    const/high16 v8, 0x3ff00000    # 1.875f

    div-float/2addr v7, v8

    const v8, 0x3ec28f5c    # 0.38f

    sub-float/2addr v7, v8

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const v8, 0x3ff33333    # 1.9f

    mul-float/2addr v7, v8

    mul-float/2addr v7, v4

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v7, v8

    .line 126
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/16 v8, 0xff

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/16 v9, 0xdc

    const/16 v10, 0xe1

    const/16 v11, 0xd2

    .line 127
    invoke-static {v7, v11, v9, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    aput v7, v1, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_7
    const/16 v8, 0xff

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 130
    :cond_8
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v4, 0x60

    const/16 v6, 0x100

    invoke-static {v1, v6, v4, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->fogBmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method private mapFocus(I)V
    .locals 5

    .line 237
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    sget-object v1, Lru/stalker/anomaly/ZoneBackdrop;->FOCUS:[[F

    aget-object v2, v1, p1

    const/4 v3, 0x0

    aget v2, v2, v3

    iget-object v4, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v4, v4, p1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    aput v2, v0, v3

    .line 238
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    aget-object v1, v1, p1

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v3, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object p1, v3, p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr v1, p1

    aput v1, v0, v2

    .line 239
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->m:Landroid/graphics/Matrix;

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->pt:[F

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->mapPoints([F)V

    return-void
.end method

.method private release()V
    .locals 4

    .line 154
    iget v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->generation:I

    .line 155
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ZoneBackdrop;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    move v1, v0

    .line 156
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    const/4 v3, 0x0

    .line 157
    aput-object v3, v2, v1

    .line 158
    iget-object v2, p0, Lru/stalker/anomaly/ZoneBackdrop;->loading:[Z

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 160
    iput-wide v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    return-void
.end method

.method private sceneMatrix(IF)V
    .locals 10

    .line 222
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    .line 223
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v2

    .line 224
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ZoneBackdrop;->coverScale(Landroid/graphics/Bitmap;)F

    move-result v3

    const v4, 0x46979000    # 19400.0f

    div-float/2addr p2, v4

    const/high16 v4, 0x3f800000    # 1.0f

    .line 225
    invoke-static {v4, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float v5, p2, p2

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr p2, v6

    const/high16 v7, 0x40400000    # 3.0f

    sub-float/2addr v7, p2

    mul-float/2addr v5, v7

    const p2, 0x3d8f5c29    # 0.07f

    mul-float/2addr p2, v5

    const v7, 0x3f87ae14    # 1.06f

    add-float/2addr p2, v7

    .line 228
    sget-object v7, Lru/stalker/anomaly/ZoneBackdrop;->FOCUS:[[F

    aget-object v8, v7, p1

    const/4 v9, 0x0

    aget v8, v8, v9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v8, v9

    mul-float/2addr v8, v3

    aget-object v7, v7, p1

    const/4 v9, 0x1

    aget v7, v7, v9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v7, v9

    mul-float/2addr v7, v3

    int-to-float v1, v1

    .line 229
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v3

    sub-float v9, v1, v9

    div-float/2addr v9, v6

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    div-float/2addr v2, v6

    .line 230
    rem-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_0

    const/high16 v4, -0x40800000    # -1.0f

    :cond_0
    mul-float/2addr v4, v1

    const p1, 0x3ccccccd    # 0.025f

    mul-float/2addr v4, p1

    const/high16 p1, 0x3f000000    # 0.5f

    sub-float/2addr v5, p1

    mul-float/2addr v4, v5

    .line 231
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->m:Landroid/graphics/Matrix;

    invoke-virtual {p1, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 232
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->m:Landroid/graphics/Matrix;

    add-float/2addr v4, v9

    invoke-virtual {p1, v4, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 233
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->m:Landroid/graphics/Matrix;

    add-float/2addr v9, v8

    add-float/2addr v2, v7

    invoke-virtual {p1, p2, p2, v9, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    return-void
.end method

.method private seedMote(IZ)V
    .locals 2

    .line 81
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->mx:[F

    iget-object v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    aput v1, v0, p1

    .line 82
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->my:[F

    if-eqz p2, :cond_0

    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    goto :goto_0

    :cond_0
    const p2, 0x3f866666    # 1.05f

    :goto_0
    aput p2, v0, p1

    .line 83
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->mvx:[F

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    mul-float/2addr v0, v1

    const v1, 0x3b83126f    # 0.004f

    add-float/2addr v0, v1

    aput v0, p2, p1

    .line 84
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->mvy:[F

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x3c83126f    # 0.016f

    mul-float/2addr v0, v1

    const v1, 0x3bc49ba6    # 0.006f

    add-float/2addr v0, v1

    neg-float v0, v0

    aput v0, p2, p1

    .line 85
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->ms:[F

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x3fe66666    # 1.8f

    mul-float/2addr v0, v1

    const v1, 0x3f19999a    # 0.6f

    add-float/2addr v0, v1

    aput v0, p2, p1

    .line 86
    iget-object p2, p0, Lru/stalker/anomaly/ZoneBackdrop;->mp:[F

    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x40c8f5c3    # 6.28f

    mul-float/2addr v0, v1

    aput v0, p2, p1

    return-void
.end method

.method private update()V
    .locals 2

    .line 183
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 184
    :goto_0
    iget-boolean v1, p0, Lru/stalker/anomaly/ZoneBackdrop;->running:Z

    if-ne v0, v1, :cond_1

    return-void

    .line 185
    :cond_1
    iput-boolean v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->running:Z

    if-eqz v0, :cond_3

    .line 187
    iget-object v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->grainBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lru/stalker/anomaly/ZoneBackdrop;->makeTextures()V

    .line 188
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->lastFrame:J

    .line 189
    iget v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    invoke-direct {p0, v0}, Lru/stalker/anomaly/ZoneBackdrop;->load(I)V

    .line 190
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->invalidate()V

    return-void

    .line 192
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/ZoneBackdrop;->release()V

    return-void
.end method


# virtual methods
.method synthetic lambda$load$0$ru-stalker-anomaly-ZoneBackdrop(IILandroid/graphics/Bitmap;)V
    .locals 2

    .line 144
    iget v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->generation:I

    if-ne p1, v0, :cond_2

    iget-boolean p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->running:Z

    if-nez p1, :cond_0

    goto :goto_0

    .line 145
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->loading:[Z

    const/4 v0, 0x0

    aput-boolean v0, p1, p2

    .line 146
    iget-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aput-object p3, p1, p2

    .line 147
    iget p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    if-ne p2, p1, :cond_1

    iget-wide p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-nez p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    .line 148
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->invalidate()V

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$load$1$ru-stalker-anomaly-ZoneBackdrop(II)V
    .locals 3

    .line 138
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 139
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    const/4 v1, 0x1

    .line 140
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x514

    if-ge v1, v2, :cond_0

    const/4 v1, 0x2

    .line 141
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 142
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lru/stalker/anomaly/ZoneBackdrop;->SCENES:[I

    aget v2, v2, p1

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 143
    new-instance v1, Lru/stalker/anomaly/ZoneBackdrop$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2, p1, v0}, Lru/stalker/anomaly/ZoneBackdrop$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ZoneBackdrop;IILandroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ZoneBackdrop;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 165
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 166
    invoke-direct {p0}, Lru/stalker/anomaly/ZoneBackdrop;->update()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 171
    iput-boolean v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->running:Z

    .line 172
    invoke-direct {p0}, Lru/stalker/anomaly/ZoneBackdrop;->release()V

    .line 173
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 244
    invoke-virtual {v0}, Lru/stalker/anomaly/ZoneBackdrop;->getWidth()I

    move-result v8

    invoke-virtual {v0}, Lru/stalker/anomaly/ZoneBackdrop;->getHeight()I

    move-result v9

    const v2, -0xf8f7f6

    .line 245
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 246
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 247
    iget-wide v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->lastFrame:J

    sub-long v2, v10, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 248
    iput-wide v10, v0, Lru/stalker/anomaly/ZoneBackdrop;->lastFrame:J

    const-wide/32 v4, 0x36ee80

    .line 249
    rem-long v4, v10, v4

    long-to-float v2, v4

    div-float v6, v2, v3

    .line 250
    iget v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    add-int/lit8 v3, v2, 0x1

    sget-object v4, Lru/stalker/anomaly/ZoneBackdrop;->SCENES:[I

    array-length v4, v4

    rem-int v13, v3, v4

    .line 251
    iget-object v3, v0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v2, v3, v2

    if-eqz v2, :cond_8

    .line 252
    iget-wide v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    iput-wide v10, v0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    .line 253
    :cond_0
    iget-wide v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    sub-long v2, v10, v2

    const-wide/16 v15, 0x36b0

    cmp-long v7, v2, v15

    if-lez v7, :cond_1

    .line 254
    invoke-direct {v0, v13}, Lru/stalker/anomaly/ZoneBackdrop;->load(I)V

    :cond_1
    const-wide/16 v15, 0x4268

    cmp-long v7, v2, v15

    const/16 v17, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    if-lez v7, :cond_3

    .line 257
    iget-object v7, v0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v13

    if-eqz v7, :cond_2

    sub-long v4, v2, v15

    long-to-float v4, v4

    const/high16 v5, 0x45160000    # 2400.0f

    div-float/2addr v4, v5

    invoke-static {v14, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move/from16 v20, v4

    goto :goto_0

    :cond_2
    sub-long v4, v10, v15

    .line 258
    iput-wide v4, v0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    :cond_3
    move/from16 v20, v17

    :goto_0
    move-wide v3, v2

    .line 260
    iget v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    const/16 v5, 0xff

    sub-float v7, v14, v20

    move-wide/from16 v21, v15

    move/from16 v16, v14

    const-wide/16 v14, 0x0

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ZoneBackdrop;->drawScene(Landroid/graphics/Canvas;IJIFF)V

    cmpl-float v0, v20, v17

    if-lez v0, :cond_4

    sub-long v3, v3, v21

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, v20

    .line 261
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    move/from16 v7, v20

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ZoneBackdrop;->drawScene(Landroid/graphics/Canvas;IJIFF)V

    move/from16 v23, v6

    move-object v6, v0

    move-object v0, v1

    move/from16 v1, v23

    goto :goto_1

    :cond_4
    move-object/from16 v0, p1

    move v1, v6

    move v2, v13

    move/from16 v7, v20

    move-object/from16 v6, p0

    :goto_1
    const/high16 v3, 0x3e800000    # 0.25f

    cmpl-float v3, v7, v3

    const/high16 v4, 0x3f000000    # 0.5f

    if-lez v3, :cond_5

    const/high16 v3, 0x3f400000    # 0.75f

    cmpg-float v3, v7, v3

    if-gez v3, :cond_5

    sub-float v20, v7, v4

    .line 262
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v3, v5

    sub-float v3, v16, v3

    invoke-direct {v6, v0, v3}, Lru/stalker/anomaly/ZoneBackdrop;->drawStatic(Landroid/graphics/Canvas;F)V

    :cond_5
    cmpl-float v3, v7, v16

    if-ltz v3, :cond_6

    .line 264
    iget-object v3, v6, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    iget v5, v6, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    const/4 v13, 0x0

    aput-object v13, v3, v5

    .line 265
    iput v2, v6, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    const-wide/16 v18, 0x960

    sub-long v10, v10, v18

    .line 266
    iput-wide v10, v6, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    .line 267
    iput-wide v14, v6, Lru/stalker/anomaly/ZoneBackdrop;->nextFlash:J

    :cond_6
    cmpl-float v3, v7, v4

    if-lez v3, :cond_7

    move v13, v2

    goto :goto_2

    .line 269
    :cond_7
    iget v13, v6, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    .line 270
    :goto_2
    iget v2, v6, Lru/stalker/anomaly/ZoneBackdrop;->lastReported:I

    if-eq v13, v2, :cond_9

    .line 271
    iput v13, v6, Lru/stalker/anomaly/ZoneBackdrop;->lastReported:I

    .line 272
    iget-object v2, v6, Lru/stalker/anomaly/ZoneBackdrop;->listener:Lru/stalker/anomaly/ZoneBackdrop$Listener;

    if-eqz v2, :cond_9

    invoke-interface {v2, v13}, Lru/stalker/anomaly/ZoneBackdrop$Listener;->onScene(I)V

    goto :goto_3

    :cond_8
    move/from16 v17, v6

    move-object v6, v0

    move-object v0, v1

    move/from16 v1, v17

    const/16 v17, 0x0

    .line 275
    :cond_9
    :goto_3
    invoke-direct {v6, v0, v12, v1}, Lru/stalker/anomaly/ZoneBackdrop;->drawMotes(Landroid/graphics/Canvas;FF)V

    int-to-float v3, v8

    int-to-float v4, v9

    .line 276
    iget-object v5, v6, Lru/stalker/anomaly/ZoneBackdrop;->vignette:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 277
    iget-object v5, v6, Lru/stalker/anomaly/ZoneBackdrop;->scrimBottom:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 278
    iget-object v5, v6, Lru/stalker/anomaly/ZoneBackdrop;->scrimLeft:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v7, v4

    move/from16 v2, v17

    :goto_4
    cmpg-float v0, v2, v7

    if-gez v0, :cond_a

    const/4 v1, 0x0

    .line 279
    iget-object v5, v6, Lru/stalker/anomaly/ZoneBackdrop;->lines:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v6}, Lru/stalker/anomaly/ZoneBackdrop;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    add-float/2addr v2, v0

    goto :goto_4

    .line 280
    :cond_a
    iget-object v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_b

    .line 281
    iget-object v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->gm:Landroid/graphics/Matrix;

    iget-object v1, v6, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    const/16 v2, 0xa0

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, v6, Lru/stalker/anomaly/ZoneBackdrop;->rnd:Ljava/util/Random;

    invoke-virtual {v4, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 282
    iget-object v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    iget-object v1, v6, Lru/stalker/anomaly/ZoneBackdrop;->gm:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 283
    iget-object v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    iget-object v1, v6, Lru/stalker/anomaly/ZoneBackdrop;->grainShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 284
    iget-object v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v2, 0x0

    .line 285
    iget-object v5, v6, Lru/stalker/anomaly/ZoneBackdrop;->grain:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v0, p1

    move v4, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 287
    :cond_b
    iget-boolean v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->running:Z

    if-eqz v0, :cond_c

    iget-object v0, v6, Lru/stalker/anomaly/ZoneBackdrop;->tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x21

    invoke-virtual {v6, v0, v1, v2}, Lru/stalker/anomaly/ZoneBackdrop;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V

    :cond_c
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 21

    move-object/from16 v0, p0

    .line 198
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->scrimLeft:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    move/from16 v10, p1

    int-to-float v11, v10

    const v3, 0x3f28f5c3    # 0.66f

    mul-float v5, v11, v3

    const v3, 0x55050608

    const v4, 0x50608

    const v6, -0xdfaf9f8

    const v7, -0x3ffaf9f8

    filled-new-array {v6, v7, v3, v4}, [I

    move-result-object v7

    const/4 v3, 0x4

    new-array v8, v3, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 200
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->scrimBottom:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    move/from16 v12, p2

    int-to-float v4, v12

    const v3, 0x3ed70a3d    # 0.42f

    mul-float v6, v4, v3

    const v3, 0x66040506

    const v5, 0x40506

    const v7, -0x19fbfafa

    filled-new-array {v7, v3, v5}, [I

    move-result-object v7

    const/4 v13, 0x3

    new-array v8, v13, [F

    fill-array-data v8, :array_1

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 202
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->vignette:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/RadialGradient;

    const v2, 0x3f19999a    # 0.6f

    mul-float v15, v11, v2

    const v2, 0x3ee66666    # 0.45f

    mul-float v16, v4, v2

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f47ae14    # 0.78f

    mul-float v17, v2, v3

    const/high16 v2, -0x58000000

    const/4 v3, 0x0

    filled-new-array {v3, v3, v2}, [I

    move-result-object v18

    new-array v2, v13, [F

    fill-array-data v2, :array_2

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v19, v2

    invoke-direct/range {v14 .. v20}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 204
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->lines:Landroid/graphics/Paint;

    const v2, 0xdffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    iget-object v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->lines:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move v1, v3

    .line 206
    :goto_0
    iget-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->bmp:[Landroid/graphics/Bitmap;

    array-length v4, v2

    if-ge v1, v4, :cond_0

    const/4 v4, 0x0

    .line 207
    aput-object v4, v2, v1

    .line 208
    iget-object v2, v0, Lru/stalker/anomaly/ZoneBackdrop;->loading:[Z

    aput-boolean v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 210
    :cond_0
    iget-boolean v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->running:Z

    if-eqz v1, :cond_1

    .line 211
    iget v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->generation:I

    const-wide/16 v1, 0x0

    .line 212
    iput-wide v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->sceneStart:J

    .line 213
    iget v1, v0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ZoneBackdrop;->load(I)V

    :cond_1
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 178
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 179
    invoke-direct {p0}, Lru/stalker/anomaly/ZoneBackdrop;->update()V

    return-void
.end method

.method scene()I
    .locals 1

    .line 77
    iget v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->current:I

    return v0
.end method

.method setListener(Lru/stalker/anomaly/ZoneBackdrop$Listener;)V
    .locals 1

    .line 72
    iput-object p1, p0, Lru/stalker/anomaly/ZoneBackdrop;->listener:Lru/stalker/anomaly/ZoneBackdrop$Listener;

    if-eqz p1, :cond_0

    .line 73
    iget v0, p0, Lru/stalker/anomaly/ZoneBackdrop;->lastReported:I

    if-ltz v0, :cond_0

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ZoneBackdrop$Listener;->onScene(I)V

    :cond_0
    return-void
.end method
