.class Lru/stalker/hub/P2p$3;
.super Ljava/lang/Object;
.source "P2p.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/P2p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 878
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 880
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetworker()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 882
    :try_start_0
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$smapplyPolicy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 884
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "policy: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StalkerP2p"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    :goto_0
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetsm()Lorg/libtorrent4j/SessionManager;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetvisible()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetjobActive()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetworker()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
