.class Lru/stalker/cs/LauncherActivity$5;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cs/SettingsPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/LauncherActivity;->settingsHost()Lru/stalker/cs/SettingsPage$Host;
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

    .line 1589
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public askDir()V
    .locals 1

    .line 1599
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$maskDir(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public back()V
    .locals 1

    .line 1598
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public busy()Z
    .locals 1

    .line 1596
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1591
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public gameRunning()Z
    .locals 1

    .line 1597
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mgameProcessAlive(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public openAim()V
    .locals 4

    .line 1605
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    const-class v3, Lru/stalker/cs/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "tab"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openButtons()V
    .locals 4

    .line 1603
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    const-class v3, Lru/stalker/cs/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "sheet"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openControls()V
    .locals 4

    .line 1601
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    const-class v3, Lru/stalker/cs/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openDownload()V
    .locals 1

    .line 1600
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowCopyHelp(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public openGamepad()V
    .locals 4

    .line 1606
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    const-class v3, Lru/stalker/cs/GamepadActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public pickZip()V
    .locals 1

    .line 1612
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mchooseModZip(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 1590
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetprefs(Lru/stalker/cs/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public renderHeight()I
    .locals 1

    .line 1593
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mrenderHeight(Lru/stalker/cs/LauncherActivity;)I

    move-result v0

    return v0
.end method

.method public renderSize(I)[I
    .locals 1

    .line 1594
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mrenderSize(Lru/stalker/cs/LauncherActivity;I)[I

    move-result-object p1

    return-object p1
.end method

.method public resSteps()[I
    .locals 1

    .line 1595
    invoke-static {}, Lru/stalker/cs/LauncherActivity;->-$$Nest$sfgetRES_STEPS()[I

    move-result-object v0

    return-object v0
.end method

.method public screenSize()[I
    .locals 1

    .line 1592
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mscreenSize(Lru/stalker/cs/LauncherActivity;)[I

    move-result-object v0

    return-object v0
.end method

.method public showLog()V
    .locals 1

    .line 1607
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1611
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mslat(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public version()Ljava/lang/String;
    .locals 3

    .line 1609
    :try_start_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/cs/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity$5;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-virtual {v1}, Lru/stalker/cs/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, ""

    return-object v0
.end method
