.class Lru/stalker/ts/LauncherActivity$9;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/ts/MpLobby$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/LauncherActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ts/LauncherActivity;)V
    .locals 0

    .line 1767
    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 1772
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/ts/LauncherActivity;)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1769
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public openSettings()V
    .locals 2

    .line 1773
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ts/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public openSocial()V
    .locals 2

    .line 1774
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ts/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/SocialPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/SocialPage;->openCoop()V

    return-void
.end method

.method public openTopup()V
    .locals 2

    .line 1775
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ts/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ts/LauncherActivity;Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/ShopPage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/ShopPage;->showTopup()V

    :cond_0
    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 3

    .line 1768
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ts/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1770
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/ts/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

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
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$9;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mstartMpDownload(Lru/stalker/ts/LauncherActivity;Ljava/util/List;)V

    return-void
.end method
