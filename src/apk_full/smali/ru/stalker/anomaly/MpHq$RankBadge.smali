.class final Lru/stalker/anomaly/MpHq$RankBadge;
.super Landroid/view/View;
.source "MpHq.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpHq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RankBadge"
.end annotation


# instance fields
.field idx:I

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 189
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 188
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpHq$RankBadge;->p:Landroid/graphics/Paint;

    .line 189
    iput p2, p0, Lru/stalker/anomaly/MpHq$RankBadge;->idx:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 191
    invoke-virtual {p0}, Lru/stalker/anomaly/MpHq$RankBadge;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/MpHq$RankBadge;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 192
    invoke-virtual {p0}, Lru/stalker/anomaly/MpHq$RankBadge;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v4, v1, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/MpHq$RankBadge;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v5, v1, v2

    iget v7, p0, Lru/stalker/anomaly/MpHq$RankBadge;->idx:I

    const/4 v1, 0x5

    if-lt v7, v1, :cond_0

    const v1, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_0
    const v1, 0x3ed70a3d    # 0.42f

    :goto_0
    mul-float v6, v0, v1

    iget-object v8, p0, Lru/stalker/anomaly/MpHq$RankBadge;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lru/stalker/anomaly/MpHq;->drawRank(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    return-void
.end method
