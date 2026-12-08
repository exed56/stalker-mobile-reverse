.class final Lru/stalker/hub/HubActivity$Tile;
.super Landroid/widget/FrameLayout;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Tile"
.end annotation


# instance fields
.field private final badge:Lru/stalker/hub/PromoBadge;

.field private final frame:Landroid/view/View;

.field private final live:Landroid/widget/TextView;

.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;Lru/stalker/hub/HubActivity$Game;)V
    .locals 8

    .line 1525
    iput-object p1, p0, Lru/stalker/hub/HubActivity$Tile;->this$0:Lru/stalker/hub/HubActivity;

    .line 1526
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1527
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1528
    iget v1, p3, Lru/stalker/hub/HubActivity$Game;->tile:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1529
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1530
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1531
    invoke-static {p1, v2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x1

    .line 1532
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 1533
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1534
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$smmatch()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lru/stalker/hub/HubActivity$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1535
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v4, 0x11000000

    const/high16 v5, -0x50000000

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v0, v1, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1536
    invoke-static {p1, v2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1537
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1538
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1539
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$smmatch()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lru/stalker/hub/HubActivity$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, -0xd111e

    .line 1540
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p1, v4, v0, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mtext(Lru/stalker/hub/HubActivity;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1541
    invoke-virtual {p3}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p3, Lru/stalker/hub/HubActivity$Game;->title:Ljava/lang/String;

    invoke-static {p1, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mgammaText(Lru/stalker/hub/HubActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p3, Lru/stalker/hub/HubActivity$Game;->title:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x3d75c28f    # 0.06f

    .line 1542
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v1, 0x2

    .line 1545
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1546
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1547
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v1, 0x3f6b851f    # 0.92f

    const/4 v3, 0x0

    .line 1548
    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1549
    iget-object v1, p3, Lru/stalker/hub/HubActivity$Game;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0xe

    const/4 v5, 0x0

    if-le v1, v4, :cond_1

    iget-object p3, p3, Lru/stalker/hub/HubActivity$Game;->title:Ljava/lang/String;

    const/16 v1, 0x20

    invoke-virtual {p3, v1}, Ljava/lang/String;->indexOf(I)I

    move-result p3

    if-lez p3, :cond_1

    const/high16 p3, 0x41800000    # 16.0f

    .line 1550
    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetdensity(Lru/stalker/hub/HubActivity;)F

    move-result v1

    mul-float/2addr v1, p3

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetk(Lru/stalker/hub/HubActivity;)F

    move-result p3

    mul-float/2addr v1, p3

    invoke-virtual {v0, v5, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1
    const/high16 p3, 0x40800000    # 4.0f

    .line 1551
    invoke-static {p1, p3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 v1, -0x1000000

    invoke-virtual {v0, p3, v3, v3, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1552
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/16 v6, 0x51

    const/4 v7, -0x2

    invoke-direct {p3, v4, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v4, 0x40a00000    # 5.0f

    .line 1553
    invoke-static {p1, v4}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    iput v4, p3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v4, p3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v4, 0x41100000    # 9.0f

    .line 1554
    invoke-static {p1, v4}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v6

    iput v6, p3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1555
    invoke-virtual {p0, v0, p3}, Lru/stalker/hub/HubActivity$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const p3, -0x170a20

    .line 1556
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-static {p1, v2, p3, v0}, Lru/stalker/hub/HubActivity;->-$$Nest$mtext(Lru/stalker/hub/HubActivity;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lru/stalker/hub/HubActivity$Tile;->live:Landroid/widget/TextView;

    const/high16 v0, 0x40400000    # 3.0f

    .line 1557
    invoke-static {p1, v0}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p3, v2, v3, v3, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/16 v1, 0x8

    .line 1558
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1559
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800033

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1560
    invoke-static {p1, v4}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {p1, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    invoke-virtual {v1, v2, v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1561
    invoke-virtual {p0, p3, v1}, Lru/stalker/hub/HubActivity$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1562
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/hub/HubActivity$Tile;->frame:Landroid/view/View;

    .line 1563
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$smmatch()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p3, v1}, Lru/stalker/hub/HubActivity$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1564
    new-instance p3, Lru/stalker/hub/PromoBadge;

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetdensity(Lru/stalker/hub/HubActivity;)F

    move-result v1

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetk(Lru/stalker/hub/HubActivity;)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-direct {p3, p2, v1}, Lru/stalker/hub/PromoBadge;-><init>(Landroid/content/Context;F)V

    iput-object p3, p0, Lru/stalker/hub/HubActivity$Tile;->badge:Lru/stalker/hub/PromoBadge;

    .line 1565
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800035

    invoke-direct {p2, v7, v7, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 1566
    invoke-static {p1, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v1

    invoke-static {p1, v0}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p1

    invoke-virtual {p2, v5, v1, p1, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1567
    invoke-virtual {p0, p3, p2}, Lru/stalker/hub/HubActivity$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method setBadge(Lorg/json/JSONObject;I)V
    .locals 1

    .line 1572
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Tile;->badge:Lru/stalker/hub/PromoBadge;

    invoke-static {v0, p1, p2}, Lru/stalker/hub/HubActivity;->-$$Nest$smshowBadge(Lru/stalker/hub/PromoBadge;Lorg/json/JSONObject;I)V

    return-void
.end method

.method setPlaying(I)V
    .locals 3

    if-gez p1, :cond_0

    .line 1576
    iget-object p1, p0, Lru/stalker/hub/HubActivity$Tile;->live:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 1577
    :cond_0
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Tile;->live:Landroid/widget/TextView;

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->-$$Nest$smgroup(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u25cf  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0412 \u0418\u0413\u0420\u0415"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1578
    iget-object p1, p0, Lru/stalker/hub/HubActivity$Tile;->live:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method setSelected(ZI)V
    .locals 4

    .line 1582
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1583
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Tile;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1584
    iget-object v1, p0, Lru/stalker/hub/HubActivity$Tile;->this$0:Lru/stalker/hub/HubActivity;

    if-eqz p1, :cond_0

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v1, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v1

    const/4 v3, 0x2

    goto :goto_0

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v1

    const/4 v3, 0x1

    :goto_0
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const p2, 0x44ffffff    # 2047.9999f

    :goto_1
    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    if-eqz p1, :cond_2

    const/4 p2, 0x0

    goto :goto_2

    :cond_2
    const/high16 p2, 0x55000000

    .line 1585
    :goto_2
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1586
    iget-object p2, p0, Lru/stalker/hub/HubActivity$Tile;->frame:Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x0

    if-eqz p1, :cond_3

    .line 1587
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Tile;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0, v2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v0

    int-to-float v0, v0

    goto :goto_3

    :cond_3
    move v0, p2

    :goto_3
    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity$Tile;->setElevation(F)V

    .line 1588
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$Tile;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lru/stalker/hub/HubActivity$Tile;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p1

    neg-int p1, p1

    int-to-float p2, p1

    :cond_4
    invoke-virtual {v0, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xa0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
