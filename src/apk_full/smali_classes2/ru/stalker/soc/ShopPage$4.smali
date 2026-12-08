.class Lru/stalker/soc/ShopPage$4;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/soc/ShopHome$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/ShopPage;->homeHost()Lru/stalker/soc/ShopHome$Host;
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

    .line 1354
    iput-object p1, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public catCount(I)I
    .locals 3

    .line 1365
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetshown(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ShopPage$Item;

    iget v2, v2, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-ne v2, p1, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public drawItem(Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;Landroid/graphics/RectF;)V
    .locals 10

    .line 1375
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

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

.method public item(Ljava/lang/String;)Lru/stalker/soc/ShopPage$Item;
    .locals 1

    .line 1356
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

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

    .line 1357
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetkits(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public mercs()Z
    .locals 1

    .line 1362
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/MercPanel;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public openCat(I)V
    .locals 1

    .line 1370
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/soc/ShopPage;I)V

    return-void
.end method

.method public openItem(Lru/stalker/soc/ShopPage$Item;)V
    .locals 1

    .line 1368
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenDetail(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;)V

    return-void
.end method

.method public openKits()V
    .locals 2

    .line 1371
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$mshowPage(Lru/stalker/soc/ShopPage;I)V

    return-void

    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    const/16 v1, 0x67

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/soc/ShopPage;I)V

    return-void
.end method

.method public openMercs()V
    .locals 2

    .line 1373
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mshowMercs(Lru/stalker/soc/ShopPage;)V

    return-void

    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    const/16 v1, 0x69

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/soc/ShopPage;I)V

    return-void
.end method

.method public openOffer(Lru/stalker/soc/ShopHome$Offer;)V
    .locals 1

    .line 1369
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenOfferDetail(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopHome$Offer;)V

    return-void
.end method

.method public openServices()V
    .locals 2

    .line 1372
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$mshowPage(Lru/stalker/soc/ShopPage;I)V

    return-void

    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    const/16 v1, 0x68

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/soc/ShopPage;I)V

    return-void
.end method

.method public peace()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 1359
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpeace(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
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

    .line 1360
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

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

    .line 1355
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetshown(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public promos()Lorg/json/JSONArray;
    .locals 1

    .line 1361
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpromos(Lru/stalker/soc/ShopPage;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public services()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 1358
    iget-object v0, p0, Lru/stalker/soc/ShopPage$4;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetservices(Lru/stalker/soc/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
