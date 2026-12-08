.class Lru/stalker/cs/ShopPage$2;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/cs/ShopMini$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/ShopPage;->miniHost()Lru/stalker/cs/ShopMini$Host;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/cs/ShopPage;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public drawItem(Landroid/graphics/Canvas;Lru/stalker/cs/ShopPage$Item;Landroid/graphics/RectF;)V
    .locals 10

    .line 541
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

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

    invoke-static/range {v0 .. v9}, Lru/stalker/cs/ShopPage;->-$$Nest$mdrawItem(Lru/stalker/cs/ShopPage;Landroid/graphics/Canvas;Lru/stalker/cs/ShopPage$Item;FFFFFFZ)V

    return-void
.end method

.method public hit()Ljava/lang/String;
    .locals 1

    .line 537
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgethitSection(Lru/stalker/cs/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/cs/ShopPage$Item;
    .locals 1

    .line 534
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/cs/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cs/ShopPage$Item;

    return-object p1
.end method

.method public kits()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cs/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 535
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetkits(Lru/stalker/cs/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public offerItem(Lru/stalker/cs/ShopHome$Offer;)Lru/stalker/cs/ShopPage$Item;
    .locals 1

    .line 539
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/cs/ShopPage;->-$$Nest$mofferItem(Lru/stalker/cs/ShopPage;Lru/stalker/cs/ShopHome$Offer;)Lru/stalker/cs/ShopPage$Item;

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

    .line 536
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetpopular(Lru/stalker/cs/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public priced()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cs/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 533
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetshown(Lru/stalker/cs/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ready()Z
    .locals 1

    .line 538
    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/cs/ShopPage;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/ShopPage$2;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetshown(Lru/stalker/cs/ShopPage;)Ljava/util/List;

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
