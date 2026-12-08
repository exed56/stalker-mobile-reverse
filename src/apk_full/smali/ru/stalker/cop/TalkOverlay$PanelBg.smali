.class final Lru/stalker/cop/TalkOverlay$PanelBg;
.super Landroid/graphics/drawable/Drawable;
.source "TalkOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/TalkOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PanelBg"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final frame:Lru/stalker/cop/ShopHome$FrameBg;

.field private final inset:F

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 787
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 783
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->fill:Landroid/graphics/Paint;

    .line 784
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->r:Landroid/graphics/RectF;

    .line 788
    new-instance v1, Lru/stalker/cop/ShopHome$FrameBg;

    sget-object v2, Lru/stalker/cop/ShopHome;->BANNER:Lru/stalker/cop/ShopHome$Frame;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {v1, p1, v2, v3}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    iput-object v1, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->frame:Lru/stalker/cop/ShopHome$FrameBg;

    .line 789
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr p1, v1

    .line 790
    iput p1, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->inset:F

    const p1, -0xdedeff0

    .line 791
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 795
    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/cop/TalkOverlay$PanelBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 796
    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->r:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->inset:F

    invoke-virtual {v0, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 797
    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 798
    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->frame:Lru/stalker/cop/ShopHome$FrameBg;

    invoke-virtual {p0}, Lru/stalker/cop/TalkOverlay$PanelBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cop/ShopHome$FrameBg;->setBounds(Landroid/graphics/Rect;)V

    .line 799
    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->frame:Lru/stalker/cop/ShopHome$FrameBg;

    invoke-virtual {v0, p1}, Lru/stalker/cop/ShopHome$FrameBg;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 802
    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lru/stalker/cop/TalkOverlay$PanelBg;->frame:Lru/stalker/cop/ShopHome$FrameBg;

    invoke-virtual {v0, p1}, Lru/stalker/cop/ShopHome$FrameBg;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
