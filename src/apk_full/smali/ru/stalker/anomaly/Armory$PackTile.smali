.class final Lru/stalker/anomaly/Armory$PackTile;
.super Landroid/view/View;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PackTile"
.end annotation


# instance fields
.field private final art:Landroid/graphics/Bitmap;

.field private final badge:Ljava/lang/String;

.field private final hot:Z

.field private final pk:[I

.field private final sel:Z

.field final synthetic this$0:Lru/stalker/anomaly/Armory;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/content/Context;[IILjava/lang/String;ZZ)V
    .locals 1

    .line 1687
    iput-object p1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    .line 1688
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1685
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    .line 1689
    iput-object p3, p0, Lru/stalker/anomaly/Armory$PackTile;->pk:[I

    .line 1690
    iput-object p5, p0, Lru/stalker/anomaly/Armory$PackTile;->badge:Ljava/lang/String;

    .line 1691
    iput-boolean p6, p0, Lru/stalker/anomaly/Armory$PackTile;->sel:Z

    .line 1692
    iput-boolean p7, p0, Lru/stalker/anomaly/Armory$PackTile;->hot:Z

    const/4 p1, 0x4

    .line 1693
    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "sh_pack"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/Armory$PackTile;->art:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 1697
    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$PackTile;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/Armory$PackTile;->getHeight()I

    move-result v1

    .line 1698
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 1699
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v7, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v8, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v8

    sub-int v8, v0, v8

    int-to-float v8, v8

    iget-object v9, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v9, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v9

    sub-int/2addr v1, v9

    int-to-float v1, v1

    invoke-direct {v4, v5, v7, v8, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v1, 0xfffffff

    .line 1700
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1701
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v1, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v7, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v7, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1, v4, v1, v7, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1702
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1703
    iget-boolean v1, p0, Lru/stalker/anomaly/Armory$PackTile;->sel:Z

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v1, v7}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v1, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_0
    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1704
    iget-boolean v1, p0, Lru/stalker/anomaly/Armory$PackTile;->sel:Z

    if-eqz v1, :cond_1

    const v1, -0x1d76c0

    goto :goto_1

    :cond_1
    const v1, 0x24ffffff

    :goto_1
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1705
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v1, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v6, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v6, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, v4, v1, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1706
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1707
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->art:Landroid/graphics/Bitmap;

    const/high16 v4, 0x41400000    # 12.0f

    if-eqz v1, :cond_2

    .line 1708
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v1, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    int-to-float v1, v1

    .line 1709
    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->art:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    int-to-float v8, v0

    div-float/2addr v8, v7

    div-float v9, v1, v7

    sub-float v10, v8, v9

    iget-object v11, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v11, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v8, v9

    iget-object v9, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v9, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v1

    invoke-direct {v6, v10, v11, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v1}, Lru/stalker/anomaly/Armory;->-$$Nest$fgetpaint(Lru/stalker/anomaly/Armory;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v8, 0x0

    invoke-virtual {p1, v5, v8, v6, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1711
    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1712
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1713
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1714
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    const/16 v5, -0xe31

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1715
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->pk:[I

    const/4 v5, 0x0

    aget v1, v1, v5

    int-to-long v8, v1

    invoke-static {v8, v9}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u20bd"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    int-to-float v0, v0

    div-float/2addr v0, v7

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x428c0000    # 70.0f

    invoke-static {v5, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v8, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v5, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1716
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v5, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1717
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    const/16 v4, -0x5092

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1718
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->pk:[I

    aget v1, v1, v3

    int-to-long v4, v1

    invoke-static {v4, v5}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v0

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v8, 0x42ae0000    # 87.0f

    invoke-static {v5, v8}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v8, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v4, v5, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1719
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    iget-object v4, p0, Lru/stalker/anomaly/Armory$PackTile;->pk:[I

    aget v3, v4, v3

    int-to-long v3, v3

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v7

    sub-float v1, v0, v1

    iget-object v3, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v1, v3

    iget-object v3, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x42a60000    # 83.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v5, 0x40b00000    # 5.5f

    invoke-static {v4, v5}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {p1, v2, v1, v3, v4}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 1720
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    iget-object v3, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1721
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    iget-object v3, p0, Lru/stalker/anomaly/Armory$PackTile;->badge:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    .line 1722
    iget-boolean v3, p0, Lru/stalker/anomaly/Armory$PackTile;->hot:Z

    if-eqz v3, :cond_3

    const v3, -0x3dcde1

    goto :goto_2

    :cond_3
    const v3, -0x166cb4

    :goto_2
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1723
    new-instance v3, Landroid/graphics/RectF;

    div-float/2addr v1, v7

    sub-float v4, v0, v1

    add-float/2addr v1, v0

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v5, v6}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    invoke-direct {v3, v4, v6, v1, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v1, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v5, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    invoke-static {v5, v4}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1, v3, v1, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1724
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    iget-boolean v2, p0, Lru/stalker/anomaly/Armory$PackTile;->hot:Z

    if-eqz v2, :cond_4

    const/4 v2, -0x1

    goto :goto_3

    :cond_4
    const v2, -0xe2ebfb

    :goto_3
    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1725
    iget-object v1, p0, Lru/stalker/anomaly/Armory$PackTile;->badge:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/Armory$PackTile;->this$0:Lru/stalker/anomaly/Armory;

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/Armory;->-$$Nest$mU(Lru/stalker/anomaly/Armory;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/Armory$PackTile;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
