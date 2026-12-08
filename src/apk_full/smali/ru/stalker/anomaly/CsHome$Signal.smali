.class final Lru/stalker/anomaly/CsHome$Signal;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Signal"
.end annotation


# instance fields
.field private final born:J

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 237
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 234
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$Signal;->p:Landroid/graphics/Paint;

    .line 235
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/CsHome$Signal;->born:J

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 241
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Signal;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Signal;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Signal;->getHeight()I

    move-result v2

    int-to-float v7, v2

    .line 242
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/anomaly/CsHome$Signal;->born:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x578

    div-long/2addr v2, v4

    const-wide/16 v4, 0x2

    rem-long/2addr v2, v4

    long-to-int v2, v2

    add-int/lit8 v2, v2, 0x3

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v0, v3

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    const/high16 v3, 0x40a00000    # 5.0f

    div-float/2addr v1, v3

    const/4 v3, 0x0

    move v9, v3

    :goto_0
    const/4 v3, 0x5

    if-ge v9, v3, :cond_1

    int-to-float v3, v9

    const v4, 0x3e333333    # 0.175f

    mul-float/2addr v4, v3

    const v5, 0x3e99999a    # 0.3f

    add-float/2addr v4, v5

    mul-float/2addr v4, v7

    add-float v5, v1, v0

    mul-float/2addr v3, v5

    .line 246
    iget-object v5, p0, Lru/stalker/anomaly/CsHome$Signal;->p:Landroid/graphics/Paint;

    if-ge v9, v2, :cond_0

    const v6, -0x4335a

    goto :goto_1

    :cond_0
    const v6, 0x40825d3f

    :goto_1
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v5, v7, v4

    add-float v6, v3, v1

    .line 247
    iget-object v8, p0, Lru/stalker/anomaly/CsHome$Signal;->p:Landroid/graphics/Paint;

    move v4, v3

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x2bc

    .line 249
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/CsHome$Signal;->postInvalidateDelayed(J)V

    return-void
.end method
