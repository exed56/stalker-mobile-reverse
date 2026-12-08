.class Lru/stalker/anomaly/ModsPage$1;
.super Ljava/lang/Object;
.source "ModsPage.java"

# interfaces
.implements Lru/stalker/anomaly/ModManager$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModsPage;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ModsPage$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModsPage;

.field final synthetic val$host:Lru/stalker/anomaly/ModsPage$Host;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModsPage$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 187
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$1;->val$host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public openMode(Ljava/lang/String;)V
    .locals 1

    .line 192
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$mopenMode(Lru/stalker/anomaly/ModsPage;Ljava/lang/String;)V

    return-void
.end method

.method public openShop()V
    .locals 1

    .line 190
    const-string v0, "mine"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModsPage$1;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method public pickArchive(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->val$host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v0, p1}, Lru/stalker/anomaly/ModsPage$Host;->pickArchive(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public rerender()V
    .locals 2

    .line 195
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetshown(Lru/stalker/anomaly/ModsPage;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetmode(Lru/stalker/anomaly/ModsPage;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "shop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetcurrent(Lru/stalker/anomaly/ModsPage;)Lru/stalker/anomaly/ModDownload$Mod;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetmanager(Lru/stalker/anomaly/ModsPage;)Lru/stalker/anomaly/ModManager;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/ModManager;->busy()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$1;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$mrender(Lru/stalker/anomaly/ModsPage;)V

    :cond_1
    return-void
.end method
