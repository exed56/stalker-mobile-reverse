.class Lru/stalker/ns/DownloadService$1;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/DownloadService;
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

    .line 65
    iput-object p1, p0, Lru/stalker/ns/DownloadService$1;->this$0:Lru/stalker/ns/DownloadService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 67
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/ns/DownloadService$State;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    iget-object v0, p0, Lru/stalker/ns/DownloadService$1;->this$0:Lru/stalker/ns/DownloadService;

    invoke-static {v0}, Lru/stalker/ns/DownloadService;->-$$Nest$mnotifyProgress(Lru/stalker/ns/DownloadService;)V

    .line 69
    iget-object v0, p0, Lru/stalker/ns/DownloadService$1;->this$0:Lru/stalker/ns/DownloadService;

    invoke-static {v0}, Lru/stalker/ns/DownloadService;->-$$Nest$fgetmain(Lru/stalker/ns/DownloadService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
