.class final Lru/stalker/hub/HubActivity$PlayButton;
.super Landroid/view/View;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "PlayButton"
.end annotation


# instance fields
.field private accent:I

.field private down:Z

.field private final fill:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/hub/HubActivity;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V
    .locals 2

    .line 1483
    iput-object p1, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    .line 1484
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1479
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$PlayButton;->fill:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$PlayButton;->line:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    const v1, -0x7300c6

    .line 1480
    iput v1, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    const/4 v1, 0x0

    .line 1485
    invoke-virtual {p0, p2, v1}, Lru/stalker/hub/HubActivity$PlayButton;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1486
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1487
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1488
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1489
    invoke-virtual {p0, p2}, Lru/stalker/hub/HubActivity$PlayButton;->setClickable(Z)V

    .line 1490
    new-instance p1, Lru/stalker/hub/HubActivity$PlayButton$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/hub/HubActivity$PlayButton$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/HubActivity$PlayButton;)V

    invoke-virtual {p0, p1}, Lru/stalker/hub/HubActivity$PlayButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-hub-HubActivity$PlayButton(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1491
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 1492
    iput-boolean v0, p0, Lru/stalker/hub/HubActivity$PlayButton;->down:Z

    goto :goto_0

    :cond_0
    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 1493
    :cond_1
    iput-boolean p2, p0, Lru/stalker/hub/HubActivity$PlayButton;->down:Z

    .line 1494
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$PlayButton;->invalidate()V

    return p2
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 1503
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$PlayButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$PlayButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v2, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v5, v2

    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v2, v2

    .line 1504
    new-instance v11, Landroid/graphics/RectF;

    sub-float v3, v0, v5

    sub-float v7, v1, v5

    invoke-direct {v11, v5, v5, v3, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1505
    iget v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v3

    div-int/lit8 v3, v3, 0x5

    iget v4, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v4

    div-int/lit8 v4, v4, 0x5

    iget v6, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    div-int/lit8 v6, v6, 0x5

    const/16 v8, 0xeb

    invoke-static {v8, v3, v4, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    .line 1506
    iget-object v12, p0, Lru/stalker/hub/HubActivity$PlayButton;->fill:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v4, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    iget-boolean v6, p0, Lru/stalker/hub/HubActivity$PlayButton;->down:Z

    if-eqz v6, :cond_0

    const v6, 0x3f0ccccd    # 0.55f

    goto :goto_0

    :cond_0
    const v6, 0x3f333333    # 0.7f

    :goto_0
    invoke-static {v4, v9, v6}, Lru/stalker/hub/HubActivity;->-$$Nest$smblend(IIF)I

    move-result v8

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1507
    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1508
    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->line:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    const/4 v6, 0x2

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1509
    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->line:Landroid/graphics/Paint;

    iget v4, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1510
    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->line:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v4, v6}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v4

    int-to-float v4, v4

    iget v6, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v7, v7, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1511
    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v11, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1512
    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-static {v3, v4}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1513
    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    iget v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    const/4 v4, -0x1

    const v6, 0x3ee66666    # 0.45f

    invoke-static {v3, v4, v6}, Lru/stalker/hub/HubActivity;->-$$Nest$smblend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1514
    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->this$0:Lru/stalker/hub/HubActivity;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    invoke-virtual {v2, v3, v7, v7, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    div-float/2addr v0, v5

    div-float/2addr v1, v5

    .line 1515
    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    iget-object v3, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    add-float/2addr v2, v3

    div-float/2addr v2, v5

    sub-float/2addr v1, v2

    iget-object v2, p0, Lru/stalker/hub/HubActivity$PlayButton;->txt:Landroid/graphics/Paint;

    const-string v3, "\u0418\u0413\u0420\u0410\u0422\u042c  \u203a"

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method setAccent(I)V
    .locals 0

    .line 1499
    iput p1, p0, Lru/stalker/hub/HubActivity$PlayButton;->accent:I

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity$PlayButton;->invalidate()V

    return-void
.end method
