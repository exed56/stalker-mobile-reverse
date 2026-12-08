.class final Lru/stalker/anomaly/SocialPage$ColorDot;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ColorDot"
.end annotation


# instance fields
.field final idx:I

.field private final p:Landroid/graphics/Paint;

.field sel:Z

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;I)V
    .locals 1

    .line 10065
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->this$0:Lru/stalker/anomaly/SocialPage;

    .line 10066
    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10063
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    .line 10067
    iput p2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->idx:I

    .line 10068
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SocialPage$ColorDot;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 10072
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$ColorDot;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$ColorDot;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    .line 10073
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    iget v3, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->idx:I

    invoke-static {v3}, Lru/stalker/anomaly/SocialArt;->clanColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 10074
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$ColorDot;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$ColorDot;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-boolean v4, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->sel:Z

    if-eqz v4, :cond_0

    const v4, 0x3f3851ec    # 0.72f

    goto :goto_0

    :cond_0
    const v4, 0x3f5c28f6    # 0.86f

    :goto_0
    mul-float/2addr v4, v0

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 10075
    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->sel:Z

    if-eqz v2, :cond_1

    .line 10076
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10077
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v3, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 10078
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 10079
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$ColorDot;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$ColorDot;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 10080
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$ColorDot;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_1
    return-void
.end method
