.class final Lru/stalker/hub/HubActivity$Radar;
.super Landroid/view/View;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Radar"
.end annotation


# instance fields
.field private accent:I

.field private final p:Landroid/graphics/Paint;

.field private sweep:F

.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V
    .locals 0

    .line 1697
    iput-object p1, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    .line 1698
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1693
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    const p2, -0x7300c6

    .line 1694
    iput p2, p0, Lru/stalker/hub/HubActivity$Radar;->accent:I

    .line 1699
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 1706
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Radar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Radar;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v6, v0, v1

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v2, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    .line 1707
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1708
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1709
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    const v4, -0xf5edf6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1710
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1711
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1712
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1713
    iget-object v2, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    iget v4, p0, Lru/stalker/hub/HubActivity$Radar;->accent:I

    const v11, 0xffffff

    and-int/2addr v4, v11

    const/high16 v7, 0x66000000

    or-int/2addr v4, v7

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    const/4 v2, 0x3

    if-gt v5, v2, :cond_0

    int-to-float v2, v5

    mul-float/2addr v2, v0

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v2, v4

    .line 1714
    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    sub-float v5, v3, v0

    add-float v7, v3, v0

    .line 1715
    iget-object v9, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    move v8, v6

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v2, v4

    move p1, v6

    sub-float v4, p1, v0

    add-float v6, p1, v0

    .line 1716
    iget-object v7, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1717
    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1718
    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/SweepGradient;

    iget v6, p0, Lru/stalker/hub/HubActivity$Radar;->accent:I

    and-int/2addr v6, v11

    const/high16 v7, -0x78000000

    or-int/2addr v6, v7

    const/4 v7, 0x0

    filled-new-array {v7, v6}, [I

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [F

    fill-array-data v7, :array_0

    invoke-direct {v5, v3, p1, v6, v7}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1719
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 1720
    iget v4, p0, Lru/stalker/hub/HubActivity$Radar;->sweep:F

    invoke-virtual {v2, v4, v3, p1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1721
    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, p1, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1722
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 1723
    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1724
    iget-object v4, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    iget v5, p0, Lru/stalker/hub/HubActivity$Radar;->accent:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v0

    add-float/2addr v4, v3

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v0

    sub-float v6, p1, v5

    .line 1725
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v7, 0x40200000    # 2.5f

    invoke-static {v5, v7}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v0

    sub-float v4, v3, v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v0

    sub-float v6, p1, v5

    .line 1726
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v5, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v0

    add-float/2addr v4, v3

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v0

    add-float v6, p1, v5

    .line 1727
    iget-object v5, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v5, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    const v4, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, v4

    add-float v6, p1, v0

    .line 1728
    iget-object p1, p0, Lru/stalker/hub/HubActivity$Radar;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {p1, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lru/stalker/hub/HubActivity$Radar;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v6, p1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1729
    iget p1, p0, Lru/stalker/hub/HubActivity$Radar;->sweep:F

    const v0, 0x4019999a    # 2.4f

    add-float/2addr p1, v0

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    iput p1, p0, Lru/stalker/hub/HubActivity$Radar;->sweep:F

    const-wide/16 v0, 0x28

    .line 1730
    invoke-virtual {p0, v0, v1}, Lru/stalker/hub/HubActivity$Radar;->postInvalidateDelayed(J)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method setAccent(I)V
    .locals 0

    .line 1702
    iput p1, p0, Lru/stalker/hub/HubActivity$Radar;->accent:I

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Radar;->invalidate()V

    return-void
.end method
