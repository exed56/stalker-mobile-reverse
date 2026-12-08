.class Lru/stalker/cs/ShopPage$5;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/cs/MercPanel$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/ShopPage;->mercHost()Lru/stalker/cs/MercPanel$Host;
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

    .line 1401
    iput-object p1, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public balance()J
    .locals 2

    .line 1402
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetbalance(Lru/stalker/cs/ShopPage;)J

    move-result-wide v0

    return-wide v0
.end method

.method public balanceChanged(JJ)V
    .locals 2

    .line 1404
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0, p3, p4}, Lru/stalker/cs/ShopPage;->-$$Nest$fputbalance(Lru/stalker/cs/ShopPage;J)V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    cmp-long v0, p1, p3

    if-eqz v0, :cond_0

    .line 1405
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetbalanceChip(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/ShopPage$BalanceChip;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lru/stalker/cs/ShopPage$BalanceChip;->animateTo(JJ)V

    return-void

    .line 1406
    :cond_0
    iget-object p1, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {p1}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetbalanceChip(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/ShopPage$BalanceChip;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Lru/stalker/cs/ShopPage$BalanceChip;->set(J)V

    return-void
.end method

.method public bought(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 1413
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgethost(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lru/stalker/cs/ShopPage$Host;->bought(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public inGame()Z
    .locals 1

    .line 1410
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgethost(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/cs/ShopPage$Host;->inGame()Z

    move-result v0

    return v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/cs/ShopPage$Item;
    .locals 1

    .line 1414
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/cs/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cs/ShopPage$Item;

    return-object p1
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 1411
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgethost(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/cs/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public toast(Ljava/lang/String;Z)V
    .locals 1

    .line 1408
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0, p1, p2}, Lru/stalker/cs/ShopPage;->-$$Nest$mshowToast(Lru/stalker/cs/ShopPage;Ljava/lang/String;Z)V

    return-void
.end method

.method public topup()V
    .locals 1

    .line 1409
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$mopenTopup(Lru/stalker/cs/ShopPage;)V

    return-void
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1412
    iget-object v0, p0, Lru/stalker/cs/ShopPage$5;->this$0:Lru/stalker/cs/ShopPage;

    invoke-static {v0}, Lru/stalker/cs/ShopPage;->-$$Nest$fgethost(Lru/stalker/cs/ShopPage;)Lru/stalker/cs/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/cs/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
