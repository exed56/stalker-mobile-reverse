.class final Lru/stalker/anomaly/ControlsPanel$AspectFrame;
.super Landroid/widget/FrameLayout;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ControlsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AspectFrame"
.end annotation


# instance fields
.field private final aspect:F


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .locals 0

    .line 717
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lru/stalker/anomaly/ControlsPanel$AspectFrame;->aspect:F

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 719
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float v0, p1

    iget v1, p0, Lru/stalker/anomaly/ControlsPanel$AspectFrame;->aspect:F

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 720
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    if-le v0, v1, :cond_0

    .line 721
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    int-to-float p1, v0

    .line 722
    iget p2, p0, Lru/stalker/anomaly/ControlsPanel$AspectFrame;->aspect:F

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :cond_0
    const/high16 p2, 0x40000000    # 2.0f

    .line 724
    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method
