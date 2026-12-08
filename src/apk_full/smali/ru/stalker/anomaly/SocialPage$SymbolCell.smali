.class final Lru/stalker/anomaly/SocialPage$SymbolCell;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SymbolCell"
.end annotation


# instance fields
.field final idx:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field sel:Z

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;I)V
    .locals 1

    .line 10091
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    .line 10092
    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10088
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    .line 10089
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->r:Landroid/graphics/RectF;

    .line 10093
    iput p2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->idx:I

    const/4 p1, 0x1

    .line 10094
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SocialPage$SymbolCell;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 10098
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$SymbolCell;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$SymbolCell;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 10099
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v6, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v0, v6

    iget-object v7, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v1, v4

    invoke-virtual {v2, v3, v5, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 10100
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    iget-boolean v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->sel:Z

    if-eqz v3, :cond_0

    const v3, -0xd6e2ed

    goto :goto_0

    :cond_0
    const v3, -0xedeef0

    :goto_0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 10101
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 10102
    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->sel:Z

    if-eqz v2, :cond_1

    .line 10103
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10104
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    const v5, 0x3fcccccd    # 1.6f

    invoke-static {v3, v5}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 10105
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    const v3, -0x1776c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 10106
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v5, v4}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 10107
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10109
    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    .line 10110
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    sub-float v5, v0, v2

    div-float/2addr v1, v4

    sub-float v4, v1, v2

    add-float/2addr v0, v2

    add-float/2addr v1, v2

    invoke-virtual {v3, v5, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 10111
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 10112
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->idx:I

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialArt;->symbol(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->r:Landroid/graphics/RectF;

    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->sel:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetedColor(Lru/stalker/anomaly/SocialPage;)I

    move-result v2

    invoke-static {v2}, Lru/stalker/anomaly/SocialArt;->clanColor(I)I

    move-result v2

    goto :goto_1

    :cond_2
    const v2, -0x70758a

    :goto_1
    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$SymbolCell;->p:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1, v2, v3}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    return-void
.end method
