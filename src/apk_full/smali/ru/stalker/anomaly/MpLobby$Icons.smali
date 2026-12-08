.class final Lru/stalker/anomaly/MpLobby$Icons;
.super Ljava/lang/Object;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Icons"
.end annotation


# static fields
.field static final BACK:I = 0x8

.field static final BARS:I = 0x2

.field static final CHEVRON:I = 0x7

.field static final COIN:I = 0x5

.field static final CROSSHAIR:I = 0x0

.field static final CROWN:I = 0xc

.field static final GEAR:I = 0x6

.field static final GLOBE:I = 0x9

.field static final PACK:I = 0x3

.field static final PEOPLE:I = 0x4

.field static final RIFLES:I = 0x1

.field static final SIGNAL:I = 0xb

.field static final TREFOIL:I = 0xa


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1641
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v5, p6

    const/4 v1, 0x0

    .line 1646
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move/from16 v1, p5

    .line 1647
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1648
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, v8

    .line 1649
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1650
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1651
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1652
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f19999a    # 0.6f

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3e800000    # 0.25f

    const v9, 0x3ecccccd    # 0.4f

    const v10, 0x3e8f5c29    # 0.28f

    const v11, 0x3dcccccd    # 0.1f

    const v12, 0x3f4ccccd    # 0.8f

    const v13, 0x3df5c28f    # 0.12f

    const/4 v14, 0x0

    const v15, 0x3f1eb852    # 0.62f

    const v16, 0x3f0ccccd    # 0.55f

    const/high16 v17, 0x3f000000    # 0.5f

    const v18, 0x3f266666    # 0.65f

    const v19, 0x3ee66666    # 0.45f

    const v20, 0x3eb33333    # 0.35f

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    .line 1731
    :pswitch_0
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sub-float v3, v6, v8

    mul-float/2addr v2, v8

    add-float/2addr v2, v7

    .line 1732
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v4, v8, v17

    sub-float v4, v7, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v3, v8, v19

    sub-float v9, v6, v3

    invoke-virtual {v1, v9, v7}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v9, v8, v12

    sub-float v9, v7, v9

    .line 1733
    invoke-virtual {v1, v6, v9}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v3, v6

    invoke-virtual {v1, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v3, v6, v8

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1734
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1735
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1727
    :pswitch_1
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_0
    const/4 v1, 0x4

    if-ge v14, v1, :cond_1

    sub-float v1, v6, v8

    int-to-float v2, v14

    mul-float/2addr v2, v8

    mul-float v2, v2, v16

    add-float/2addr v1, v2

    add-float v4, v7, v8

    add-int/lit8 v14, v14, 0x1

    int-to-float v2, v14

    mul-float/2addr v2, v8

    mul-float v2, v2, v19

    sub-float v2, v4, v2

    mul-float v3, v8, v20

    add-float/2addr v3, v1

    .line 1728
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 1720
    :pswitch_2
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v1, v8, v13

    .line 1721
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1722
    invoke-virtual {v0, v6, v7, v8, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1723
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v8

    .line 1724
    invoke-static {v0, v6, v7, v1, v5}, Lru/stalker/anomaly/MpLobby$Icons;->drawTrefoil(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1715
    :pswitch_3
    invoke-virtual {v0, v6, v7, v8, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1716
    new-instance v1, Landroid/graphics/RectF;

    mul-float v2, v8, v19

    sub-float v3, v6, v2

    sub-float v4, v7, v8

    add-float/2addr v2, v6

    add-float v9, v7, v8

    invoke-direct {v1, v3, v4, v2, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sub-float v1, v6, v8

    add-float v3, v6, v8

    move/from16 v4, p3

    move v2, v7

    .line 1717
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_4
    mul-float v0, v8, v10

    .line 1710
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    mul-float v0, v8, v9

    add-float v1, v6, v0

    sub-float v2, p3, v8

    mul-float v0, v8, v17

    sub-float v3, v6, v0

    move-object/from16 v0, p0

    move/from16 v4, p3

    .line 1711
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, p3, v8

    move v0, v3

    move v3, v1

    move v1, v0

    move-object/from16 v0, p0

    move/from16 v2, p3

    move-object/from16 v5, p6

    .line 1712
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1700
    :pswitch_5
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_1
    const/4 v3, 0x2

    if-ge v14, v3, :cond_1

    mul-float v3, v8, v2

    sub-float v3, v7, v3

    int-to-float v4, v14

    mul-float/2addr v4, v8

    mul-float v4, v4, v18

    add-float/2addr v3, v4

    .line 1703
    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    sub-float v4, v6, v8

    .line 1704
    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v9, v8, v16

    add-float/2addr v9, v3

    invoke-virtual {v1, v6, v9}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v9, v6, v8

    invoke-virtual {v1, v9, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v10, v8, v20

    add-float/2addr v10, v3

    .line 1705
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v9, v8

    add-float/2addr v3, v9

    invoke-virtual {v1, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1706
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :pswitch_6
    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, v8

    .line 1691
    invoke-virtual {v0, v6, v7, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_2
    const/16 v1, 0x8

    if-ge v14, v1, :cond_0

    mul-int/lit8 v1, v14, 0x2d

    int-to-double v1, v1

    .line 1693
    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    .line 1694
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v8

    mul-float/2addr v3, v15

    add-float/2addr v3, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v4, v9

    mul-float/2addr v4, v8

    mul-float/2addr v4, v15

    add-float/2addr v4, v7

    .line 1695
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, v8

    add-float/2addr v9, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v8

    add-float/2addr v1, v7

    move v2, v4

    move v4, v1

    move v1, v3

    move v3, v9

    .line 1694
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    :cond_0
    mul-float v1, v8, v18

    .line 1697
    invoke-virtual {v0, v6, v7, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1685
    :pswitch_7
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1686
    invoke-virtual {v0, v6, v7, v8, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, -0x94c5ee

    .line 1687
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v1, v8, v15

    .line 1688
    invoke-static {v0, v6, v7, v1, v5}, Lru/stalker/anomaly/MpLobby$Icons;->drawTrefoil(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_8
    mul-float v1, v8, v20

    sub-float v2, v6, v1

    sub-float v1, v7, v1

    mul-float/2addr v3, v8

    .line 1679
    invoke-virtual {v0, v2, v1, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v1, v8, v19

    add-float/2addr v1, v6

    mul-float v2, v8, v4

    sub-float v2, v7, v2

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v8

    .line 1680
    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1681
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v6, v8

    const v4, 0x3d4ccccd    # 0.05f

    mul-float v9, v8, v4

    add-float v4, v7, v9

    add-float/2addr v3, v6

    const v10, 0x3fa66666    # 1.3f

    mul-float/2addr v10, v8

    add-float/2addr v10, v7

    invoke-direct {v1, v2, v4, v3, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x0

    const/high16 v2, 0x43340000    # 180.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1682
    new-instance v1, Landroid/graphics/RectF;

    add-float v0, v6, v9

    mul-float v2, v8, v11

    add-float/2addr v2, v7

    add-float v3, v6, v8

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v8

    add-float/2addr v4, v7

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x430c0000    # 140.0f

    const/4 v4, 0x0

    const/high16 v2, 0x43480000    # 200.0f

    move-object/from16 v0, p0

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1673
    :pswitch_9
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v9, 0x3f400000    # 0.75f

    mul-float/2addr v9, v8

    sub-float v10, v6, v9

    mul-float v11, v8, v16

    sub-float v11, v7, v11

    add-float/2addr v9, v6

    add-float v12, v7, v8

    invoke-direct {v2, v10, v11, v9, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v4, v8

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v4, v4, v11}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1674
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1675
    new-instance v1, Landroid/graphics/RectF;

    mul-float v2, v8, v20

    sub-float v4, v6, v2

    sub-float v11, v7, v8

    add-float/2addr v2, v6

    mul-float/2addr v3, v8

    sub-float v3, v7, v3

    invoke-direct {v1, v4, v11, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x0

    const/high16 v2, 0x43340000    # 180.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr v0, v8

    add-float v2, v7, v0

    move v4, v2

    move-object/from16 v0, p0

    move-object/from16 v5, p6

    move v3, v9

    move v1, v10

    .line 1676
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1667
    :pswitch_a
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sub-float v1, v6, v8

    mul-float v0, v8, v11

    add-float v2, v7, v0

    mul-float v11, v8, v19

    sub-float v3, v6, v11

    add-float v4, v7, v8

    move-object/from16 v0, p0

    .line 1668
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    mul-float v0, v8, v10

    sub-float v1, v6, v0

    mul-float v2, v8, v9

    sub-float v2, v7, v2

    add-float v3, v6, v0

    move-object/from16 v0, p0

    move-object/from16 v5, p6

    .line 1669
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-float v1, v6, v11

    sub-float v2, v7, v8

    add-float v3, v6, v8

    .line 1670
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    :pswitch_b
    sub-float v1, v6, v8

    mul-float v9, v8, v12

    sub-float v2, v7, v9

    add-float v3, v6, v9

    add-float v4, v7, v8

    move-object/from16 v0, p0

    move-object/from16 v5, p6

    .line 1661
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, v6, v8

    sub-float v3, v6, v9

    .line 1662
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v9, v8, v18

    sub-float v1, v6, v9

    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v8

    sub-float v2, v7, v0

    mul-float v10, v8, v20

    sub-float v3, v6, v10

    mul-float v0, v8, v17

    sub-float v4, v7, v0

    move-object/from16 v0, p0

    .line 1663
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, v6, v9

    add-float v3, v6, v10

    .line 1664
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_3

    :pswitch_c
    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v1, v8

    .line 1655
    invoke-virtual {v0, v6, v7, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v1, v6, v8

    mul-float v9, v8, v20

    sub-float v3, v6, v9

    move/from16 v4, p3

    move v2, v7

    .line 1656
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, v6, v9

    add-float v3, v6, v8

    move-object/from16 v0, p0

    move/from16 v2, p3

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v2

    sub-float v2, v7, v8

    sub-float v4, v7, v9

    move/from16 v3, p2

    move v1, v6

    .line 1657
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, v7, v9

    add-float v4, v7, v8

    move/from16 v1, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1658
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v2, v8, v13

    invoke-virtual {v0, v1, v7, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1738
    :cond_1
    :goto_3
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static drawTrefoil(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .locals 7

    .line 1742
    new-instance v1, Landroid/graphics/RectF;

    sub-float v0, p1, p3

    sub-float v2, p2, p3

    add-float v3, p1, p3

    add-float v4, p2, p3

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v0, 0x0

    move v6, v0

    :goto_0
    const/4 v0, 0x3

    if-ge v6, v0, :cond_0

    mul-int/lit8 v0, v6, 0x78

    add-int/lit16 v0, v0, -0x96

    int-to-float v2, v0

    const/high16 v3, 0x42700000    # 60.0f

    const/4 v4, 0x1

    move-object v0, p0

    move-object v5, p4

    .line 1743
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    move-object v0, p0

    move-object v5, p4

    .line 1744
    invoke-virtual {v5}, Landroid/graphics/Paint;->getColor()I

    move-result p0

    const p4, 0xffffff

    and-int/2addr p0, p4

    const/high16 p4, -0x1000000

    or-int/2addr p0, p4

    .line 1745
    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p3, p0

    .line 1746
    invoke-virtual {v0, p1, p2, p3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method
