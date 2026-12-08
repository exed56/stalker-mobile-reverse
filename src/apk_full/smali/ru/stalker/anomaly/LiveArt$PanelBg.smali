.class final Lru/stalker/anomaly/LiveArt$PanelBg;
.super Landroid/graphics/drawable/Drawable;
.source "LiveArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PanelBg"
.end annotation


# instance fields
.field private final b:Landroid/graphics/Bitmap;

.field private final k:F

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 781
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 779
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->p:Landroid/graphics/Paint;

    .line 782
    const-string v0, "panel"

    invoke-static {p1, v0}, Lru/stalker/anomaly/LiveArt;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->b:Landroid/graphics/Bitmap;

    const v0, 0x3e6147ae    # 0.22f

    .line 783
    invoke-static {p1, v0}, Lru/stalker/anomaly/LiveArt;->px(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->k:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 787
    invoke-virtual {p0}, Lru/stalker/anomaly/LiveArt$PanelBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 788
    iget-object v2, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->b:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget v5, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->k:F

    iget-object v6, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->p:Landroid/graphics/Paint;

    const v4, 0x3df5c28f    # 0.12f

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/LiveArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 790
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 791
    iget-object v0, p0, Lru/stalker/anomaly/LiveArt$PanelBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
