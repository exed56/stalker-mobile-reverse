.class Lru/stalker/cop/MpLobby$4;
.super Ljava/lang/Object;
.source "MpLobby.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/MpLobby;->downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/MpLobby;

.field final synthetic val$map:Ljava/lang/String;

.field final synthetic val$then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1626
    iput-object p1, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    iput-object p2, p0, Lru/stalker/cop/MpLobby$4;->val$map:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/MpLobby$4;->val$then:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1628
    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgetsearching(Lru/stalker/cop/MpLobby;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1629
    :cond_0
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 1630
    iget-object v1, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    iget-object v2, p0, Lru/stalker/cop/MpLobby$4;->val$map:Ljava/lang/String;

    invoke-static {v1, v2}, Lru/stalker/cop/MpLobby;->-$$Nest$mhave(Lru/stalker/cop/MpLobby;Ljava/lang/String;)Z

    move-result v1

    const-string v2, "\u043a\u0430\u0440\u0442\u0430 "

    if-eqz v1, :cond_1

    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    iget-object v1, p0, Lru/stalker/cop/MpLobby$4;->val$map:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": \u0441\u043a\u0430\u0447\u0430\u043d\u0430"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/MpLobby;->-$$Nest$mlog(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->val$then:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1631
    :cond_1
    iget-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    iget-object v3, p0, Lru/stalker/cop/MpLobby$4;->val$map:Ljava/lang/String;

    iget-object v4, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": \u043e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/cop/MpLobby;->-$$Nest$mlog(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V

    iget-object v1, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    invoke-static {v1, v0}, Lru/stalker/cop/MpLobby;->-$$Nest$msay(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$mstopSearchUi(Lru/stalker/cop/MpLobby;)V

    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    const-string v1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043a\u0430\u0440\u0442\u044b"

    invoke-static {v0, v1}, Lru/stalker/cop/MpLobby;->-$$Nest$mflushLog(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V

    return-void

    .line 1632
    :cond_2
    iget-wide v1, v0, Lru/stalker/cop/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/cop/DownloadService$State;->total:J

    .line 1633
    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgetsearchTime(Lru/stalker/cop/MpLobby;)Landroid/widget/TextView;

    move-result-object v0

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_3

    long-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    long-to-float v2, v3

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_3
    const-string v1, "\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1634
    iget-object v0, p0, Lru/stalker/cop/MpLobby$4;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgetui(Lru/stalker/cop/MpLobby;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
