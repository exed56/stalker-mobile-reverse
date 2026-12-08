.class Lru/stalker/soc/LauncherActivity$6;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/soc/ShopPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/LauncherActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    .line 1687
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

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

    .line 1691
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mcloseShop(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1688
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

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

    .line 1695
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    const-class v3, Lru/stalker/soc/PayActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "url"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "title"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 4

    .line 1689
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v2}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1692
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mslat(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public wallet()Ljava/lang/String;
    .locals 1

    .line 1693
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$6;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
