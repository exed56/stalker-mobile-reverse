.class Lru/stalker/anomaly/Presence$1;
.super Ljava/lang/Object;
.source "Presence.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Presence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-static {p0, p1}, Lru/stalker/anomaly/Presence;->-$$Nest$smpost(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 33
    invoke-static {}, Lru/stalker/anomaly/Presence;->-$$Nest$sfgetrunning()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 34
    :cond_0
    invoke-static {}, Lru/stalker/anomaly/Presence;->-$$Nest$sfgetid()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lru/stalker/anomaly/Presence;->-$$Nest$sfgetversion()Ljava/lang/String;

    move-result-object v1

    .line 35
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/Presence;->-$$Nest$sfgetIO()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    new-instance v3, Lru/stalker/anomaly/Presence$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/Presence$1$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    :catchall_0
    invoke-static {}, Lru/stalker/anomaly/Presence;->-$$Nest$sfgetmain()Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
