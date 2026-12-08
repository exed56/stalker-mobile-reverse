.class Lru/stalker/ns/ShopPage$5;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/ns/MercPanel$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ns/ShopPage;->mercHost()Lru/stalker/ns/MercPanel$Host;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/ns/ShopPage;)V
    .locals 0

    .line 1457
    iput-object p1, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public balance()J
    .locals 2

    .line 1458
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgetbalance(Lru/stalker/ns/ShopPage;)J

    move-result-wide v0

    return-wide v0
.end method

.method public balanceChanged(JJ)V
    .locals 2

    .line 1460
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0, p3, p4}, Lru/stalker/ns/ShopPage;->-$$Nest$fputbalance(Lru/stalker/ns/ShopPage;J)V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    cmp-long v0, p1, p3

    if-eqz v0, :cond_0

    .line 1461
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgetbalanceChip(Lru/stalker/ns/ShopPage;)Lru/stalker/ns/ShopPage$BalanceChip;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lru/stalker/ns/ShopPage$BalanceChip;->animateTo(JJ)V

    return-void

    .line 1462
    :cond_0
    iget-object p1, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {p1}, Lru/stalker/ns/ShopPage;->-$$Nest$fgetbalanceChip(Lru/stalker/ns/ShopPage;)Lru/stalker/ns/ShopPage$BalanceChip;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Lru/stalker/ns/ShopPage$BalanceChip;->set(J)V

    return-void
.end method

.method public bought(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 1469
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgethost(Lru/stalker/ns/ShopPage;)Lru/stalker/ns/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lru/stalker/ns/ShopPage$Host;->bought(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public inGame()Z
    .locals 1

    .line 1466
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgethost(Lru/stalker/ns/ShopPage;)Lru/stalker/ns/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ns/ShopPage$Host;->inGame()Z

    move-result v0

    return v0
.end method

.method public item(Ljava/lang/String;)Lru/stalker/ns/ShopPage$Item;
    .locals 1

    .line 1470
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgetbySection(Lru/stalker/ns/ShopPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/ns/ShopPage$Item;

    return-object p1
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 1467
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgethost(Lru/stalker/ns/ShopPage;)Lru/stalker/ns/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ns/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public toast(Ljava/lang/String;Z)V
    .locals 1

    .line 1464
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0, p1, p2}, Lru/stalker/ns/ShopPage;->-$$Nest$mshowToast(Lru/stalker/ns/ShopPage;Ljava/lang/String;Z)V

    return-void
.end method

.method public topup()V
    .locals 1

    .line 1465
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$mopenTopup(Lru/stalker/ns/ShopPage;)V

    return-void
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1468
    iget-object v0, p0, Lru/stalker/ns/ShopPage$5;->this$0:Lru/stalker/ns/ShopPage;

    invoke-static {v0}, Lru/stalker/ns/ShopPage;->-$$Nest$fgethost(Lru/stalker/ns/ShopPage;)Lru/stalker/ns/ShopPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ns/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
