.class Lru/stalker/cs/LauncherActivity$9;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cs/CsHome$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/LauncherActivity;->buildMainPage()Landroid/view/View;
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

    .line 1935
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public donate()V
    .locals 5

    .line 1956
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v3}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "shop"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    invoke-static {v0, v1}, Lru/stalker/cs/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public game(Ljava/lang/String;)V
    .locals 1

    .line 1958
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mopenOtherGame(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public google()V
    .locals 1

    .line 1961
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mgoogleSignIn(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public menu(I)V
    .locals 3

    .line 1944
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 1945
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 1946
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    const-class v2, Lru/stalker/cs/ControlsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 1947
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    const-class v2, Lru/stalker/cs/GamepadActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 1948
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cs/SavesActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1268

    invoke-virtual {p1, v0, v1}, Lru/stalker/cs/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 1949
    :cond_4
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public mp()V
    .locals 2

    .line 1952
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/MpLobby;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1953
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public news()V
    .locals 3

    .line 1959
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    const-string v1, "link.channel"

    const-string v2, "https://t.me/stalker_mobile_official"

    invoke-static {v0, v1, v2}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public perm()V
    .locals 1

    .line 1942
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$maskStorage(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public play()V
    .locals 2

    .line 1937
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1938
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetplayMode(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mplay(Lru/stalker/cs/LauncherActivity;)V

    return-void

    .line 1939
    :cond_1
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-object v0, v0, Lru/stalker/cs/DownloadService$State;->mod:Ljava/lang/String;

    const-string v1, "mp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    return-void

    .line 1940
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowFirstLaunchGuide(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowCopyHelp(Lru/stalker/cs/LauncherActivity;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public shop()V
    .locals 2

    .line 1955
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public site()V
    .locals 2

    .line 1962
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    const-string v1, "https://stalker-mobile.ru"

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public social()V
    .locals 2

    .line 1957
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public update()V
    .locals 2

    .line 1963
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/UpdateChecker$Info;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowUpdateDialog(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/UpdateChecker$Info;)V

    :cond_0
    return-void
.end method

.method public vk()V
    .locals 3

    .line 1960
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$9;->this$0:Lru/stalker/cs/LauncherActivity;

    const-string v1, "link.vk"

    const-string v2, "https://vk.ru/club242532755"

    invoke-static {v0, v1, v2}, Lru/stalker/cs/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method
