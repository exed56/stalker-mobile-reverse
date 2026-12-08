.class Lru/stalker/ts/ShopPage$6;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/ts/Armory$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/ShopPage;->armoryHost()Lru/stalker/ts/Armory$Host;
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

    .line 1826
    iput-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bagKg()I
    .locals 2

    .line 1862
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetbagKg(Lru/stalker/ts/ShopPage;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public bags()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1861
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mbagItems(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public balance()J
    .locals 2

    .line 1852
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetbalance(Lru/stalker/ts/ShopPage;)J

    move-result-wide v0

    return-wide v0
.end method

.method public bundleOff()I
    .locals 1

    .line 1851
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetdemo(Lru/stalker/ts/ShopPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetbundleOff(Lru/stalker/ts/ShopPage;)I

    move-result v0

    return v0
.end method

.method public buy(Lru/stalker/ts/ShopPage$Item;ILandroid/widget/TextView;)V
    .locals 1

    .line 1854
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/ts/ShopPage;->-$$Nest$mbuy(Lru/stalker/ts/ShopPage;Lru/stalker/ts/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method public buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopPage$Item;",
            ">;[II",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation

    .line 1855
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1, p2, p3, p4}, Lru/stalker/ts/ShopPage;->-$$Nest$mbuyBundle(Lru/stalker/ts/ShopPage;Ljava/util/List;[IILandroid/widget/TextView;)V

    return-void
.end method

.method public cats()[Ljava/lang/String;
    .locals 1

    .line 1833
    sget-object v0, Lru/stalker/ts/ShopPage;->CATS:[Ljava/lang/String;

    return-object v0
.end method

.method public close()V
    .locals 1

    .line 1887
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mcloseArmory(Lru/stalker/ts/ShopPage;)V

    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethost(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ts/ShopPage$Host;->close()V

    return-void
.end method

.method public daily(ZLjava/util/function/Consumer;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/function/Consumer<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 1894
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethost(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ts/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v5

    .line 1895
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethost(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ts/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v4

    .line 1896
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetio(Lru/stalker/ts/ShopPage;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lru/stalker/ts/ShopPage$6$$ExternalSyntheticLambda1;

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/ts/ShopPage$6$$ExternalSyntheticLambda1;-><init>(Lru/stalker/ts/ShopPage$6;ZLjava/lang/String;Ljava/io/File;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public download(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1867
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/ts/ShopPage;->-$$Nest$mpackToGet(Lru/stalker/ts/ShopPage;Ljava/lang/String;)Lru/stalker/ts/ShopPacks$Pack;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1868
    :cond_0
    invoke-virtual {p1}, Lru/stalker/ts/ShopPacks$Pack;->gz()J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/ts/ShopPacks;->mb(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1864
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethost(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ts/ShopPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public history()V
    .locals 1

    .line 1827
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mshowHistory(Lru/stalker/ts/ShopPage;)V

    return-void
.end method

.method public hit()Ljava/lang/String;
    .locals 1

    .line 1865
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethitSection(Lru/stalker/ts/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public inGame()Z
    .locals 1

    .line 1863
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgethost(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ts/ShopPage$Host;->inGame()Z

    move-result v0

    return v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/ts/ShopPage$Item;
    .locals 2

    .line 1830
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/ts/ShopPage$Item;

    if-eqz v0, :cond_0

    .line 1831
    iget-object v1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public items()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1828
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetshown(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public kind(Lru/stalker/ts/ShopPage$Item;)Ljava/lang/String;
    .locals 0

    .line 1844
    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$smkind(Lru/stalker/ts/ShopPage$Item;)Ljava/lang/String;

    move-result-object p1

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

    .line 1915
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetkits(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$daily$0$ru-stalker-ts-ShopPage$6(Ljava/util/function/Consumer;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 1910
    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    if-eqz p3, :cond_0

    if-eqz p2, :cond_0

    .line 1911
    const-string p1, "got"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lru/stalker/ts/ShopPage;->-$$Nest$mrefreshWallet(Lru/stalker/ts/ShopPage;Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$daily$1$ru-stalker-ts-ShopPage$6(ZLjava/lang/String;Ljava/io/File;Ljava/util/function/Consumer;)V
    .locals 3

    .line 0
    const-string v0, "daily?w="

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 1900
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1901
    const-string v2, "w"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1902
    const-string p2, "g"

    const-string v2, "ts"

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1903
    const-string p2, "daily"

    invoke-static {p3, p2, v0}, Lru/stalker/ts/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/ts/ShopApi$Reply;

    move-result-object p2

    goto :goto_0

    .line 1905
    :cond_0
    const-string v2, "UTF-8"

    invoke-static {p2, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&g=ts"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lru/stalker/ts/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/ts/ShopApi$Reply;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p2, v1

    :goto_0
    if-eqz p2, :cond_2

    .line 1908
    invoke-virtual {p2}, Lru/stalker/ts/ShopApi$Reply;->ok()Z

    move-result p3

    if-nez p3, :cond_1

    iget p3, p2, Lru/stalker/ts/ShopApi$Reply;->code:I

    const/16 v0, 0x199

    if-ne p3, v0, :cond_2

    :cond_1
    iget-object v1, p2, Lru/stalker/ts/ShopApi$Reply;->body:Lorg/json/JSONObject;

    .line 1909
    :cond_2
    iget-object p2, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p2}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetui(Lru/stalker/ts/ShopPage;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lru/stalker/ts/ShopPage$6$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p4, v1, p1}, Lru/stalker/ts/ShopPage$6$$ExternalSyntheticLambda0;-><init>(Lru/stalker/ts/ShopPage$6;Ljava/util/function/Consumer;Lorg/json/JSONObject;Z)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public merc()Lru/stalker/ts/MercPanel;
    .locals 1

    .line 1919
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/MercPanel;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/MercPanel;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/MercPanel;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public offerItem(Lru/stalker/ts/ShopHome$Offer;)Lru/stalker/ts/ShopPage$Item;
    .locals 1

    .line 1918
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/ts/ShopPage;->-$$Nest$mofferItem(Lru/stalker/ts/ShopPage;Lru/stalker/ts/ShopHome$Offer;)Lru/stalker/ts/ShopPage$Item;

    move-result-object p1

    return-object p1
.end method

.method public oldPageAvailable(Ljava/lang/String;)Z
    .locals 4

    .line 1880
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "services"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "mercs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move v3, v1

    goto :goto_0

    :sswitch_2
    const-string v0, "kits"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    packed-switch v3, :pswitch_data_0

    return v2

    .line 1882
    :pswitch_0
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetservices(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpeace(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    return v2

    :cond_4
    :goto_1
    return v1

    .line 1881
    :pswitch_1
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/MercPanel;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/ts/MercPanel;->ready()Z

    move-result p1

    return p1

    .line 1883
    :pswitch_2
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetkits(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v1

    return p1

    :sswitch_data_0
    .sparse-switch
        0x323c5d -> :sswitch_2
        0x62fa3ca -> :sswitch_1
        0x5235105e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public openOld(Ljava/lang/String;)V
    .locals 3

    .line 1871
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mcloseArmory(Lru/stalker/ts/ShopPage;)V

    .line 1872
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "services"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "mercs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    goto :goto_0

    :sswitch_2
    const-string v0, "kits"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 1876
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1, v1}, Lru/stalker/ts/ShopPage;->-$$Nest$mshowPage(Lru/stalker/ts/ShopPage;I)V

    return-void

    .line 1874
    :pswitch_0
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    const/16 v0, 0x68

    invoke-static {p1, v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/ts/ShopPage;I)V

    return-void

    .line 1873
    :pswitch_1
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/ts/ShopPage;)Lru/stalker/ts/MercPanel;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/MercPanel;->ready()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x69

    goto :goto_1

    :cond_3
    const/16 v0, 0x66

    :goto_1
    invoke-static {p1, v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/ts/ShopPage;I)V

    return-void

    .line 1875
    :pswitch_2
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    const/16 v0, 0x67

    invoke-static {p1, v0}, Lru/stalker/ts/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/ts/ShopPage;I)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x323c5d -> :sswitch_2
        0x62fa3ca -> :sswitch_1
        0x5235105e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public packs()[[I
    .locals 1

    .line 1890
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpacks(Lru/stalker/ts/ShopPage;)[[I

    move-result-object v0

    return-object v0
.end method

.method public payNote()Ljava/lang/String;
    .locals 1

    .line 1892
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpayNote(Lru/stalker/ts/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public payPack(I)V
    .locals 2

    .line 1891
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/ts/ShopPage;->-$$Nest$fputpendingBuy(Lru/stalker/ts/ShopPage;Lru/stalker/ts/ShopPage$Item;)V

    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    const-string v1, "pack"

    invoke-static {v0, v1, p1}, Lru/stalker/ts/ShopPage;->-$$Nest$mtopup(Lru/stalker/ts/ShopPage;Ljava/lang/String;I)V

    return-void
.end method

.method public peace()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 1917
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpeace(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public pop(Ljava/lang/String;)I
    .locals 1

    .line 1846
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpopMap(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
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

    .line 1888
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpopular(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public promo()Lorg/json/JSONObject;
    .locals 2

    .line 1889
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpromos(Lru/stalker/ts/ShopPage;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetpromos(Lru/stalker/ts/ShopPage;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public rows(Lru/stalker/ts/ShopPage$Item;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/ts/ShopPage$Item;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopPage$Row;",
            ">;"
        }
    .end annotation

    .line 1845
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/ts/ShopPage;->-$$Nest$mrows(Lru/stalker/ts/ShopPage;Lru/stalker/ts/ShopPage$Item;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public rubFor(J)I
    .locals 1

    .line 1853
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1, p2}, Lru/stalker/ts/ShopPage;->-$$Nest$mrubFor(Lru/stalker/ts/ShopPage;J)I

    move-result p1

    return p1
.end method

.method public services()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/ts/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 1916
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetservices(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public subs(I)[Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1835
    new-array p1, v0, [Ljava/lang/String;

    return-object p1

    .line 1836
    :cond_0
    invoke-static {}, Lru/stalker/ts/ShopPage;->-$$Nest$sfgetWEAPON_SUBS()[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    move v1, v0

    .line 1837
    :goto_0
    invoke-static {}, Lru/stalker/ts/ShopPage;->-$$Nest$sfgetWEAPON_SUBS()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_5

    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v0

    .line 1839
    :goto_1
    iget-object v4, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v4}, Lru/stalker/ts/ShopPage;->-$$Nest$fgetshown(Lru/stalker/ts/ShopPage;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/ts/ShopPage$Item;

    iget v6, v5, Lru/stalker/ts/ShopPage$Item;->cat:I

    if-nez v6, :cond_2

    iget v5, v5, Lru/stalker/ts/ShopPage$Item;->sub:I

    if-ne v5, v1, :cond_2

    move v5, v2

    goto :goto_3

    :cond_2
    move v5, v0

    :goto_3
    or-int/2addr v3, v5

    goto :goto_2

    :cond_3
    if-eqz v3, :cond_4

    .line 1840
    invoke-static {}, Lru/stalker/ts/ShopPage;->-$$Nest$sfgetWEAPON_SUBS()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    :goto_4
    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-object p1
.end method

.method public together(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1848
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0}, Lru/stalker/ts/ShopPage;->-$$Nest$fgettogetherMap(Lru/stalker/ts/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_0

    .line 1849
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_0
    return-object p1
.end method

.method public topupFor(Lru/stalker/ts/ShopPage$Item;I)V
    .locals 1

    .line 1857
    iget-object v0, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/ts/ShopPage;->-$$Nest$fputpendingBuy(Lru/stalker/ts/ShopPage;Lru/stalker/ts/ShopPage$Item;)V

    .line 1858
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Lru/stalker/ts/ShopPage;->-$$Nest$fputpendingQty(Lru/stalker/ts/ShopPage;I)V

    .line 1859
    iget-object p1, p0, Lru/stalker/ts/ShopPage$6;->this$0:Lru/stalker/ts/ShopPage;

    invoke-static {p1}, Lru/stalker/ts/ShopPage;->-$$Nest$mopenTopup(Lru/stalker/ts/ShopPage;)V

    return-void
.end method
