.class final Lru/stalker/anomaly/ControlsPanel$SwitchV;
.super Landroid/view/View;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ControlsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SwitchV"
.end annotation


# instance fields
.field listener:Lru/stalker/anomaly/ControlsPanel$BoolCb;

.field private on:Z

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 777
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 775
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    .line 776
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->r:Landroid/graphics/RectF;

    .line 777
    iput-boolean p2, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->setClickable(Z)V

    new-instance p1, Lru/stalker/anomaly/ControlsPanel$SwitchV$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ControlsPanel$SwitchV;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-anomaly-ControlsPanel$SwitchV(Landroid/view/View;)V
    .locals 0

    .line 777
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->toggle()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 784
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 785
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v2

    sub-float v5, v0, v4

    sub-float v6, v1, v4

    invoke-virtual {v3, v4, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 786
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 787
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    const v5, -0x267fc9

    if-eqz v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 788
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    iget-object v4, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 789
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 790
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 791
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    const v5, 0x52ece7da

    :goto_1
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 792
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 793
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 794
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    if-eqz v4, :cond_2

    const v4, -0xeaecf5

    goto :goto_2

    :cond_2
    const v4, -0x707586

    :goto_2
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v2, v3

    sub-float v2, v1, v2

    .line 796
    iget-boolean v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    if-eqz v3, :cond_3

    sub-float/2addr v0, v1

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    iget-object v3, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method toggle()V
    .locals 2

    .line 779
    iget-boolean v0, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    .line 780
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->invalidate()V

    .line 781
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->listener:Lru/stalker/anomaly/ControlsPanel$BoolCb;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lru/stalker/anomaly/ControlsPanel$SwitchV;->on:Z

    invoke-interface {v0, v1}, Lru/stalker/anomaly/ControlsPanel$BoolCb;->on(Z)V

    :cond_0
    return-void
.end method
