.class Lru/stalker/cs/GameActivity$12;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/cs/ShopPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/GameActivity;->ensureShop()Lru/stalker/cs/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/cs/GameActivity;)V
    .locals 0

    .line 1416
    iput-object p1, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bought(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1432
    invoke-static {p1, p2, p3}, Lru/stalker/cs/GameActivity;->nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 1425
    iget-object v0, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    invoke-static {v0}, Lru/stalker/cs/GameActivity;->-$$Nest$mcloseShop(Lru/stalker/cs/GameActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 3

    .line 1419
    iget-object v0, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    invoke-static {v0}, Lru/stalker/cs/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/cs/GameActivity;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 1420
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public inGame()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public openPay(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1435
    iget-object v0, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    const-class v3, Lru/stalker/cs/PayActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "url"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "title"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lru/stalker/cs/GameActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 1423
    iget-object v0, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    invoke-static {v0}, Lru/stalker/cs/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/cs/GameActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1427
    iget-object v0, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/cs/LauncherActivity;->makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1429
    iget-object v0, p0, Lru/stalker/cs/GameActivity$12;->this$0:Lru/stalker/cs/GameActivity;

    invoke-static {v0}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
