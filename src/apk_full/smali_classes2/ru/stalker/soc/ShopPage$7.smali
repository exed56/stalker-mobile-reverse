.class Lru/stalker/soc/ShopPage$7;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/soc/TopupWeb$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/ShopPage;->topupBridge()Lru/stalker/soc/TopupWeb$Host;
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

    .line 2201
    iput-object p1, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$get$0(Lru/stalker/soc/TopupWeb$Reply;Lru/stalker/soc/ShopApi$Reply;)V
    .locals 2

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 2229
    :cond_0
    iget v0, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    :goto_0
    if-eqz p1, :cond_2

    iget-object v1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    :goto_1
    const/4 p1, 0x0

    :goto_2
    invoke-interface {p0, v0, p1}, Lru/stalker/soc/TopupWeb$Reply;->reply(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 2240
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mcloseTopup(Lru/stalker/soc/ShopPage;)V

    return-void
.end method

.method public context()Ljava/lang/String;
    .locals 9

    .line 2203
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2205
    :try_start_0
    const-string v1, "game"

    const-string v2, "soc"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2206
    const-string v1, "w"

    iget-object v2, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v2}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;

    move-result-object v2

    invoke-interface {v2}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2207
    const-string v1, "balance"

    iget-object v2, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v2}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetbalance(Lru/stalker/soc/ShopPage;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 2208
    const-string v1, "pv"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2209
    const-string v1, "vpn"

    iget-object v2, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v2}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetctx(Lru/stalker/soc/ShopPage;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/PayActivity;->vpnActive(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 2210
    iget-object v1, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v1}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpendingBuy(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Item;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2211
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 2212
    const-string v2, "name"

    iget-object v3, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v3}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpendingBuy(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Item;

    move-result-object v3

    iget-object v3, v3, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2213
    const-string v2, "price"

    iget-object v3, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v3}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpendingBuy(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Item;

    move-result-object v3

    iget v3, v3, Lru/stalker/soc/ShopPage$Item;->price:I

    int-to-long v3, v3

    iget-object v5, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v5}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpendingQty(Lru/stalker/soc/ShopPage;)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-long v7, v5

    mul-long/2addr v3, v7

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 2214
    const-string v2, "qty"

    iget-object v3, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v3}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetpendingQty(Lru/stalker/soc/ShopPage;)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2215
    const-string v2, "item"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2218
    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public custom()V
    .locals 1

    .line 2236
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mdropTopupWeb(Lru/stalker/soc/ShopPage;)V

    .line 2237
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenCustom(Lru/stalker/soc/ShopPage;)V

    return-void
.end method

.method public failed()V
    .locals 5

    .line 2243
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x927c0

    add-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lru/stalker/soc/ShopPage;->-$$Nest$fputtopupWebOffUntil(Lru/stalker/soc/ShopPage;J)V

    .line 2244
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$fputtopupWeb(Lru/stalker/soc/ShopPage;Lru/stalker/soc/TopupWeb;)V

    .line 2245
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenTopup(Lru/stalker/soc/ShopPage;)V

    return-void
.end method

.method public get(Ljava/lang/String;Lru/stalker/soc/TopupWeb$Reply;)V
    .locals 3

    .line 2222
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    .line 2223
    iget-object v1, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v1}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetio(Lru/stalker/soc/ShopPage;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lru/stalker/soc/ShopPage$7$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1, p2}, Lru/stalker/soc/ShopPage$7$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/ShopPage$7;Ljava/io/File;Ljava/lang/String;Lru/stalker/soc/TopupWeb$Reply;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$get$1$ru-stalker-soc-ShopPage$7(Ljava/io/File;Ljava/lang/String;Lru/stalker/soc/TopupWeb$Reply;)V
    .locals 1

    .line 2226
    :try_start_0
    invoke-static {p1, p2}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 2229
    :goto_0
    iget-object p2, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {p2}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetui(Lru/stalker/soc/ShopPage;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lru/stalker/soc/ShopPage$7$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3, p1}, Lru/stalker/soc/ShopPage$7$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/TopupWeb$Reply;Lru/stalker/soc/ShopApi$Reply;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public pay(Ljava/lang/String;I)V
    .locals 1

    .line 2233
    iget-object v0, p0, Lru/stalker/soc/ShopPage$7;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/ShopPage;->-$$Nest$mtopup(Lru/stalker/soc/ShopPage;Ljava/lang/String;I)V

    return-void
.end method
