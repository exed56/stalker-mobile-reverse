.class Lru/stalker/soc/LauncherActivity$8;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/soc/SocialPage$Host;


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

    .line 1721
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public badge(I)V
    .locals 1

    .line 1726
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fputsocialBadge(Lru/stalker/soc/LauncherActivity;I)V

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mupdateSocialSlat(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 1724
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/soc/LauncherActivity;)V

    return-void
.end method

.method public coopMode()Ljava/lang/String;
    .locals 1

    .line 1730
    const-string v0, ""

    return-object v0
.end method

.method public mpMaps(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1729
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->mpMapsFor(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public online(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 1727
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fputsocialOnline(Lru/stalker/soc/LauncherActivity;I)V

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mupdateSocialSlat(Lru/stalker/soc/LauncherActivity;)V

    :cond_0
    return-void
.end method

.method public openBattles()V
    .locals 2

    .line 1723
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/soc/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/MpLobby;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1725
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mopenGiftShop(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public pickImage(Ljava/util/function/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 1732
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fputpickCb(Lru/stalker/soc/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1734
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "image/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x1267

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1736
    :catch_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fputpickCb(Lru/stalker/soc/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1737
    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 4

    .line 1722
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v2}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1728
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$8;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/soc/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
