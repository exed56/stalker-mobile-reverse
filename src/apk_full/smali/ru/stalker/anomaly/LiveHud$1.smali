.class Lru/stalker/anomaly/LiveHud$1;
.super Ljava/lang/Object;
.source "LiveHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LiveHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LiveHud;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LiveHud;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lru/stalker/anomaly/LiveHud$1;->this$0:Lru/stalker/anomaly/LiveHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 92
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud$1;->this$0:Lru/stalker/anomaly/LiveHud;

    invoke-static {v0}, Lru/stalker/anomaly/LiveHud;->-$$Nest$fgetrunning(Lru/stalker/anomaly/LiveHud;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 93
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud$1;->this$0:Lru/stalker/anomaly/LiveHud;

    invoke-static {v0}, Lru/stalker/anomaly/LiveHud;->-$$Nest$mtick(Lru/stalker/anomaly/LiveHud;)V

    .line 94
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud$1;->this$0:Lru/stalker/anomaly/LiveHud;

    invoke-static {v0}, Lru/stalker/anomaly/LiveHud;->-$$Nest$fgeth(Lru/stalker/anomaly/LiveHud;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
