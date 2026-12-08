.class Lru/stalker/ns/DownloadService$4;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Lru/stalker/hub/TorrentDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ns/DownloadService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/DownloadService;


# direct methods
.method constructor <init>(Lru/stalker/ns/DownloadService;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lru/stalker/ns/DownloadService$4;->this$0:Lru/stalker/ns/DownloadService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Lru/stalker/hub/TorrentDownload$Progress;)V
    .locals 3

    .line 187
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-object v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->file:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/ns/DownloadService$State;->file:Ljava/lang/String;

    .line 188
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->total:J

    iput-wide v1, v0, Lru/stalker/ns/DownloadService$State;->total:J

    .line 189
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    iput-wide v1, v0, Lru/stalker/ns/DownloadService$State;->done:J

    .line 190
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->down:J

    iput-wide v1, v0, Lru/stalker/ns/DownloadService$State;->speed:J

    .line 191
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-wide v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->up:J

    iput-wide v1, v0, Lru/stalker/ns/DownloadService$State;->upSpeed:J

    .line 192
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    iput v1, v0, Lru/stalker/ns/DownloadService$State;->peers:I

    .line 193
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget v1, p1, Lru/stalker/hub/TorrentDownload$Progress;->seeds:I

    iput v1, v0, Lru/stalker/ns/DownloadService$State;->seeds:I

    .line 194
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget p1, p1, Lru/stalker/hub/TorrentDownload$Progress;->web:I

    iput p1, v0, Lru/stalker/ns/DownloadService$State;->web:I

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 1

    .line 185
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-object p1, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method
