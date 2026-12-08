.class Lru/stalker/soc/LauncherActivity$9;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/soc/MpLobby$Host;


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

    .line 1746
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 1751
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1748
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public openSettings()V
    .locals 2

    .line 1752
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public openSocial()V
    .locals 2

    .line 1753
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/SocialPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/SocialPage;->openCoop()V

    return-void
.end method

.method public openTopup()V
    .locals 2

    .line 1754
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/soc/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->showTopup()V

    :cond_0
    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 4

    .line 1747
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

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

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1749
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$9;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/soc/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public startMpDownload(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
