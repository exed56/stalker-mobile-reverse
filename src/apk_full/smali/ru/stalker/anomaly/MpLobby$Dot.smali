.class final Lru/stalker/anomaly/MpLobby$Dot;
.super Landroid/graphics/drawable/Drawable;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dot"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final s:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 1619
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1617
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby$Dot;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40e00000    # 7.0f

    .line 1619
    invoke-static {p1, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MpLobby$Dot;->s:I

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 1620
    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Dot;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    iget v2, p0, Lru/stalker/anomaly/MpLobby$Dot;->s:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$Dot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 1622
    iget v0, p0, Lru/stalker/anomaly/MpLobby$Dot;->s:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 1621
    iget v0, p0, Lru/stalker/anomaly/MpLobby$Dot;->s:I

    return v0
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
