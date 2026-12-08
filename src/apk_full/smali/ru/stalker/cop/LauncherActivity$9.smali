.class Lru/stalker/cop/LauncherActivity$9;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cop/MpLobby$Host;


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

    .line 1767
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 1772
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1769
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public openSettings()V
    .locals 2

    .line 1773
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public openSocial()V
    .locals 2

    .line 1774
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/SocialPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->openCoop()V

    return-void
.end method

.method public openTopup()V
    .locals 2

    .line 1775
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cop/ShopPage;->showTopup()V

    :cond_0
    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 3

    .line 1768
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1770
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/cop/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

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

    .line 1771
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$9;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mstartMpDownload(Lru/stalker/cop/LauncherActivity;Ljava/util/List;)V

    return-void
.end method
