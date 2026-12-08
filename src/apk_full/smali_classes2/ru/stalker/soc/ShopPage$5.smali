.class Lru/stalker/soc/ShopPage$5;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/soc/MercPanel$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/ShopPage;->mercHost()Lru/stalker/soc/MercPanel$Host;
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

    .line 1457
    iput-object p1, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public balance()J
    .locals 2

    .line 1458
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetbalance(Lru/stalker/soc/ShopPage;)J

    move-result-wide v0

    return-wide v0
.end method

.method public balanceChanged(JJ)V
    .locals 2

    .line 1460
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p3, p4}, Lru/stalker/soc/ShopPage;->-$$Nest$fputbalance(Lru/stalker/soc/ShopPage;J)V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    cmp-long v0, p1, p3

    if-eqz v0, :cond_0

    .line 1461
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetbalanceChip(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$BalanceChip;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lru/stalker/soc/ShopPage$BalanceChip;->animateTo(JJ)V

    return-void

    .line 1462
    :cond_0
    iget-object p1, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {p1}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetbalanceChip(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$BalanceChip;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Lru/stalker/soc/ShopPage$BalanceChip;->set(J)V

    return-void
.end method

.method public bought(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 1469
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lru/stalker/soc/ShopPage$Host;->bought(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public inGame()Z
    .locals 1

    .line 1466
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v0

    return v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/soc/ShopPage$Item;
    .locals 1

    .line 1470
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/soc/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/ShopPage$Item;

    return-object p1
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 1467
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public toast(Ljava/lang/String;Z)V
    .locals 1

    .line 1464
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/ShopPage;->-$$Nest$mshowToast(Lru/stalker/soc/ShopPage;Ljava/lang/String;Z)V

    return-void
.end method

.method public topup()V
    .locals 1

    .line 1465
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$mopenTopup(Lru/stalker/soc/ShopPage;)V

    return-void
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1468
    iget-object v0, p0, Lru/stalker/soc/ShopPage$5;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
