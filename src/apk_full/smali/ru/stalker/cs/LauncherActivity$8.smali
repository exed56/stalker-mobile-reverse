.class Lru/stalker/cs/LauncherActivity$8;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cs/MpLobby$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/LauncherActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    .line 1680
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 1685
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1682
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public openSettings()V
    .locals 2

    .line 1686
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public openSocial()V
    .locals 2

    .line 1687
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/SocialPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cs/SocialPage;->openCoop()V

    return-void
.end method

.method public openTopup()V
    .locals 2

    .line 1688
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cs/ShopPage;->showTopup()V

    :cond_0
    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 4

    .line 1681
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v2}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1683
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/cs/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public startMpDownload(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1684
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$8;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mstartMpDownload(Lru/stalker/cs/LauncherActivity;Ljava/util/List;)V

    return-void
.end method
