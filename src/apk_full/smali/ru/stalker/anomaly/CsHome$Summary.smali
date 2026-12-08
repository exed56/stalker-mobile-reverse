.class final Lru/stalker/anomaly/CsHome$Summary;
.super Landroid/widget/LinearLayout;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Summary"
.end annotation


# instance fields
.field final links:Landroid/widget/LinearLayout;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final rows:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 11

    .line 461
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 455
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$Summary;->p:Landroid/graphics/Paint;

    .line 456
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$Summary;->r:Landroid/graphics/RectF;

    .line 462
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CsHome$Summary;->setOrientation(I)V

    const/4 v0, 0x0

    .line 463
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CsHome$Summary;->setWillNotDraw(Z)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 464
    invoke-static {p1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    .line 465
    invoke-static {p1, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p1, v4}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {p0, v2, v3, v2, v4}, Lru/stalker/anomaly/CsHome$Summary;->setPadding(IIII)V

    .line 466
    sget-object v9, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    const v10, 0x3ec28f5c    # 0.38f

    const-string v6, "\u0421\u0412\u041e\u0414\u041a\u0410"

    const/high16 v7, 0x41280000    # 10.5f

    const v8, -0x4335a

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    .line 467
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CsHome$Summary;->addView(Landroid/view/View;)V

    .line 468
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$Summary;->rows:Landroid/widget/LinearLayout;

    .line 469
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 470
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 471
    invoke-static {v5, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 472
    invoke-virtual {p0, p1, v1}, Lru/stalker/anomaly/CsHome$Summary;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 473
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$Summary;->links:Landroid/widget/LinearLayout;

    .line 474
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 475
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {v5, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 476
    invoke-static {v5, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 477
    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/CsHome$Summary;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic lambda$link$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 485
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method link(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 6

    .line 481
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 482
    sget-object v4, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    const v5, 0x3df5c28f    # 0.12f

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x4335a

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x10

    .line 483
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x1

    .line 484
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 485
    new-instance v0, Lru/stalker/anomaly/CsHome$Summary$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lru/stalker/anomaly/CsHome$Summary$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 486
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p2, v2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 487
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$Summary;->links:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 512
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v0

    .line 513
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$Summary;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 514
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$Summary;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/CsHome$Summary;->p:Landroid/graphics/Paint;

    invoke-static {p1, v1, v0, v4, v2}, Lru/stalker/anomaly/CsHome;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 515
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$Summary;->links:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    sub-float v5, v1, v2

    .line 516
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$Summary;->p:Landroid/graphics/Paint;

    const v2, 0x55df8840

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 517
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    sub-float v6, v1, v2

    add-float v7, v5, v0

    iget-object v8, p0, Lru/stalker/anomaly/CsHome$Summary;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 518
    invoke-super {p0, v3}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method setRows([[Ljava/lang/String;)V
    .locals 13

    .line 492
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$Summary;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 493
    iget-object v1, p0, Lru/stalker/anomaly/CsHome$Summary;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 494
    array-length v6, p1

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_1

    aget-object v9, p1, v8

    .line 495
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 496
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 497
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 498
    aget-object v1, v9, v7

    sget-object v4, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    const v5, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x41180000    # 9.5f

    const v3, -0x6c564b

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    .line 499
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42980000    # 76.0f

    invoke-static {v0, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v12, -0x2

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    array-length v1, v9

    const/4 v2, 0x2

    if-le v1, v2, :cond_0

    aget-object v1, v9, v2

    invoke-static {v1, v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    long-to-int v1, v1

    goto :goto_1

    :cond_0
    const v1, -0xd1708

    :goto_1
    move v3, v1

    const/4 v11, 0x1

    .line 501
    aget-object v1, v9, v11

    sget-object v4, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    .line 502
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 503
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 504
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-static {v0, v2}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 506
    iget-object v2, p0, Lru/stalker/anomaly/CsHome$Summary;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
