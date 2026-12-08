.class Lru/stalker/anomaly/ModsPage$2;
.super Ljava/lang/Object;
.source "ModsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModsPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModsPage;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 284
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetshown(Lru/stalker/anomaly/ModsPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 285
    :cond_0
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v0, :cond_1

    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-object v0, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 286
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetwasRunning(Lru/stalker/anomaly/ModsPage;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetrefreshers(Lru/stalker/anomaly/ModsPage;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 287
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetwasRunning(Lru/stalker/anomaly/ModsPage;)Z

    move-result v1

    if-eqz v1, :cond_4

    if-nez v0, :cond_4

    .line 288
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$mrender(Lru/stalker/anomaly/ModsPage;)V

    .line 289
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$mloadStats(Lru/stalker/anomaly/ModsPage;)V

    .line 291
    :cond_4
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1, v0}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fputwasRunning(Lru/stalker/anomaly/ModsPage;Z)V

    .line 292
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$2;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-static {v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fgetui(Lru/stalker/anomaly/ModsPage;)Landroid/os/Handler;

    move-result-object v1

    if-eqz v0, :cond_5

    const-wide/16 v2, 0x1f4

    goto :goto_2

    :cond_5
    const-wide/16 v2, 0x5dc

    :goto_2
    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
