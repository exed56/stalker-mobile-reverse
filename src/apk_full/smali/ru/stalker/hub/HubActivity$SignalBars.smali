.class final Lru/stalker/hub/HubActivity$SignalBars;
.super Landroid/view/View;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SignalBars"
.end annotation


# instance fields
.field private color:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V
    .locals 0

    .line 1354
    iput-object p1, p0, Lru/stalker/hub/HubActivity$SignalBars;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1351
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$SignalBars;->p:Landroid/graphics/Paint;

    const p1, -0x171b28

    .line 1352
    iput p1, p0, Lru/stalker/hub/HubActivity$SignalBars;->color:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1360
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$SignalBars;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$SignalBars;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v0

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v4, v2, v3

    sub-float/2addr v0, v4

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v0, v4

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v0

    .line 1361
    iget-object v5, p0, Lru/stalker/hub/HubActivity$SignalBars;->p:Landroid/graphics/Paint;

    iget v6, p0, Lru/stalker/hub/HubActivity$SignalBars;->color:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x4

    if-ge v5, v6, :cond_0

    int-to-float v6, v5

    add-float v7, v0, v2

    mul-float/2addr v7, v6

    const v8, 0x3f2e147b    # 0.68f

    mul-float/2addr v6, v8

    div-float/2addr v6, v3

    const v8, 0x3ea3d70a    # 0.32f

    add-float/2addr v6, v8

    mul-float/2addr v6, v1

    sub-float v6, v1, v6

    .line 1364
    new-instance v8, Landroid/graphics/RectF;

    add-float v9, v7, v0

    invoke-direct {v8, v7, v6, v9, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lru/stalker/hub/HubActivity$SignalBars;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method setColor(I)V
    .locals 0

    .line 1356
    iput p1, p0, Lru/stalker/hub/HubActivity$SignalBars;->color:I

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$SignalBars;->invalidate()V

    return-void
.end method
