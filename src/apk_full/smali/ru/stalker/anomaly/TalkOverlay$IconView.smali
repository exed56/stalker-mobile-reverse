.class final Lru/stalker/anomaly/TalkOverlay$IconView;
.super Landroid/view/View;
.source "TalkOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TalkOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IconView"
.end annotation


# instance fields
.field private b:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/TalkOverlay;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V
    .locals 0

    .line 681
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 680
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 684
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 685
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 686
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 687
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v2

    div-float/2addr v5, v4

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    div-float/2addr v6, v4

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v2

    div-float/2addr v1, v4

    invoke-direct {v0, v3, v5, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 688
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method set(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 682
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$IconView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay$IconView;->invalidate()V

    return-void
.end method
