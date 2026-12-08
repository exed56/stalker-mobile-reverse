.class final Lru/stalker/anomaly/LiveArt$Embers;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Embers"
.end annotation


# instance fields
.field private final ash:[Z

.field private last:J

.field private final p:Landroid/graphics/Paint;

.field private final ph:[F

.field private final r:[F

.field private final rnd:Ljava/util/Random;

.field private final v:[F

.field private final warm:I

.field private final x:[F

.field private final y:[F


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 521
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x28

    .line 513
    new-array v0, p1, [F

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->x:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->y:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->v:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->r:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->ph:[F

    .line 514
    new-array p1, p1, [Z

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Embers;->ash:[Z

    .line 515
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Embers;->p:Landroid/graphics/Paint;

    .line 516
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    .line 522
    iput p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->warm:I

    const/4 p1, 0x0

    .line 523
    :goto_0
    iget-object p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->x:[F

    array-length p2, p2

    if-ge p1, p2, :cond_0

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/LiveArt$Embers;->seed(IZ)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private seed(IZ)V
    .locals 4

    .line 527
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->x:[F

    iget-object v1, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    aput v1, v0, p1

    .line 528
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->y:[F

    if-eqz p2, :cond_0

    iget-object p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    goto :goto_0

    :cond_0
    const p2, 0x3f866666    # 1.05f

    :goto_0
    aput p2, v0, p1

    .line 529
    iget-object p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->ash:[Z

    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    aput-boolean v0, p2, p1

    .line 530
    iget-object p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->v:[F

    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->ash:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_2

    const v0, 0x3c75c28f    # 0.015f

    goto :goto_2

    :cond_2
    const v0, 0x3d23d70a    # 0.04f

    :goto_2
    iget-object v1, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    iget-object v2, p0, Lru/stalker/anomaly/LiveArt$Embers;->ash:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_3

    const v3, 0x3ca3d70a    # 0.02f

    goto :goto_3

    :cond_3
    const v3, 0x3d75c28f    # 0.06f

    :goto_3
    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    aput v0, p2, p1

    .line 531
    iget-object p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->r:[F

    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    if-eqz v2, :cond_4

    const v1, 0x3fcccccd    # 1.6f

    mul-float/2addr v0, v1

    const v1, 0x3f99999a    # 1.2f

    goto :goto_4

    :cond_4
    const v1, 0x3fe66666    # 1.8f

    mul-float/2addr v0, v1

    const v1, 0x3f4ccccd    # 0.8f

    :goto_4
    add-float/2addr v0, v1

    aput v0, p2, p1

    .line 532
    iget-object p2, p0, Lru/stalker/anomaly/LiveArt$Embers;->ph:[F

    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x40c8f5c3    # 6.28f

    mul-float/2addr v0, v1

    aput v0, p2, p1

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 536
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 537
    iget-wide v2, p0, Lru/stalker/anomaly/LiveArt$Embers;->last:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_0

    const v2, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_0
    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 538
    :goto_0
    iput-wide v0, p0, Lru/stalker/anomaly/LiveArt$Embers;->last:J

    .line 539
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Embers;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Embers;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Embers;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result v3

    const/4 v5, 0x0

    move v6, v5

    .line 540
    :goto_1
    iget-object v7, p0, Lru/stalker/anomaly/LiveArt$Embers;->x:[F

    array-length v8, v7

    if-ge v6, v8, :cond_3

    .line 541
    iget-object v8, p0, Lru/stalker/anomaly/LiveArt$Embers;->y:[F

    aget v9, v8, v6

    iget-object v10, p0, Lru/stalker/anomaly/LiveArt$Embers;->v:[F

    aget v10, v10, v6

    mul-float/2addr v10, v2

    sub-float/2addr v9, v10

    aput v9, v8, v6

    .line 542
    iget-object v8, p0, Lru/stalker/anomaly/LiveArt$Embers;->ph:[F

    aget v9, v8, v6

    const v10, 0x3fd9999a    # 1.7f

    mul-float/2addr v10, v2

    add-float/2addr v9, v10

    aput v9, v8, v6

    .line 543
    aget v8, v7, v6

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    const v10, 0x3b83126f    # 0.004f

    mul-float/2addr v9, v10

    mul-float/2addr v9, v2

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    aput v8, v7, v6

    .line 544
    iget-object v7, p0, Lru/stalker/anomaly/LiveArt$Embers;->y:[F

    aget v7, v7, v6

    const v8, -0x42b33333    # -0.05f

    cmpg-float v7, v7, v8

    if-gez v7, :cond_1

    invoke-direct {p0, v6, v5}, Lru/stalker/anomaly/LiveArt$Embers;->seed(IZ)V

    .line 545
    :cond_1
    iget-object v7, p0, Lru/stalker/anomaly/LiveArt$Embers;->y:[F

    aget v7, v7, v6

    const v8, 0x3fcccccd    # 1.6f

    mul-float/2addr v7, v8

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 546
    iget-object v8, p0, Lru/stalker/anomaly/LiveArt$Embers;->ash:[Z

    aget-boolean v8, v8, v6

    if-eqz v8, :cond_2

    iget-object v8, p0, Lru/stalker/anomaly/LiveArt$Embers;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x428c0000    # 70.0f

    mul-float/2addr v7, v9

    float-to-int v7, v7

    shl-int/lit8 v7, v7, 0x18

    const v9, 0xb8b0a0

    or-int/2addr v7, v9

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    .line 547
    :cond_2
    iget-object v8, p0, Lru/stalker/anomaly/LiveArt$Embers;->p:Landroid/graphics/Paint;

    iget v9, p0, Lru/stalker/anomaly/LiveArt$Embers;->warm:I

    const v10, 0xffffff

    and-int/2addr v9, v10

    iget-object v10, p0, Lru/stalker/anomaly/LiveArt$Embers;->ph:[F

    aget v10, v10, v6

    const/high16 v11, 0x40400000    # 3.0f

    mul-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    mul-double/2addr v10, v12

    const-wide v12, 0x4062c00000000000L    # 150.0

    add-double/2addr v10, v12

    float-to-double v12, v7

    mul-double/2addr v10, v12

    double-to-int v7, v10

    shl-int/lit8 v7, v7, 0x18

    or-int/2addr v7, v9

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 548
    :goto_2
    iget-object v7, p0, Lru/stalker/anomaly/LiveArt$Embers;->x:[F

    aget v7, v7, v6

    mul-float/2addr v7, v0

    iget-object v8, p0, Lru/stalker/anomaly/LiveArt$Embers;->y:[F

    aget v8, v8, v6

    mul-float/2addr v8, v1

    iget-object v9, p0, Lru/stalker/anomaly/LiveArt$Embers;->r:[F

    aget v9, v9, v6

    mul-float/2addr v9, v3

    iget-object v10, p0, Lru/stalker/anomaly/LiveArt$Embers;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    :cond_3
    const-wide/16 v0, 0x21

    .line 550
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/LiveArt$Embers;->postInvalidateDelayed(J)V

    return-void
.end method
