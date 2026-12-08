.class final Lru/stalker/anomaly/LiveArt$Stage;
.super Landroid/view/View;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stage"
.end annotation


# instance fields
.field gold:Z

.field private final p:Landroid/graphics/Paint;

.field twin:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 736
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 734
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/LiveArt$Stage;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 739
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Stage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$Stage;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 740
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    rem-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x453b8000    # 3000.0f

    div-float/2addr v2, v3

    float-to-double v2, v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    .line 741
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    add-double/2addr v2, v4

    double-to-float v2, v2

    .line 742
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 743
    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v4, 0x40000000    # 2.0f

    div-float v6, v0, v4

    const v7, 0x3f6147ae    # 0.88f

    mul-float/2addr v7, v1

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v8, v0

    const/high16 v9, 0x42700000    # 60.0f

    mul-float/2addr v2, v9

    const/high16 v9, 0x42b40000    # 90.0f

    add-float/2addr v2, v9

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    .line 744
    iget-boolean v9, p0, Lru/stalker/anomaly/LiveArt$Stage;->gold:Z

    if-eqz v9, :cond_0

    const v9, 0xf2c14e

    goto :goto_0

    :cond_0
    const v9, 0xff8a1e

    :goto_0
    const v10, 0xffffff

    and-int/2addr v9, v10

    or-int/2addr v9, v2

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 743
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 745
    new-instance v2, Landroid/graphics/RectF;

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v1

    const v6, 0x3f866666    # 1.05f

    mul-float/2addr v6, v1

    const/4 v7, 0x0

    invoke-direct {v2, v7, v5, v0, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 746
    iget-object v2, p0, Lru/stalker/anomaly/LiveArt$Stage;->twin:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    .line 747
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v0, v2

    iget-object v3, p0, Lru/stalker/anomaly/LiveArt$Stage;->twin:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v1, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 748
    iget-object v3, p0, Lru/stalker/anomaly/LiveArt$Stage;->twin:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    iget-object v5, p0, Lru/stalker/anomaly/LiveArt$Stage;->twin:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    .line 749
    iget-object v2, p0, Lru/stalker/anomaly/LiveArt$Stage;->twin:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    sub-float v7, v0, v3

    div-float/2addr v7, v4

    sub-float v5, v1, v5

    add-float/2addr v0, v3

    div-float/2addr v0, v4

    invoke-direct {v6, v7, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$Stage;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, v2, v1, v6, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    const-wide/16 v0, 0x32

    .line 751
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/LiveArt$Stage;->postInvalidateDelayed(J)V

    return-void
.end method
