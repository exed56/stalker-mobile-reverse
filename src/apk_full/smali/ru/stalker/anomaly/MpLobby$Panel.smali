.class final Lru/stalker/anomaly/MpLobby$Panel;
.super Landroid/widget/FrameLayout;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Panel"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1584
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1582
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    .line 1583
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    const/4 p1, 0x0

    .line 1584
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpLobby$Panel;->setWillNotDraw(Z)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MpLobby$Panel;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1586
    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Panel;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$Panel;->getHeight()I

    move-result v1

    int-to-float v6, v1

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, v2

    .line 1587
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1588
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    sub-float v4, v0, v1

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v0, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    sub-float v4, v6, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 1589
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1590
    iget-object v10, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v8, -0xff9f9fa

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v7, -0x19f2f3f4

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1591
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1592
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1593
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1594
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    const v3, 0x3b83126f    # 0.004f

    mul-float/2addr v3, v0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1595
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    const/16 v3, 0x88

    const v4, -0x1168b1

    invoke-static {v4, v3}, Lru/stalker/anomaly/MpLobby;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1596
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1597
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    const v3, 0x3c23d70a    # 0.01f

    mul-float/2addr v3, v0

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1598
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3f19999a    # 0.6f

    mul-float v4, v1, v2

    const v1, 0x3ea3d70a    # 0.32f

    mul-float v6, v0, v1

    const/4 v7, 0x0

    .line 1599
    iget-object v8, p0, Lru/stalker/anomaly/MpLobby$Panel;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
