.class final Lru/stalker/anomaly/MercPanel$Tiles;
.super Landroid/view/ViewGroup;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Tiles"
.end annotation


# instance fields
.field final cellH:I

.field final gap:I

.field final minCell:I

.field final synthetic this$0:Lru/stalker/anomaly/MercPanel;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;)V
    .locals 0

    .line 885
    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$Tiles;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 883
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result p2

    iput p2, p0, Lru/stalker/anomaly/MercPanel$Tiles;->gap:I

    const/high16 p2, 0x429c0000    # 78.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result p2

    iput p2, p0, Lru/stalker/anomaly/MercPanel$Tiles;->cellH:I

    const/high16 p2, 0x432a0000    # 170.0f

    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel$Tiles;->minCell:I

    return-void
.end method

.method private cols(I)I
    .locals 2

    .line 887
    iget v0, p0, Lru/stalker/anomaly/MercPanel$Tiles;->gap:I

    add-int/2addr p1, v0

    iget v1, p0, Lru/stalker/anomaly/MercPanel$Tiles;->minCell:I

    add-int/2addr v1, v0

    div-int/2addr p1, v1

    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 3

    sub-int/2addr p4, p2

    .line 898
    invoke-direct {p0, p4}, Lru/stalker/anomaly/MercPanel$Tiles;->cols(I)I

    move-result p1

    iget p2, p0, Lru/stalker/anomaly/MercPanel$Tiles;->gap:I

    add-int/lit8 p3, p1, -0x1

    mul-int/2addr p2, p3

    sub-int/2addr p4, p2

    div-int/2addr p4, p1

    const/4 p2, 0x0

    .line 899
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$Tiles;->getChildCount()I

    move-result p3

    if-ge p2, p3, :cond_0

    .line 900
    rem-int p3, p2, p1

    iget p5, p0, Lru/stalker/anomaly/MercPanel$Tiles;->gap:I

    add-int v0, p4, p5

    mul-int/2addr p3, v0

    div-int v0, p2, p1

    iget v1, p0, Lru/stalker/anomaly/MercPanel$Tiles;->cellH:I

    add-int/2addr v1, p5

    mul-int/2addr v0, v1

    .line 901
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/MercPanel$Tiles;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    add-int v1, p3, p4

    iget v2, p0, Lru/stalker/anomaly/MercPanel$Tiles;->cellH:I

    add-int/2addr v2, v0

    invoke-virtual {p5, p3, v0, v1, v2}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    .line 890
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel$Tiles;->cols(I)I

    move-result p2

    iget v0, p0, Lru/stalker/anomaly/MercPanel$Tiles;->gap:I

    add-int/lit8 v1, p2, -0x1

    mul-int/2addr v0, v1

    sub-int v0, p1, v0

    div-int/2addr v0, p2

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$Tiles;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    .line 892
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/MercPanel$Tiles;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    iget v7, p0, Lru/stalker/anomaly/MercPanel$Tiles;->cellH:I

    invoke-static {v7, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    invoke-virtual {v4, v6, v5}, Landroid/view/View;->measure(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v1, p2

    add-int/lit8 v1, v1, -0x1

    .line 893
    div-int/2addr v1, p2

    if-nez v1, :cond_1

    goto :goto_1

    .line 894
    :cond_1
    iget p2, p0, Lru/stalker/anomaly/MercPanel$Tiles;->cellH:I

    mul-int/2addr p2, v1

    add-int/lit8 v1, v1, -0x1

    iget v0, p0, Lru/stalker/anomaly/MercPanel$Tiles;->gap:I

    mul-int/2addr v1, v0

    add-int v2, p2, v1

    :goto_1
    invoke-virtual {p0, p1, v2}, Lru/stalker/anomaly/MercPanel$Tiles;->setMeasuredDimension(II)V

    return-void
.end method
