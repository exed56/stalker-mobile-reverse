.class final Lru/stalker/hub/HubActivity$Icon;
.super Landroid/view/View;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Icon"
.end annotation


# instance fields
.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;I)V
    .locals 1

    .line 1739
    iput-object p1, p0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    .line 1740
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1737
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    .line 1741
    iput p3, p0, Lru/stalker/hub/HubActivity$Icon;->kind:I

    .line 1742
    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p3, 0x3fcccccd    # 1.6f

    .line 1743
    invoke-static {p1, p3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 p3, 0x3fc00000    # 1.5f

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1744
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1745
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const p1, -0x171b28

    .line 1746
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1751
    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Icon;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Icon;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    int-to-float v4, v4

    div-float v11, v2, v5

    div-float v8, v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v6

    div-float/2addr v6, v5

    sub-float v7, v6, v4

    .line 1752
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 1753
    iget v9, v0, Lru/stalker/hub/HubActivity$Icon;->kind:I

    const v10, 0x3ee66666    # 0.45f

    if-eqz v9, :cond_6

    const v12, 0x3dcccccd    # 0.1f

    const/4 v13, 0x1

    const v14, 0x3f0ccccd    # 0.55f

    const v15, 0x3f19999a    # 0.6f

    const v16, 0x3e4ccccd    # 0.2f

    if-eq v9, v13, :cond_5

    const/4 v13, 0x2

    const v17, 0x3eb33333    # 0.35f

    if-eq v9, v13, :cond_4

    const/4 v13, 0x3

    const v18, 0x3e19999a    # 0.15f

    const/high16 v19, 0x3f000000    # 0.5f

    if-eq v9, v13, :cond_3

    const/4 v5, 0x4

    const v13, 0x3f1eb852    # 0.62f

    if-eq v9, v5, :cond_2

    const/4 v5, 0x5

    if-eq v9, v5, :cond_0

    .line 1798
    iget-object v5, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1799
    iget-object v5, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    const v9, -0x1ac6cb

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    sub-float/2addr v3, v4

    mul-float v18, v18, v7

    sub-float v3, v3, v18

    .line 1800
    invoke-virtual {v6, v11, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v16, v16, v7

    move v9, v7

    sub-float v7, v4, v16

    move v14, v9

    add-float v9, v4, v16

    mul-float v5, v14, v12

    sub-float v5, v4, v5

    mul-float/2addr v10, v14

    add-float v12, v4, v10

    move v10, v5

    .line 1801
    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    sub-float/2addr v2, v4

    sub-float v7, v2, v16

    add-float v9, v2, v16

    move v12, v10

    move v10, v8

    move v8, v12

    move v12, v3

    .line 1802
    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1803
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_0
    move v14, v7

    const/4 v2, 0x0

    move v7, v2

    :goto_0
    const/16 v2, 0x8

    if-ge v7, v2, :cond_1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    int-to-double v4, v7

    mul-double/2addr v4, v2

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    div-double/2addr v4, v2

    .line 1791
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v14

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    add-float/2addr v2, v11

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v6, v9

    mul-float/2addr v6, v14

    mul-float/2addr v6, v3

    add-float v3, v8, v6

    .line 1792
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v6, v9

    mul-float/2addr v6, v14

    add-float/2addr v6, v11

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v14

    add-float v5, v8, v4

    move v4, v6

    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    .line 1791
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    mul-float v7, v14, v13

    .line 1794
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float v7, v14, v2

    .line 1795
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_2
    move v9, v7

    .line 1782
    new-instance v3, Landroid/graphics/RectF;

    mul-float v7, v9, v14

    sub-float v5, v8, v7

    sub-float/2addr v2, v4

    mul-float v6, v9, v15

    add-float/2addr v6, v8

    invoke-direct {v3, v4, v5, v2, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v9, v19

    iget-object v4, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float v2, v9, v13

    sub-float v2, v11, v2

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v9

    sub-float v4, v11, v3

    .line 1783
    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    move v5, v8

    move v3, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v9

    sub-float v2, v11, v1

    mul-float v1, v9, v16

    sub-float v3, v8, v1

    add-float v5, v8, v1

    .line 1784
    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v2, v9, v17

    add-float/2addr v2, v11

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, v9

    sub-float v3, v8, v3

    .line 1785
    iget-object v4, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    const v5, 0x3f8ccccd    # 1.1f

    invoke-static {v4, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v11, v7

    const v2, 0x3e0f5c29    # 0.14f

    mul-float v7, v9, v2

    add-float/2addr v8, v7

    .line 1786
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v2, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_3
    move v9, v7

    .line 1777
    new-instance v6, Landroid/graphics/RectF;

    sub-float/2addr v2, v4

    sub-float v7, v3, v4

    invoke-direct {v6, v4, v4, v2, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v2, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v3, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v2, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float v2, v9, v19

    sub-float v2, v11, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v9

    add-float/2addr v3, v11

    mul-float v5, v9, v15

    add-float/2addr v5, v4

    .line 1778
    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    move/from16 v20, v4

    move v4, v3

    move/from16 v3, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    mul-float v1, v9, v14

    sub-float v2, v11, v1

    mul-float v3, v9, v18

    add-float/2addr v3, v8

    add-float v4, v11, v1

    .line 1779
    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v5, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_4
    move v9, v7

    .line 1771
    new-instance v5, Landroid/graphics/RectF;

    mul-float v7, v9, v17

    add-float v10, v4, v7

    sub-float/2addr v2, v4

    sub-float v7, v2, v7

    sub-float/2addr v3, v4

    invoke-direct {v5, v4, v10, v7, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-static {v3, v7}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v10, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v10, v7}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v7

    int-to-float v7, v7

    sget-object v10, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v5, v3, v7, v10}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1772
    iget-object v3, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v3, 0x3e3851ec    # 0.18f

    mul-float v7, v9, v3

    sub-float/2addr v11, v7

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v9

    add-float/2addr v4, v3

    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v9

    .line 1773
    iget-object v5, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v4, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v4, v9, v16

    sub-float/2addr v2, v4

    add-float/2addr v8, v7

    .line 1774
    iget-object v4, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_5
    move v9, v7

    mul-float v7, v9, v16

    add-float v5, v4, v7

    .line 1760
    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v7, v9, v10

    add-float v10, v4, v7

    .line 1761
    invoke-virtual {v6, v10, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v5, v9

    add-float/2addr v5, v4

    add-float/2addr v8, v7

    .line 1762
    invoke-virtual {v6, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v2, v4

    mul-float v7, v9, v12

    sub-float v5, v2, v7

    .line 1763
    invoke-virtual {v6, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v5, v9, v15

    add-float/2addr v5, v4

    .line 1764
    invoke-virtual {v6, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v8, v9, v14

    add-float/2addr v8, v4

    .line 1765
    invoke-virtual {v6, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1766
    iget-object v5, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v5, 0x3f666666    # 0.9f

    mul-float/2addr v5, v9

    add-float/2addr v5, v4

    sub-float/2addr v3, v4

    sub-float/2addr v3, v7

    .line 1767
    iget-object v4, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    const v6, 0x3fb33333    # 1.4f

    invoke-static {v4, v6}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v7, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v4, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, 0x3e99999a    # 0.3f

    mul-float v7, v9, v4

    sub-float/2addr v2, v7

    .line 1768
    iget-object v4, v0, Lru/stalker/hub/HubActivity$Icon;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v4, v6}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_6
    move v9, v7

    .line 1755
    iget-object v2, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v9, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1756
    new-instance v2, Landroid/graphics/RectF;

    mul-float v7, v9, v10

    sub-float v3, v11, v7

    sub-float v4, v8, v9

    add-float v5, v11, v7

    add-float v6, v8, v9

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sub-float v2, v11, v9

    add-float v4, v11, v9

    .line 1757
    iget-object v6, v0, Lru/stalker/hub/HubActivity$Icon;->p:Landroid/graphics/Paint;

    move v5, v8

    move v3, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
