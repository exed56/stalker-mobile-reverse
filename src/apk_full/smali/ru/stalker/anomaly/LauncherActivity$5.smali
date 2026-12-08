.class Lru/stalker/anomaly/LauncherActivity$5;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/anomaly/SettingsPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LauncherActivity;->settingsHost()Lru/stalker/anomaly/SettingsPage$Host;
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

    .line 1623
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public askDir()V
    .locals 1

    .line 1633
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$maskDir(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public back()V
    .locals 1

    .line 1632
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public busy()Z
    .locals 1

    .line 1630
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1625
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public gameRunning()Z
    .locals 1

    .line 1631
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mgameProcessAlive(Lru/stalker/anomaly/LauncherActivity;)Z

    move-result v0

    return v0
.end method

.method public importMusic()V
    .locals 1

    .line 1636
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mpickMusic(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public openAim()V
    .locals 4

    .line 1641
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-class v3, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "tab"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openButtons()V
    .locals 4

    .line 1639
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-class v3, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "sheet"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openControls()V
    .locals 4

    .line 1637
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-class v3, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openDownload()V
    .locals 2

    .line 1634
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetdownloadPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public openGamepad()V
    .locals 4

    .line 1642
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const-class v3, Lru/stalker/anomaly/GamepadActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 1624
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetprefs(Lru/stalker/anomaly/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public renderHeight()I
    .locals 1

    .line 1627
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mrenderHeight(Lru/stalker/anomaly/LauncherActivity;)I

    move-result v0

    return v0
.end method

.method public renderSize(I)[I
    .locals 1

    .line 1628
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mrenderSize(Lru/stalker/anomaly/LauncherActivity;I)[I

    move-result-object p1

    return-object p1
.end method

.method public resSteps()[I
    .locals 1

    .line 1629
    invoke-static {}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$sfgetRES_STEPS()[I

    move-result-object v0

    return-object v0
.end method

.method public screenSize()[I
    .locals 1

    .line 1626
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mscreenSize(Lru/stalker/anomaly/LauncherActivity;)[I

    move-result-object v0

    return-object v0
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 1

    .line 1644
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$msetLanguage(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public showLog()V
    .locals 1

    .line 1643
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowLog(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1648
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mslat(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public verifyArchives()V
    .locals 1

    .line 1635
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mverifyArchives(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public version()Ljava/lang/String;
    .locals 3

    .line 1646
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$5;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-virtual {v1}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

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
