.class final Lru/stalker/anomaly/SocialPage$Side;
.super Ljava/lang/Object;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Side"
.end annotation


# instance fields
.field final box:Landroid/widget/FrameLayout;

.field final col:Landroid/widget/LinearLayout;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 10461
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$Side;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10458
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialPage$Side;->box:Landroid/widget/FrameLayout;

    .line 10459
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SocialPage$Side;->col:Landroid/widget/LinearLayout;

    .line 10462
    new-instance v2, Lru/stalker/anomaly/SocialPage$HeroBg;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p2}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    :goto_0
    invoke-direct {v2, p1, p2}, Lru/stalker/anomaly/SocialPage$HeroBg;-><init>(Lru/stalker/anomaly/SocialPage;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    .line 10463
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x50

    .line 10464
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 10465
    invoke-static {p1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p1, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    invoke-static {p1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    invoke-static {p1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 10466
    sget-object v2, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p3, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const/high16 v2, 0x41180000    # 9.5f

    const v3, -0x1776c4

    invoke-static {p1, p3, v2, v3, p2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtext(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    const v2, 0x3e4ccccd    # 0.2f

    .line 10467
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 10468
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 10469
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 10470
    invoke-static {p1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p1, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    const/high16 v7, -0x10000000

    invoke-virtual {p3, v3, v6, v5, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 10471
    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 10472
    sget-object p3, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p4, p3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const/high16 p4, 0x41980000    # 19.0f

    const v3, -0x1c2c14

    invoke-static {p1, p3, p4, v3, p2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtext(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const p3, 0x3d4ccccd    # 0.05f

    .line 10473
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 p3, 0x40c00000    # 6.0f

    .line 10474
    invoke-static {p1, p3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p3

    int-to-float p3, p3

    invoke-static {p1, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p2, p3, v6, p4, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/high16 p3, 0x41500000    # 13.0f

    .line 10475
    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mfitLine(Lru/stalker/anomaly/SocialPage;Landroid/widget/TextView;F)Landroid/widget/TextView;

    .line 10476
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 v3, -0x2

    invoke-direct {p3, p4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40000000    # 2.0f

    .line 10477
    invoke-static {p1, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    iput v5, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 10478
    invoke-virtual {v1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p5, :cond_1

    .line 10479
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    const p2, -0x272f48

    const/4 p3, 0x0

    const/high16 v5, 0x41300000    # 11.0f

    .line 10480
    invoke-static {p1, p5, v5, p2, p3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mtext(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 10481
    invoke-static {p1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p3

    int-to-float p3, p3

    invoke-static {p1, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p5

    int-to-float p5, p5

    invoke-virtual {p2, p3, v6, p5, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/4 p3, 0x4

    .line 10482
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 10483
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 10484
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p5, 0x40400000    # 3.0f

    .line 10485
    invoke-static {p1, p5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p1

    iput p1, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 10486
    invoke-virtual {v1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 10488
    :cond_1
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, p4, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method add(Landroid/view/View;II)V
    .locals 2

    .line 10493
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-lez p2, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$Side;->this$0:Lru/stalker/anomaly/SocialPage;

    int-to-float p2, p2

    invoke-static {v1, p2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, -0x2

    :goto_0
    const/4 v1, -0x1

    invoke-direct {v0, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 10494
    iget-object p2, p0, Lru/stalker/anomaly/SocialPage$Side;->this$0:Lru/stalker/anomaly/SocialPage;

    int-to-float p3, p3

    invoke-static {p2, p3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result p2

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 10495
    iget-object p2, p0, Lru/stalker/anomaly/SocialPage$Side;->col:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
