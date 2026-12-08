.class Lru/stalker/cop/LauncherActivity$10;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cop/CopHome$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/LauncherActivity;->buildMainPage()Landroid/view/View;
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

    .line 2027
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public donate()V
    .locals 4

    .line 2052
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v2}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "shop"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    invoke-static {v0, v1}, Lru/stalker/cop/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public game(Ljava/lang/String;)V
    .locals 1

    .line 2055
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mopenOtherGame(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public google()V
    .locals 1

    .line 2060
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mgoogleSignIn(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public menu(I)V
    .locals 3

    .line 2037
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 2038
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 2039
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v2, Lru/stalker/cop/ControlsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 2040
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v2, Lru/stalker/cop/GamepadActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    .line 2041
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetmodsPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 2042
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cop/SavesActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1268

    invoke-virtual {p1, v0, v1}, Lru/stalker/cop/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 2043
    :cond_5
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public mp()V
    .locals 2

    .line 2046
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/MpLobby;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2047
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public news()V
    .locals 3

    .line 2056
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    const-string v1, "link.channel"

    const-string v2, "https://t.me/stalker_mobile_official"

    invoke-static {v0, v1, v2}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public perm()V
    .locals 1

    .line 2035
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$maskStorage(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public play()V
    .locals 2

    .line 2029
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2030
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetplayMode(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mplay(Lru/stalker/cop/LauncherActivity;)V

    return-void

    .line 2031
    :cond_1
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    const-string v1, "mp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void

    .line 2032
    :cond_2
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v0, :cond_3

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetmodsPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void

    .line 2033
    :cond_3
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowFirstLaunchGuide(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowCopyHelp(Lru/stalker/cop/LauncherActivity;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public shop()V
    .locals 2

    .line 2049
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public site()V
    .locals 2

    .line 2058
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    const-string v1, "https://stalker-mobile.ru"

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public social()V
    .locals 2

    .line 2054
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public update()V
    .locals 2

    .line 2059
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/UpdateChecker$Info;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowUpdateDialog(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/UpdateChecker$Info;)V

    :cond_0
    return-void
.end method

.method public vk()V
    .locals 3

    .line 2057
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$10;->this$0:Lru/stalker/cop/LauncherActivity;

    const-string v1, "link.vk"

    const-string v2, "https://vk.ru/club242532755"

    invoke-static {v0, v1, v2}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method
