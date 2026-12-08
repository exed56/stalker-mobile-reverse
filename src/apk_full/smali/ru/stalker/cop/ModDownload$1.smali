.class Lru/stalker/cop/ModDownload$1;
.super Ljava/lang/Object;
.source "ModDownload.java"

# interfaces
.implements Lru/stalker/hub/TorrentDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/ModDownload;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/ModDownload;

.field final synthetic val$partTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/cop/ModDownload;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 391
    iput-object p1, p0, Lru/stalker/cop/ModDownload$1;->this$0:Lru/stalker/cop/ModDownload;

    iput-object p2, p0, Lru/stalker/cop/ModDownload$1;->val$partTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Lru/stalker/hub/TorrentDownload$Progress;)V
    .locals 7

    .line 394
    iget-object v0, p0, Lru/stalker/cop/ModDownload$1;->this$0:Lru/stalker/cop/ModDownload;

    invoke-static {v0}, Lru/stalker/cop/ModDownload;->-$$Nest$fgetui(Lru/stalker/cop/ModDownload;)Lru/stalker/cop/GameDownload$Listener;

    move-result-object v1

    iget-object v0, p0, Lru/stalker/cop/ModDownload$1;->val$partTitle:Ljava/lang/String;

    iget v2, p1, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u043e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p1, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    iget-wide v5, p1, Lru/stalker/hub/TorrentDownload$Progress;->total:J

    invoke-interface/range {v1 .. v6}, Lru/stalker/cop/GameDownload$Listener;->onProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
