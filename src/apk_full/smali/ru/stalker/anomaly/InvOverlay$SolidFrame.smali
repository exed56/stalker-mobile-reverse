.class final Lru/stalker/anomaly/InvOverlay$SolidFrame;
.super Landroid/graphics/drawable/Drawable;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SolidFrame"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final frame:Lru/stalker/anomaly/ShopHome$FrameBg;

.field private final inset:F

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;FI)V
    .locals 3

    .line 1329
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1325
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->fill:Landroid/graphics/Paint;

    .line 1326
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->r:Landroid/graphics/RectF;

    .line 1330
    new-instance v1, Lru/stalker/anomaly/ShopHome$FrameBg;

    sget-object v2, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    invoke-direct {v1, p1, v2, p2}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    iput-object v1, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->frame:Lru/stalker/anomaly/ShopHome$FrameBg;

    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr p2, v1

    .line 1331
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p1

    iput p2, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->inset:F

    .line 1332
    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 1336
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$SolidFrame;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 1337
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->r:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->inset:F

    invoke-virtual {v0, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 1338
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1339
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->frame:Lru/stalker/anomaly/ShopHome$FrameBg;

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay$SolidFrame;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ShopHome$FrameBg;->setBounds(Landroid/graphics/Rect;)V

    .line 1340
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$SolidFrame;->frame:Lru/stalker/anomaly/ShopHome$FrameBg;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ShopHome$FrameBg;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
