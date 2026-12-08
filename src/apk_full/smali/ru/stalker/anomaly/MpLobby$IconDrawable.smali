.class final Lru/stalker/anomaly/MpLobby$IconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "IconDrawable"
.end annotation


# instance fields
.field private final color:I

.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field private final s:I


# direct methods
.method constructor <init>(Landroid/content/Context;IIF)V
    .locals 2

    .line 1631
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1629
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->p:Landroid/graphics/Paint;

    .line 1631
    iput p2, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->kind:I

    iput p3, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->color:I

    invoke-static {p1, p4}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->s:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1632
    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$IconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v2, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->kind:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    iget v0, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->s:I

    int-to-float v0, v0

    const v1, 0x3ee66666    # 0.45f

    mul-float v5, v0, v1

    iget v6, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->color:I

    iget-object v7, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->p:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/MpLobby$Icons;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 1634
    iget v0, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->s:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 1633
    iget v0, p0, Lru/stalker/anomaly/MpLobby$IconDrawable;->s:I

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
