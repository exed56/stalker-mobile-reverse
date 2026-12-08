.class Lru/stalker/ns/LauncherActivity$11;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/ns/SocHome$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ns/LauncherActivity;->buildMainPage()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ns/LauncherActivity;)V
    .locals 0

    .line 2149
    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public donate()V
    .locals 4

    .line 2171
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ns/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v2}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ns/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/ns/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "shop"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    invoke-static {v0, v1}, Lru/stalker/ns/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/ns/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public game(Ljava/lang/String;)V
    .locals 1

    .line 2173
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mopenOtherGame(Lru/stalker/ns/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public google()V
    .locals 1

    .line 2176
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mgoogleSignIn(Lru/stalker/ns/LauncherActivity;)V

    return-void
.end method

.method public menu(I)V
    .locals 3

    .line 2158
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 2159
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetsettingsPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    return-void

    :cond_1
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 2160
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetmodsPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    return-void

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 2161
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    const-class v2, Lru/stalker/ns/ControlsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/ns/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    .line 2162
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    const-class v2, Lru/stalker/ns/GamepadActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lru/stalker/ns/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 2163
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ns/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ns/SavesActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1268

    invoke-virtual {p1, v0, v1}, Lru/stalker/ns/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 2164
    :cond_5
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/ns/LauncherActivity;)V

    return-void
.end method

.method public mp()V
    .locals 2

    .line 2167
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/ns/LauncherActivity;)Lru/stalker/ns/MpLobby;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2168
    :cond_0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public news()V
    .locals 3

    .line 2174
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    const-string v1, "link.channel"

    const-string v2, "https://t.me/stalker_mobile_official"

    invoke-static {v0, v1, v2}, Lru/stalker/ns/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/ns/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public perm()V
    .locals 1

    .line 2156
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$maskStorage(Lru/stalker/ns/LauncherActivity;)V

    return-void
.end method

.method public play()V
    .locals 2

    .line 2151
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2152
    :cond_0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetplayMode(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/ns/DownloadService$State;->running:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mplay(Lru/stalker/ns/LauncherActivity;)V

    return-void

    .line 2153
    :cond_1
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/ns/DownloadService$State;->running:Z

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-object v0, v0, Lru/stalker/ns/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetmodsPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    return-void

    .line 2154
    :cond_2
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowFirstLaunchGuide(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetdownloadPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public shop()V
    .locals 2

    .line 2170
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetshopPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public site()V
    .locals 2

    .line 2177
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    const-string v1, "https://stalker-mobile.ru"

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/ns/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public social()V
    .locals 2

    .line 2172
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ns/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public update()V
    .locals 2

    .line 2178
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/ns/LauncherActivity;)Lru/stalker/ns/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetlastUpdate(Lru/stalker/ns/LauncherActivity;)Lru/stalker/ns/UpdateChecker$Info;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowUpdateDialog(Lru/stalker/ns/LauncherActivity;Lru/stalker/ns/UpdateChecker$Info;)V

    :cond_0
    return-void
.end method

.method public vk()V
    .locals 3

    .line 2175
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$11;->this$0:Lru/stalker/ns/LauncherActivity;

    const-string v1, "link.vk"

    const-string v2, "https://vk.ru/club242532755"

    invoke-static {v0, v1, v2}, Lru/stalker/ns/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/ns/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method
