.class Lru/stalker/ts/LauncherActivity$8;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/ts/SocialPage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/LauncherActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ts/LauncherActivity;)V
    .locals 0

    .line 1739
    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public badge(I)V
    .locals 1

    .line 1743
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/CopHome$Hud;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/CopHome$Hud;

    move-result-object v0

    iget-object v0, v0, Lru/stalker/ts/CopHome$Hud;->community:Lru/stalker/ts/CopHome$CommunityCard;

    invoke-virtual {v0, p1}, Lru/stalker/ts/CopHome$CommunityCard;->setBadge(I)V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 1

    .line 1741
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mbackToMain(Lru/stalker/ts/LauncherActivity;)V

    return-void
.end method

.method public coopMode()Ljava/lang/String;
    .locals 1

    .line 1746
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameFiles;->coopMode(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public dmMap()Ljava/lang/String;
    .locals 1

    .line 1747
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameFiles;->dmMapAvailable(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 1749
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public mpMaps(Ljava/lang/String;)Ljava/util/List;
    .locals 1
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

    .line 1748
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/ts/GameFiles;->mpMapsFor(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public online(I)V
    .locals 1

    .line 1744
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/CopHome$Hud;

    move-result-object v0

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgethome(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/CopHome$Hud;

    move-result-object v0

    iget-object v0, v0, Lru/stalker/ts/CopHome$Hud;->community:Lru/stalker/ts/CopHome$CommunityCard;

    invoke-virtual {v0, p1}, Lru/stalker/ts/CopHome$CommunityCard;->setOnline(I)V

    :cond_0
    return-void
.end method

.method public openBattles()V
    .locals 2

    .line 1751
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetstarting(Lru/stalker/ts/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetmpUi(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/MpLobby;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetmpPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ts/LauncherActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1742
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mopenGiftShop(Lru/stalker/ts/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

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

    .line 1753
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fputpickCb(Lru/stalker/ts/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1755
    :try_start_0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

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

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1757
    :catch_0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fputpickCb(Lru/stalker/ts/LauncherActivity;Ljava/util/function/Consumer;)V

    .line 1758
    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 3

    .line 1740
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetgameDir(Lru/stalker/ts/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ts/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1745
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0, p1, p2}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mstartCoop(Lru/stalker/ts/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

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

    .line 1750
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$8;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0, p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mstartMpDownload(Lru/stalker/ts/LauncherActivity;Ljava/util/List;)V

    return-void
.end method
