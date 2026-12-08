.class final Lru/stalker/soc/DonateActivity$Crate;
.super Landroid/widget/FrameLayout;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/DonateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Crate"
.end annotation


# static fields
.field private static final H0:F = 1135.0f

.field private static final IN_B:F = 81.0f

.field private static final IN_L:F = 88.0f

.field private static final IN_R:F = 72.0f

.field private static final IN_T:F = 100.0f

.field private static final W0:F = 1100.0f

.field private static final XS:[F

.field private static final YS:[F


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final dst:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final pad:I

.field private final src:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    .line 615
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/soc/DonateActivity$Crate;->XS:[F

    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lru/stalker/soc/DonateActivity$Crate;->YS:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43160000    # 150.0f
        0x43a00000    # 320.0f
        0x44494000    # 805.0f
        0x446d8000    # 950.0f
        0x44898000    # 1100.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x43660000    # 230.0f
        0x44570000    # 860.0f
        0x448de000    # 1135.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 624
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 618
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/soc/DonateActivity$Crate;->p:Landroid/graphics/Paint;

    .line 619
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/DonateActivity$Crate;->src:Landroid/graphics/Rect;

    .line 620
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/DonateActivity$Crate;->dst:Landroid/graphics/RectF;

    .line 625
    iput p2, p0, Lru/stalker/soc/DonateActivity$Crate;->pad:I

    const p2, 0x7f010fc1

    .line 626
    invoke-static {p1, p2}, Lru/stalker/soc/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/soc/DonateActivity$Crate;->bmp:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 627
    invoke-virtual {p0, p1}, Lru/stalker/soc/DonateActivity$Crate;->setWillNotDraw(Z)V

    return-void
.end method

.method private static cuts([FFF)[F
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v3, v0

    move v4, v3

    move v2, v1

    :goto_0
    add-int/lit8 v5, v2, 0x1

    .line 655
    array-length v6, p0

    if-ge v5, v6, :cond_1

    .line 656
    rem-int/lit8 v6, v2, 0x2

    if-nez v6, :cond_0

    aget v6, p0, v5

    aget v2, p0, v2

    sub-float/2addr v6, v2

    add-float/2addr v3, v6

    goto :goto_1

    .line 657
    :cond_0
    aget v6, p0, v5

    aget v2, p0, v2

    sub-float/2addr v6, v2

    add-float/2addr v4, v6

    :goto_1
    move v2, v5

    goto :goto_0

    :cond_1
    mul-float/2addr v3, p2

    sub-float/2addr p1, v3

    .line 659
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 660
    array-length v0, p0

    new-array v0, v0, [F

    :goto_2
    add-int/lit8 v2, v1, 0x1

    .line 661
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 662
    aget v3, p0, v2

    aget v5, p0, v1

    sub-float/2addr v3, v5

    .line 663
    aget v5, v0, v1

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_2

    mul-float/2addr v3, p2

    goto :goto_3

    :cond_2
    mul-float/2addr v3, p1

    div-float/2addr v3, v4

    :goto_3
    add-float/2addr v5, v3

    aput v5, v0, v2

    move v1, v2

    goto :goto_2

    :cond_3
    return-object v0
.end method

.method private static scale(II)F
    .locals 1

    int-to-float p0, p0

    const v0, 0x44898000    # 1100.0f

    div-float/2addr p0, v0

    int-to-float p1, p1

    const v0, 0x448de000    # 1135.0f

    div-float/2addr p1, v0

    .line 631
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 669
    iget-object v0, p0, Lru/stalker/soc/DonateActivity$Crate;->bmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 670
    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Crate;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Crate;->getHeight()I

    move-result v1

    .line 671
    invoke-static {v0, v1}, Lru/stalker/soc/DonateActivity$Crate;->scale(II)F

    move-result v2

    iget-object v3, p0, Lru/stalker/soc/DonateActivity$Crate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x44898000    # 1100.0f

    div-float/2addr v3, v4

    iget-object v4, p0, Lru/stalker/soc/DonateActivity$Crate;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x448de000    # 1135.0f

    div-float/2addr v4, v5

    .line 672
    sget-object v5, Lru/stalker/soc/DonateActivity$Crate;->XS:[F

    int-to-float v0, v0

    invoke-static {v5, v0, v2}, Lru/stalker/soc/DonateActivity$Crate;->cuts([FFF)[F

    move-result-object v0

    sget-object v5, Lru/stalker/soc/DonateActivity$Crate;->YS:[F

    int-to-float v1, v1

    invoke-static {v5, v1, v2}, Lru/stalker/soc/DonateActivity$Crate;->cuts([FFF)[F

    move-result-object v1

    const/4 v2, 0x0

    move v5, v2

    :goto_0
    add-int/lit8 v6, v5, 0x1

    .line 673
    sget-object v7, Lru/stalker/soc/DonateActivity$Crate;->YS:[F

    array-length v7, v7

    if-ge v6, v7, :cond_2

    move v7, v2

    :goto_1
    add-int/lit8 v8, v7, 0x1

    .line 674
    sget-object v9, Lru/stalker/soc/DonateActivity$Crate;->XS:[F

    array-length v10, v9

    if-ge v8, v10, :cond_1

    .line 675
    iget-object v10, p0, Lru/stalker/soc/DonateActivity$Crate;->src:Landroid/graphics/Rect;

    aget v11, v9, v7

    mul-float/2addr v11, v3

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    sget-object v12, Lru/stalker/soc/DonateActivity$Crate;->YS:[F

    aget v13, v12, v5

    mul-float/2addr v13, v4

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    aget v9, v9, v8

    mul-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    aget v12, v12, v6

    mul-float/2addr v12, v4

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v10, v11, v13, v9, v12}, Landroid/graphics/Rect;->set(IIII)V

    .line 676
    iget-object v9, p0, Lru/stalker/soc/DonateActivity$Crate;->dst:Landroid/graphics/RectF;

    aget v7, v0, v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    int-to-float v7, v7

    aget v10, v1, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    int-to-float v10, v10

    aget v11, v0, v8

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    int-to-float v11, v11

    aget v12, v1, v6

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v9, v7, v10, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 677
    iget-object v7, p0, Lru/stalker/soc/DonateActivity$Crate;->bmp:Landroid/graphics/Bitmap;

    iget-object v9, p0, Lru/stalker/soc/DonateActivity$Crate;->src:Landroid/graphics/Rect;

    iget-object v10, p0, Lru/stalker/soc/DonateActivity$Crate;->dst:Landroid/graphics/RectF;

    iget-object v11, p0, Lru/stalker/soc/DonateActivity$Crate;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v9, v10, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move v7, v8

    goto :goto_1

    :cond_1
    move v5, v6

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 644
    invoke-static {p4, p5}, Lru/stalker/soc/DonateActivity$Crate;->scale(II)F

    move-result p1

    const/high16 p2, 0x42b00000    # 88.0f

    mul-float/2addr p2, p1

    .line 645
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iget p3, p0, Lru/stalker/soc/DonateActivity$Crate;->pad:I

    add-int/2addr p2, p3

    const/high16 p3, 0x42c80000    # 100.0f

    mul-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget p3, p0, Lru/stalker/soc/DonateActivity$Crate;->pad:I

    add-int/2addr p1, p3

    const/4 p3, 0x0

    .line 646
    :goto_0
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Crate;->getChildCount()I

    move-result p4

    if-ge p3, p4, :cond_0

    .line 647
    invoke-virtual {p0, p3}, Lru/stalker/soc/DonateActivity$Crate;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    .line 648
    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p5, p2

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p4, p2, p1, p5, v0}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 634
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 635
    invoke-virtual {p0, p1, p2}, Lru/stalker/soc/DonateActivity$Crate;->setMeasuredDimension(II)V

    .line 636
    invoke-static {p1, p2}, Lru/stalker/soc/DonateActivity$Crate;->scale(II)F

    move-result v0

    const/high16 v1, 0x43200000    # 160.0f

    mul-float/2addr v1, v0

    .line 637
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr p1, v1

    iget v1, p0, Lru/stalker/soc/DonateActivity$Crate;->pad:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr p1, v1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/high16 v2, 0x43350000    # 181.0f

    mul-float/2addr v0, v2

    .line 638
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr p2, v0

    iget v0, p0, Lru/stalker/soc/DonateActivity$Crate;->pad:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 639
    :goto_0
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Crate;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 640
    invoke-virtual {p0, v1}, Lru/stalker/soc/DonateActivity$Crate;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v0, v3, v2}, Landroid/view/View;->measure(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
