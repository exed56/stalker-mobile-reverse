.class Lru/stalker/ns/DownloadService$3;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Lru/stalker/hub/NsGithub$Listener;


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

    .line 169
    iput-object p1, p0, Lru/stalker/ns/DownloadService$3;->this$0:Lru/stalker/ns/DownloadService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;JJJ)V
    .locals 1

    .line 172
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-object p1, v0, Lru/stalker/ns/DownloadService$State;->file:Ljava/lang/String;

    .line 173
    sget-object p1, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-wide p2, p1, Lru/stalker/ns/DownloadService$State;->done:J

    .line 174
    sget-object p1, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-wide p4, p1, Lru/stalker/ns/DownloadService$State;->total:J

    .line 175
    sget-object p1, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-wide p6, p1, Lru/stalker/ns/DownloadService$State;->speed:J

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 1

    .line 170
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-object p1, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method
