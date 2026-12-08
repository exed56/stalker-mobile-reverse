.class Lru/stalker/anomaly/GameActivity$12;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/anomaly/ShopPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameActivity;->ensureShop()Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    .line 1277
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bought(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1293
    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/GameActivity;->nativeShopDeliver(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1294
    iget-object p1, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    const-wide/32 p2, -0x186a0

    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputlastFetch(Lru/stalker/anomaly/GameActivity;J)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 1286
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mcloseShop(Lru/stalker/anomaly/GameActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 3

    .line 1280
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 1281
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

    .line 1297
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    const-class v3, Lru/stalker/anomaly/PayActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "url"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "title"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/GameActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 1284
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1288
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/anomaly/LauncherActivity;->makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1290
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$12;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
