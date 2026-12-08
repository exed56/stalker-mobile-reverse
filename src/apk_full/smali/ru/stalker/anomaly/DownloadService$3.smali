.class Lru/stalker/anomaly/DownloadService$3;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Lru/stalker/hub/TorrentDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/DownloadService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/DownloadService;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/DownloadService;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lru/stalker/anomaly/DownloadService$3;->this$0:Lru/stalker/anomaly/DownloadService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Lru/stalker/hub/TorrentDownload$Progress;)V
    .locals 3

    .line 147
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-string v1, ""

    iput-object v1, v0, Lru/stalker/anomaly/DownloadService$State;->file:Ljava/lang/String;

    .line 148
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->total:J

    iput-wide v1, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    .line 149
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    iput-wide v1, v0, Lru/stalker/anomaly/DownloadService$State;->done:J

    .line 150
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->down:J

    iput-wide v1, v0, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 151
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    iput v1, v0, Lru/stalker/anomaly/DownloadService$State;->peers:I

    .line 152
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->web:I

    iput v1, v0, Lru/stalker/anomaly/DownloadService$State;->web:I

    .line 153
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget p1, p1, Lru/stalker/hub/TorrentDownload$Progress;->swarm:I

    iput p1, v0, Lru/stalker/anomaly/DownloadService$State;->swarm:I

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 1

    .line 145
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-object p1, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method
