.class final Lru/stalker/anomaly/MpLobby$Bar;
.super Landroid/graphics/drawable/Drawable;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Bar"
.end annotation


# instance fields
.field private final h:I

.field private final p:Landroid/graphics/Paint;

.field private final w:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1607
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1605
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby$Bar;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    .line 1607
    invoke-static {p1, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/MpLobby$Bar;->w:I

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p1, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MpLobby$Bar;->h:I

    const p1, -0x1168b1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 1608
    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Bar;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby$Bar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 1610
    iget v0, p0, Lru/stalker/anomaly/MpLobby$Bar;->h:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 1609
    iget v0, p0, Lru/stalker/anomaly/MpLobby$Bar;->w:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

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
