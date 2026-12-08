.class public final Lru/stalker/hub/TorrentDownload$Progress;
.super Ljava/lang/Object;
.source "TorrentDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/TorrentDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Progress"
.end annotation


# instance fields
.field public checking:Z

.field public done:J

.field public down:J

.field public file:Ljava/lang/String;

.field public peers:I

.field public seeds:I

.field public swarm:I

.field public total:J

.field public up:J

.field public web:I

.field public webOn:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/hub/TorrentDownload$Progress;->file:Ljava/lang/String;

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lru/stalker/hub/TorrentDownload$Progress;->swarm:I

    return-void
.end method
