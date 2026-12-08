.class final Lru/stalker/hub/HubActivity$Brand;
.super Landroid/view/View;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Brand"
.end annotation


# instance fields
.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;I)V
    .locals 0

    .line 1625
    iput-object p1, p0, Lru/stalker/hub/HubActivity$Brand;->this$0:Lru/stalker/hub/HubActivity;

    .line 1626
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1623
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    .line 1627
    iput p3, p0, Lru/stalker/hub/HubActivity$Brand;->kind:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 1632
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Brand;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Brand;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float v7, v1, v6

    div-float v3, v2, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    div-float/2addr v4, v6

    .line 1633
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1634
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1635
    iget v5, p0, Lru/stalker/hub/HubActivity$Brand;->kind:I

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, -0x1

    if-eqz v5, :cond_2

    const/4 v1, 0x1

    const v2, 0x3df5c28f    # 0.12f

    const v10, 0x3ee66666    # 0.45f

    if-eq v5, v1, :cond_1

    const/4 v1, 0x2

    if-eq v5, v1, :cond_0

    .line 1677
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v5, -0xd1c5d2

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1678
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1679
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1680
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v4

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1681
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v2, -0x301740

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v1

    .line 1683
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1684
    new-instance v1, Landroid/graphics/RectF;

    mul-float/2addr v10, v4

    sub-float v2, v7, v10

    sub-float v5, v3, v4

    add-float/2addr v10, v7

    add-float v6, v3, v4

    invoke-direct {v1, v2, v5, v10, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sub-float v1, v7, v4

    add-float/2addr v7, v4

    .line 1685
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    move v4, v3

    move-object v0, p1

    move v2, v3

    move v3, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_0
    move v11, v3

    .line 1662
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1663
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v11, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr v1, v4

    const v2, 0x3e851eb8    # 0.26f

    mul-float v8, v4, v2

    move v4, v1

    .line 1665
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v7, v4

    sub-float v3, v11, v4

    add-float v9, v7, v4

    add-float/2addr v4, v11

    invoke-direct {v1, v2, v3, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1666
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1667
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1668
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v3, -0x15bccb

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v4, 0x0

    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x3cea0000    # -150.0f

    const/high16 v3, 0x42d20000    # 105.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1669
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v2, -0x443fb

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x43160000    # 150.0f

    const/high16 v3, 0x42700000    # 60.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1670
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v2, -0xcb57ad

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x42340000    # 45.0f

    const/high16 v3, 0x42d20000    # 105.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1671
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v2, -0xbd7a0c

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x3ee00000    # -10.0f

    const/high16 v3, 0x425c0000    # 55.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1672
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    div-float/2addr v8, v6

    sub-float v2, v11, v8

    add-float v3, v9, v8

    add-float v4, v11, v8

    .line 1673
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    move v11, v3

    move v3, v7

    .line 1647
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v5, -0xd55412

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1648
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v11, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1649
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1650
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v4

    sub-float v7, v3, v5

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, v4

    sub-float v5, v11, v5

    .line 1651
    invoke-virtual {v1, v7, v5}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v8, v4

    add-float v7, v3, v8

    mul-float/2addr v10, v4

    sub-float v5, v11, v10

    .line 1652
    invoke-virtual {v1, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v4

    add-float v7, v3, v5

    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v5, v4

    add-float/2addr v5, v11

    .line 1653
    invoke-virtual {v1, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v4

    sub-float v7, v3, v5

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v4

    add-float v6, v11, v5

    .line 1654
    invoke-virtual {v1, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v7, v3, v5

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v4

    add-float/2addr v3, v11

    .line 1655
    invoke-virtual {v1, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float/2addr v4, v2

    add-float v3, v11, v4

    .line 1656
    invoke-virtual {v1, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1657
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1658
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_2
    move v11, v3

    move v3, v7

    .line 1637
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const v7, -0xff8801

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1638
    new-instance v5, Landroid/graphics/RectF;

    const/4 v7, 0x0

    invoke-direct {v5, v7, v7, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v1

    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1639
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1640
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1641
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1642
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    mul-float/2addr v2, v8

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1643
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->descent()F

    move-result v1

    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v6

    sub-float v1, v11, v1

    iget-object v2, p0, Lru/stalker/hub/HubActivity$Brand;->p:Landroid/graphics/Paint;

    const-string v4, "\u0412\u041a"

    invoke-virtual {p1, v4, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
