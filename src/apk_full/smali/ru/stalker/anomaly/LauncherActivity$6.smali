.class Lru/stalker/anomaly/LauncherActivity$6;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/anomaly/ModsPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LauncherActivity;->buildUi()Landroid/view/View;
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

    .line 1770
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 1775
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public downloadDir()Ljava/io/File;
    .locals 1

    .line 1773
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mdownloadDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1772
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 1

    .line 1780
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mopenUrl(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public pickArchive(Ljava/util/function/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 1782
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fputarchiveCb(Lru/stalker/anomaly/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1786
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1788
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const/16 v1, 0x1268

    invoke-virtual {v0, p1, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1790
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fputarchiveCb(Lru/stalker/anomaly/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1791
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u0441\u044f \u0432\u044b\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u043e\u0432: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public prefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 1771
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetprefs(Lru/stalker/anomaly/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public shopDir()Ljava/io/File;
    .locals 4

    .line 1774
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v2}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 1

    .line 1776
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1, p2, p3}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mslat(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method public startModDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1777
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mstartModDownload(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stopDownload()V
    .locals 1

    .line 1778
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mstopDownload(Lru/stalker/anomaly/LauncherActivity;)V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 1779
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$6;->this$0:Lru/stalker/anomaly/LauncherActivity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
