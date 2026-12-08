.class Lru/stalker/anomaly/ShopPage$6;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/anomaly/Armory$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ShopPage;->armoryHost()Lru/stalker/anomaly/Armory$Host;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;)V
    .locals 0

    .line 1962
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bagKg()I
    .locals 2

    .line 2000
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetbagKg(Lru/stalker/anomaly/ShopPage;)I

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
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1999
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mbagItems(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public balance()J
    .locals 2

    .line 1990
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetbalance(Lru/stalker/anomaly/ShopPage;)J

    move-result-wide v0

    return-wide v0
.end method

.method public bundleOff()I
    .locals 1

    .line 1989
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetdemo(Lru/stalker/anomaly/ShopPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetbundleOff(Lru/stalker/anomaly/ShopPage;)I

    move-result v0

    return v0
.end method

.method public buy(Lru/stalker/anomaly/ShopPage$Item;ILandroid/widget/TextView;)V
    .locals 1

    .line 1992
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mbuy(Lru/stalker/anomaly/ShopPage;Lru/stalker/anomaly/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method public buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;[II",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation

    .line 1993
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1, p2, p3, p4}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mbuyBundle(Lru/stalker/anomaly/ShopPage;Ljava/util/List;[IILandroid/widget/TextView;)V

    return-void
.end method

.method public cats()[Ljava/lang/String;
    .locals 1

    .line 1969
    sget-object v0, Lru/stalker/anomaly/ShopPage;->CATS:[Ljava/lang/String;

    return-object v0
.end method

.method public close()V
    .locals 1

    .line 2017
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mcloseArmory(Lru/stalker/anomaly/ShopPage;)V

    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ShopPage$Host;->close()V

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

    .line 2024
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v5

    .line 2025
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v4

    .line 2026
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetio(Lru/stalker/anomaly/ShopPage;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopPage$6;ZLjava/lang/String;Ljava/io/File;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public download(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2005
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mpackToGet(Lru/stalker/anomaly/ShopPage;Ljava/lang/String;)Lru/stalker/anomaly/ShopPacks$Pack;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 2006
    :cond_0
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopPacks$Pack;->gz()J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopPacks;->mb(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 2002
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ShopPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public history()V
    .locals 1

    .line 1963
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mshowHistory(Lru/stalker/anomaly/ShopPage;)V

    return-void
.end method

.method public hit()Ljava/lang/String;
    .locals 1

    .line 2003
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgethitSection(Lru/stalker/anomaly/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public inGame()Z
    .locals 1

    .line 2001
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgethost(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ShopPage$Host;->inGame()Z

    move-result v0

    return v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;
    .locals 2

    .line 1966
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/anomaly/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ShopPage$Item;

    if-eqz v0, :cond_0

    .line 1967
    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/anomaly/ShopPage;)Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetserverPrices(Lru/stalker/anomaly/ShopPage;)Ljava/util/Map;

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
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1964
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetshown(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public kind(Lru/stalker/anomaly/ShopPage$Item;)Ljava/lang/String;
    .locals 0

    .line 1982
    invoke-static {p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smkind(Lru/stalker/anomaly/ShopPage$Item;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public kits()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 2045
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetkits(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$daily$0$ru-stalker-anomaly-ShopPage$6(Ljava/util/function/Consumer;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 2040
    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    if-eqz p3, :cond_0

    if-eqz p2, :cond_0

    .line 2041
    const-string p1, "got"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mrefreshWallet(Lru/stalker/anomaly/ShopPage;Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$daily$1$ru-stalker-anomaly-ShopPage$6(ZLjava/lang/String;Ljava/io/File;Ljava/util/function/Consumer;)V
    .locals 3

    .line 0
    const-string v0, "daily?w="

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 2030
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2031
    const-string v2, "w"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2032
    const-string p2, "g"

    const-string v2, "anomaly"

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2033
    const-string p2, "daily"

    invoke-static {p3, p2, v0}, Lru/stalker/anomaly/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p2

    goto :goto_0

    .line 2035
    :cond_0
    const-string v2, "UTF-8"

    invoke-static {p2, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&g=anomaly"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p2, v1

    :goto_0
    if-eqz p2, :cond_2

    .line 2038
    invoke-virtual {p2}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p3

    if-nez p3, :cond_1

    iget p3, p2, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v0, 0x199

    if-ne p3, v0, :cond_2

    :cond_1
    iget-object v1, p2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    .line 2039
    :cond_2
    iget-object p2, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopPage;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p4, v1, p1}, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ShopPage$6;Ljava/util/function/Consumer;Lorg/json/JSONObject;Z)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public merc()Lru/stalker/anomaly/MercPanel;
    .locals 1

    .line 2049
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/MercPanel;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/MercPanel;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public offerItem(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopPage$Item;
    .locals 1

    .line 2048
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mofferItem(Lru/stalker/anomaly/ShopPage;Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object p1

    return-object p1
.end method

.method public openOld(Ljava/lang/String;)V
    .locals 3

    .line 2009
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mcloseArmory(Lru/stalker/anomaly/ShopPage;)V

    .line 2010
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

    .line 2014
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {p1, v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mshowPage(Lru/stalker/anomaly/ShopPage;I)V

    return-void

    .line 2012
    :pswitch_0
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    const/16 v0, 0x68

    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/anomaly/ShopPage;I)V

    return-void

    .line 2011
    :pswitch_1
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetmercPanel(Lru/stalker/anomaly/ShopPage;)Lru/stalker/anomaly/MercPanel;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel;->ready()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x69

    goto :goto_1

    :cond_3
    const/16 v0, 0x66

    :goto_1
    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/anomaly/ShopPage;I)V

    return-void

    .line 2013
    :pswitch_2
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    const/16 v0, 0x67

    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mopenArmoryCat(Lru/stalker/anomaly/ShopPage;I)V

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

    .line 2020
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpacks(Lru/stalker/anomaly/ShopPage;)[[I

    move-result-object v0

    return-object v0
.end method

.method public payNote()Ljava/lang/String;
    .locals 1

    .line 2022
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpayNote(Lru/stalker/anomaly/ShopPage;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public payPack(I)V
    .locals 2

    .line 2021
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fputpendingBuy(Lru/stalker/anomaly/ShopPage;Lru/stalker/anomaly/ShopPage$Item;)V

    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    const-string v1, "pack"

    invoke-static {v0, v1, p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mtopup(Lru/stalker/anomaly/ShopPage;Ljava/lang/String;I)V

    return-void
.end method

.method public peace()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 2047
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpeace(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public pop(Ljava/lang/String;)I
    .locals 1

    .line 1984
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpopMap(Lru/stalker/anomaly/ShopPage;)Ljava/util/Map;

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

    .line 2018
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpopular(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public promo()Lorg/json/JSONObject;
    .locals 2

    .line 2019
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpromos(Lru/stalker/anomaly/ShopPage;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetpromos(Lru/stalker/anomaly/ShopPage;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public rows(Lru/stalker/anomaly/ShopPage$Item;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Row;",
            ">;"
        }
    .end annotation

    .line 1983
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mrows(Lru/stalker/anomaly/ShopPage;Lru/stalker/anomaly/ShopPage$Item;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public rubFor(J)I
    .locals 1

    .line 1991
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mrubFor(Lru/stalker/anomaly/ShopPage;J)I

    move-result p1

    return p1
.end method

.method public services()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;"
        }
    .end annotation

    .line 2046
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetservices(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public subs(I)[Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    .line 1972
    invoke-static {}, Lru/stalker/anomaly/ShopPage;->-$$Nest$sfgetSUBS()[[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-ge p1, v1, :cond_0

    invoke-static {}, Lru/stalker/anomaly/ShopPage;->-$$Nest$sfgetSUBS()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 1973
    new-array p1, v2, [Ljava/lang/String;

    return-object p1

    .line 1974
    :cond_1
    array-length v3, v1

    new-array v3, v3, [Ljava/lang/String;

    move v4, v2

    .line 1975
    :goto_1
    array-length v5, v1

    if-ge v4, v5, :cond_6

    const/4 v5, 0x1

    if-nez v4, :cond_2

    move v6, v5

    goto :goto_2

    :cond_2
    move v6, v2

    .line 1977
    :goto_2
    iget-object v7, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetshown(Lru/stalker/anomaly/ShopPage;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/anomaly/ShopPage$Item;

    iget v9, v8, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    if-ne v9, p1, :cond_3

    iget v8, v8, Lru/stalker/anomaly/ShopPage$Item;->sub:I

    if-ne v8, v4, :cond_3

    move v8, v5

    goto :goto_4

    :cond_3
    move v8, v2

    :goto_4
    or-int/2addr v6, v8

    goto :goto_3

    :cond_4
    if-eqz v6, :cond_5

    .line 1978
    aget-object v5, v1, v4

    goto :goto_5

    :cond_5
    move-object v5, v0

    :goto_5
    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    return-object v3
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

    .line 1986
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgettogetherMap(Lru/stalker/anomaly/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_0

    .line 1987
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_0
    return-object p1
.end method

.method public topupFor(Lru/stalker/anomaly/ShopPage$Item;I)V
    .locals 1

    .line 1995
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fputpendingBuy(Lru/stalker/anomaly/ShopPage;Lru/stalker/anomaly/ShopPage$Item;)V

    .line 1996
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fputpendingQty(Lru/stalker/anomaly/ShopPage;I)V

    .line 1997
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$6;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {p1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mopenTopup(Lru/stalker/anomaly/ShopPage;)V

    return-void
.end method
