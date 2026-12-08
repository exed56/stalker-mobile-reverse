.class final Lru/stalker/anomaly/DownloadService$State;
.super Ljava/lang/Object;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field volatile done:J

.field volatile error:Ljava/lang/String;

.field volatile file:Ljava/lang/String;

.field volatile finished:Z

.field volatile mod:Ljava/lang/String;

.field volatile p2p:Z

.field volatile peers:I

.field volatile running:Z

.field volatile speed:J

.field volatile status:Ljava/lang/String;

.field volatile swarm:I

.field volatile total:J

.field volatile web:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService$State;->file:Ljava/lang/String;

    const/4 v0, -0x1

    .line 46
    iput v0, p0, Lru/stalker/anomaly/DownloadService$State;->swarm:I

    return-void
.end method
