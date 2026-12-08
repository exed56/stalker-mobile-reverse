.class Lru/stalker/soc/ShopPage$2;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/soc/ShopMini$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/ShopPage;->miniHost()Lru/stalker/soc/ShopMini$Host;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/ShopPage;)V
    .locals 0

    .line 580
    iput-object p1, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public drawItem(Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;Landroid/graphics/RectF;)V
    .locals 10

    .line 589
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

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

    invoke-static/range {v0 .. v9}, Lru/stalker/soc/ShopPage;->-$$Nest$mdrawItem(Lru/stalker/soc/ShopPage;Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;FFFFFFZ)V

    return-void
.end method

.method public hit()Ljava/lang/String;
    .locals 1

    .line 585
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethitSection(Lru/stalker/soc/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/soc/ShopPage$Item;
    .locals 1

    .line 582
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/soc/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/ShopPage$Item;

    return-object p1
.end method

.method public kits()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 583
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetkits(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public offerItem(Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;
    .locals 1

    .line 587
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/soc/ShopPage;->-$$Nest$mofferItem(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;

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

    .line 584
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpopular(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public priced()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 581
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetshown(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ready()Z
    .locals 1

    .line 586
    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/soc/ShopPage;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ShopPage$2;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetshown(Lru/stalker/soc/ShopPage;)Ljava/util/List;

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
