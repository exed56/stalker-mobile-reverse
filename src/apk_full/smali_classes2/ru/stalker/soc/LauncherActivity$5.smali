.class Lru/stalker/soc/LauncherActivity$5;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/soc/SettingsPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/LauncherActivity;->settingsHost()Lru/stalker/soc/SettingsPage$Host;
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

    .line 1638
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public askDir()V
    .locals 1

    .line 1648
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$maskDir(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public back()V
    .locals 1

    .line 1647
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public busy()Z
    .locals 1

    .line 1645
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/soc/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1640
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public gameRunning()Z
    .locals 1

    .line 1646
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mgameProcessAlive(Lru/stalker/soc/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public openAim()V
    .locals 4

    .line 1654
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    const-class v3, Lru/stalker/soc/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "tab"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openButtons()V
    .locals 4

    .line 1652
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    const-class v3, Lru/stalker/soc/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "sheet"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openControls()V
    .locals 4

    .line 1650
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    const-class v3, Lru/stalker/soc/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openDownload()V
    .locals 2

    .line 1649
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetdownloadPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public openGamepad()V
    .locals 4

    .line 1655
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    const-class v3, Lru/stalker/soc/GamepadActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 1639
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetprefs(Lru/stalker/soc/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public renderHeight()I
    .locals 1

    .line 1642
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mrenderHeight(Lru/stalker/soc/LauncherActivity;)I

    move-result v0

    return v0
.end method

.method public renderSize(I)[I
    .locals 1

    .line 1643
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mrenderSize(Lru/stalker/soc/LauncherActivity;I)[I

    move-result-object p1

    return-object p1
.end method

.method public resSteps()[I
    .locals 1

    .line 1644
    invoke-static {}, Lru/stalker/soc/LauncherActivity;->-$$Nest$sfgetRES_STEPS()[I

    move-result-object v0

    return-object v0
.end method

.method public screenSize()[I
    .locals 1

    .line 1641
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mscreenSize(Lru/stalker/soc/LauncherActivity;)[I

    move-result-object v0

    return-object v0
.end method

.method public showLog()V
    .locals 1

    .line 1656
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1660
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mslat(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public version()Ljava/lang/String;
    .locals 3

    .line 1658
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$5;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-virtual {v1}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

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
