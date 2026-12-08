.class Lru/stalker/cs/LauncherActivity$7;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cs/SocialPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/LauncherActivity;->buildUi()Landroid/view/View;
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

    .line 1654
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public badge(I)V
    .locals 1

    .line 1658
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/CsHome$Hud;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/CsHome$Hud;

    move-result-object v0

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->community:Lru/stalker/cs/CsHome$CommunityCard;

    invoke-virtual {v0, p1}, Lru/stalker/cs/CsHome$CommunityCard;->setBadge(I)V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 1

    .line 1656
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/cs/LauncherActivity;)V

    return-void
.end method

.method public coopMode()Ljava/lang/String;
    .locals 1

    .line 1661
    const-string v0, ""

    return-object v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1662
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public online(I)V
    .locals 1

    .line 1659
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/CsHome$Hud;

    move-result-object v0

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/CsHome$Hud;

    move-result-object v0

    iget-object v0, v0, Lru/stalker/cs/CsHome$Hud;->community:Lru/stalker/cs/CsHome$CommunityCard;

    invoke-virtual {v0, p1}, Lru/stalker/cs/CsHome$CommunityCard;->setOnline(I)V

    :cond_0
    return-void
.end method

.method public openBattles()V
    .locals 2

    .line 1664
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/cs/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/MpLobby;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1657
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mopenGiftShop(Lru/stalker/cs/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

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

    .line 1666
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fputpickCb(Lru/stalker/cs/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1668
    :try_start_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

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

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1670
    :catch_0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fputpickCb(Lru/stalker/cs/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1671
    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 4

    .line 1655
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v2}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/cs/LauncherActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1660
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/cs/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public startMpDownload(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1663
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$7;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mstartMpDownload(Lru/stalker/cs/LauncherActivity;Ljava/util/List;)V

    return-void
.end method
