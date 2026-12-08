.class Lru/stalker/soc/LauncherActivity$7;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/soc/ModsPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/LauncherActivity;->buildUi()Landroid/view/View;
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

    .line 1702
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 1707
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public downloadDir()Ljava/io/File;
    .locals 1

    .line 1705
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mdownloadDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1704
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public modeChanged()V
    .locals 1

    .line 1711
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$monModeChanged(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 1

    .line 1713
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public pickZip()V
    .locals 1

    .line 1714
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mchooseModZip(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 1703
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetprefs(Lru/stalker/soc/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public shopDir()Ljava/io/File;
    .locals 3

    .line 1706
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1708
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mslat(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public startModDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1709
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mstartModDownload(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stopDownload()V
    .locals 1

    .line 1710
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mstopDownload(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 1712
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$7;->this$0:Lru/stalker/soc/LauncherActivity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
