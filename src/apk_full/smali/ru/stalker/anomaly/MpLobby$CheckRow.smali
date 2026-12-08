.class final Lru/stalker/anomaly/MpLobby$CheckRow;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CheckRow"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field on:Z

.field private final p:Landroid/graphics/Paint;

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1554
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1553
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    .line 1554
    iput-object p2, p0, Lru/stalker/anomaly/MpLobby$CheckRow;->type:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby$CheckRow;->name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MpLobby$CheckRow;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 1556
    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$CheckRow;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v1

    sub-float v3, v1, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float v7, v3, v4

    .line 1557
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1558
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    const v5, 0x3d75c28f    # 0.06f

    mul-float/2addr v5, v1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1559
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    if-eqz v5, :cond_0

    const/16 v5, -0x4076

    goto :goto_0

    :cond_0
    const v5, -0x77000001

    :goto_0
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3da3d70a    # 0.08f

    mul-float v6, v1, v3

    add-float v8, v6, v2

    add-float v9, v7, v2

    .line 1560
    iget-object v10, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1561
    iget-boolean v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    const v5, -0x17110e

    const v9, 0x3ed70a3d    # 0.42f

    if-eqz v3, :cond_1

    .line 1562
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1563
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1564
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v2

    add-float v12, v6, v3

    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v2

    add-float v13, v7, v3

    mul-float v3, v2, v9

    add-float v14, v6, v3

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v3, v2

    add-float v15, v7, v3

    .line 1565
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v2

    add-float/2addr v6, v3

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    add-float/2addr v7, v2

    .line 1566
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    move-object/from16 v16, v2

    move v12, v14

    move v13, v15

    move v14, v6

    move v15, v7

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1568
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1569
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    sget-object v3, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1570
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    mul-float/2addr v9, v1

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1571
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    const v3, 0x3d23d70a    # 0.04f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1572
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const v5, -0x655852

    :goto_1
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v1

    add-float/2addr v8, v2

    .line 1574
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->name:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1575
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$CheckRow;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v8

    const v6, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    invoke-static {v3, v2, v5}, Lru/stalker/anomaly/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    div-float/2addr v1, v4

    .line 1576
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v5

    add-float/2addr v3, v5

    div-float/2addr v3, v4

    sub-float/2addr v1, v3

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby$CheckRow;->p:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    invoke-virtual {v11, v2, v8, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
