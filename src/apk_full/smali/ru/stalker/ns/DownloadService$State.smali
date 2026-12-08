.class final Lru/stalker/ns/DownloadService$State;
.super Ljava/lang/Object;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/DownloadService;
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

.field volatile github:Z

.field volatile mod:Ljava/lang/String;

.field volatile peers:I

.field volatile running:Z

.field volatile seeds:I

.field volatile speed:J

.field volatile status:Ljava/lang/String;

.field volatile torrent:Z

.field volatile total:J

.field volatile upSpeed:J

.field volatile web:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/ns/DownloadService$State;->file:Ljava/lang/String;

    return-void
.end method
