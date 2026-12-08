.class Lru/stalker/anomaly/MpLobby$1;
.super Ljava/lang/Object;
.source "MpLobby.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MpLobby;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$1;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 215
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$1;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {v0}, Lru/stalker/anomaly/MpLobby;->-$$Nest$fgetvisible(Lru/stalker/anomaly/MpLobby;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 216
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$1;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {v0}, Lru/stalker/anomaly/MpLobby;->-$$Nest$fgetsearching(Lru/stalker/anomaly/MpLobby;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$1;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {v0}, Lru/stalker/anomaly/MpLobby;->-$$Nest$mrefresh(Lru/stalker/anomaly/MpLobby;)V

    .line 217
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$1;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {v0}, Lru/stalker/anomaly/MpLobby;->-$$Nest$fgetui(Lru/stalker/anomaly/MpLobby;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3a98

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
