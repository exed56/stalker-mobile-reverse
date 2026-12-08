.class final Lru/stalker/anomaly/ShopHome$FrameBg;
.super Landroid/graphics/drawable/Drawable;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FrameBg"
.end annotation


# instance fields
.field private final c:Landroid/content/Context;

.field private final edge:F

.field private final f:Lru/stalker/anomaly/ShopHome$Frame;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V
    .locals 2

    .line 136
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 133
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->p:Landroid/graphics/Paint;

    .line 134
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->r:Landroid/graphics/RectF;

    .line 137
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->c:Landroid/content/Context;

    .line 138
    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->f:Lru/stalker/anomaly/ShopHome$Frame;

    .line 139
    invoke-static {p1, p3}, Lru/stalker/anomaly/ShopHome;->dp(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->edge:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 143
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$FrameBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 144
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->f:Lru/stalker/anomaly/ShopHome$Frame;

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->c:Landroid/content/Context;

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->r:Landroid/graphics/RectF;

    iget v6, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->edge:F

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v7

    move-object v4, p1

    invoke-virtual/range {v2 .. v7}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 147
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$FrameBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
