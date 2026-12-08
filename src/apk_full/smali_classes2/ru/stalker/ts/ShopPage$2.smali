.class Lru/stalker/ts/ShopPage$2;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/ts/ShopMini$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/ShopPage;->miniHost()Lru/stalker/ts/ShopMini$Host;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/ts/ShopPage;)V
    .locals 0

    .line 596
    iput-object p1, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public drawItem(Landroid/graphics/Canvas;Lru/stalker/ts/ShopPage$Item;Landroid/graphics/RectF;)V
    .locals 10

    .line 605
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    iget v3, p3, Landroid/graphics/RectF;->left:F

    iget v4, p3, Landroid/graphics/RectF;->top:F

    iget v5, p3, Landroid/graphics/RectF;->right:F

    iget v6, p3, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p3

    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v7, p3, v1

    const/high16 v8, 0x40400000    # 3.0f

    const/4 v9, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v9}, Lru/stalker/ts/ShopPage;->-$$Nest$mdrawItem(Lru/stalker/ts/ShopPage;Landroid/graphics/Canvas;Lru/stalker/ts/ShopPage$Item;FFFFFFZ)V

    return-void
.end method

.method public hit()Ljava/lang/String;
    .locals 1

    .line 601
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethitSection(Lru/stalker/ts/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/ts/ShopPage$Item;
    .locals 1

    .line 598
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/ts/ShopPage$Item;

    return-object p1
.end method

.method public kits()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 599
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetkits(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public offerItem(Lru/stalker/ts/ShopHome$Offer;)Lru/stalker/ts/ShopPage$Item;
    .locals 1

    .line 603
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/ts/ShopPage;->-$$Nest$mofferItem(Lru/stalker/ts/ShopPage;Lru/stalker/ts/ShopHome$Offer;)Lru/stalker/ts/ShopPage$Item;

    move-result-object p1

    return-object p1
.end method

.method public popular()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 600
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpopular(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public priced()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 597
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetshown(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ready()Z
    .locals 1

    .line 602
    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/ShopPage$2;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetshown(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
