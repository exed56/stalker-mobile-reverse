.class Lru/stalker/anomaly/LauncherActivity$10;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/anomaly/CsHome$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LauncherActivity;->buildMainPage()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    .line 2101
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public donate()V
    .locals 3

    .line 2126
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-string v1, "link.donate"

    const-string v2, "https://pay.cloudtips.ru/p/0bc8dba7"

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public game(Ljava/lang/String;)V
    .locals 1

    .line 2132
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mopenOtherGame(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public google()V
    .locals 1

    .line 2135
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mgoogleSignIn(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public language(Ljava/lang/String;)V
    .locals 1

    .line 2138
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$msetLanguage(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public menu(I)V
    .locals 3

    .line 2110
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 2111
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 2112
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-class v2, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 2113
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-class v2, Lru/stalker/anomaly/GamepadActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    .line 2114
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetmodsPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void

    .line 2115
    :cond_4
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public mp()V
    .locals 2

    .line 2118
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/MpLobby;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2119
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public news()V
    .locals 3

    .line 2133
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-string v1, "link.channel"

    const-string v2, "https://t.me/stalker_mobile_official"

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public perm()V
    .locals 1

    .line 2108
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$maskStorage(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public play()V
    .locals 2

    .line 2103
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2104
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetplayMode(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mplay(Lru/stalker/anomaly/LauncherActivity;)V

    return-void

    .line 2105
    :cond_1
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-object v0, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetmodsPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void

    .line 2106
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowFirstLaunchGuide(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetdownloadPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public shop()V
    .locals 2

    .line 2122
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2123
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public site()V
    .locals 2

    .line 2136
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-string v1, "https://stalker-mobile.ru"

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public social()V
    .locals 2

    .line 2128
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2129
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public update()V
    .locals 2

    .line 2137
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/UpdateChecker$Info;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowUpdateDialog(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/UpdateChecker$Info;)V

    :cond_0
    return-void
.end method

.method public vk()V
    .locals 3

    .line 2134
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$10;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-string v1, "link.vk"

    const-string v2, "https://vk.ru/club242532755"

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method
