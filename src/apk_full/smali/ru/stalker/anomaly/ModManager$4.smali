.class Lru/stalker/anomaly/ModManager$4;
.super Ljava/lang/Object;
.source "ModManager.java"

# interfaces
.implements Lru/stalker/anomaly/ModCatalog$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModManager;->downloadCatalog(Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModManager;

.field final synthetic val$x:Lru/stalker/anomaly/ModDownload$Mod;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModDownload$Mod;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1884
    iput-object p1, p0, Lru/stalker/anomaly/ModManager$4;->this$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$4;->val$x:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public at(JJ)V
    .locals 10

    .line 1886
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$4;->this$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$4;->val$x:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v1, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$4;->val$x:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/ModManager;->-$$Nest$smhost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, p2}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    cmp-long v6, p3, v4

    if-lez v6, :cond_0

    .line 1887
    invoke-static {p3, p4}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, " \u0438\u0437 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_0
    const-string v7, ""

    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u044e \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb \u0441 "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportStage(Lru/stalker/anomaly/ModManager;Ljava/lang/String;)V

    .line 1888
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$4;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v0, p1, p2}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportDone(Lru/stalker/anomaly/ModManager;J)V

    .line 1889
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$4;->this$0:Lru/stalker/anomaly/ModManager;

    if-lez v6, :cond_1

    goto :goto_1

    :cond_1
    move-wide p3, v4

    :goto_1
    invoke-static {p1, p3, p4}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportTotal(Lru/stalker/anomaly/ModManager;J)V

    return-void
.end method

.method public cancelled()Z
    .locals 1

    .line 1892
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$4;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v0}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetimportCancel(Lru/stalker/anomaly/ModManager;)Z

    move-result v0

    return v0
.end method
