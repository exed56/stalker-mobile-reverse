.class Lru/stalker/cop/LauncherActivity$5;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cop/SettingsPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/LauncherActivity;->settingsHost()Lru/stalker/cop/SettingsPage$Host;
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

    .line 1650
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public askDir()V
    .locals 1

    .line 1660
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$maskDir(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public back()V
    .locals 1

    .line 1659
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public busy()Z
    .locals 1

    .line 1657
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1652
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public gameRunning()Z
    .locals 1

    .line 1658
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mgameProcessAlive(Lru/stalker/cop/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public openAim()V
    .locals 4

    .line 1666
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v3, Lru/stalker/cop/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "tab"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openButtons()V
    .locals 4

    .line 1664
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v3, Lru/stalker/cop/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "sheet"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openControls()V
    .locals 4

    .line 1662
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v3, Lru/stalker/cop/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openDownload()V
    .locals 1

    .line 1661
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowCopyHelp(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public openGamepad()V
    .locals 4

    .line 1667
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    const-class v3, Lru/stalker/cop/GamepadActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 1651
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetprefs(Lru/stalker/cop/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public renderHeight()I
    .locals 1

    .line 1654
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mrenderHeight(Lru/stalker/cop/LauncherActivity;)I

    move-result v0

    return v0
.end method

.method public renderSize(I)[I
    .locals 1

    .line 1655
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mrenderSize(Lru/stalker/cop/LauncherActivity;I)[I

    move-result-object p1

    return-object p1
.end method

.method public resSteps()[I
    .locals 1

    .line 1656
    invoke-static {}, Lru/stalker/cop/LauncherActivity;->-$$Nest$sfgetRES_STEPS()[I

    move-result-object v0

    return-object v0
.end method

.method public screenSize()[I
    .locals 1

    .line 1653
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mscreenSize(Lru/stalker/cop/LauncherActivity;)[I

    move-result-object v0

    return-object v0
.end method

.method public showLog()V
    .locals 1

    .line 1668
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/cop/LauncherActivity;)V

    return-void
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1672
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mslat(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public version()Ljava/lang/String;
    .locals 3

    .line 1670
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$5;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-virtual {v1}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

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
