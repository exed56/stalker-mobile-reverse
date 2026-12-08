.class final Lru/stalker/anomaly/ModsPage$Aspect;
.super Landroid/widget/FrameLayout;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Aspect"
.end annotation


# instance fields
.field private final ratio:F


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .locals 0

    .line 1598
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1599
    iput p2, p0, Lru/stalker/anomaly/ModsPage$Aspect;->ratio:F

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 1603
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    .line 1604
    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    int-to-float p1, p1

    iget v1, p0, Lru/stalker/anomaly/ModsPage$Aspect;->ratio:F

    mul-float/2addr p1, v1

    .line 1605
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 1604
    invoke-super {p0, v0, p1}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method
