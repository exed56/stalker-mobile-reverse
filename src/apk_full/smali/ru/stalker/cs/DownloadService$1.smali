.class Lru/stalker/cs/DownloadService$1;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/DownloadService;


# direct methods
.method constructor <init>(Lru/stalker/cs/DownloadService;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lru/stalker/cs/DownloadService$1;->this$0:Lru/stalker/cs/DownloadService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 54
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 55
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/DownloadService$1;->this$0:Lru/stalker/cs/DownloadService;

    invoke-static {v0}, Lru/stalker/cs/DownloadService;->-$$Nest$mnotifyProgress(Lru/stalker/cs/DownloadService;)V

    .line 56
    iget-object v0, p0, Lru/stalker/cs/DownloadService$1;->this$0:Lru/stalker/cs/DownloadService;

    invoke-static {v0}, Lru/stalker/cs/DownloadService;->-$$Nest$fgetmain(Lru/stalker/cs/DownloadService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
