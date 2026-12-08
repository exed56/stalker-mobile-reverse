.class Lru/stalker/cop/LauncherActivity$7;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cop/ShopPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/LauncherActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    .line 1724
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bought(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public close()V
    .locals 1

    .line 1728
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mcloseShop(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1725
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public inGame()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public openPay(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1732
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v3, Lru/stalker/cop/PayActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "url"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "title"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 3

    .line 1726
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1729
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mslat(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1730
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$7;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
