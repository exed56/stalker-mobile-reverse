.class Lru/stalker/anomaly/ArenaHud$1;
.super Ljava/lang/Object;
.source "ArenaHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ArenaHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ArenaHud;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ArenaHud;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 129
    iget-object v0, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-static {v0}, Lru/stalker/anomaly/ArenaHud;->-$$Nest$fgetrunning(Lru/stalker/anomaly/ArenaHud;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 131
    :cond_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-static {v0}, Lru/stalker/anomaly/ArenaHud;->-$$Nest$fgetengine(Lru/stalker/anomaly/ArenaHud;)Lru/stalker/anomaly/ArenaHud$Engine;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ArenaHud$Engine;->poll()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, ""

    .line 132
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-static {v1, v0}, Lru/stalker/anomaly/ArenaHud;->-$$Nest$mparse(Lru/stalker/anomaly/ArenaHud;Ljava/lang/String;)V

    .line 133
    iget-object v0, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-static {v0}, Lru/stalker/anomaly/ArenaHud;->-$$Nest$fgethave(Lru/stalker/anomaly/ArenaHud;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-static {v0}, Lru/stalker/anomaly/ArenaHud;->-$$Nest$fgetengine(Lru/stalker/anomaly/ArenaHud;)Lru/stalker/anomaly/ArenaHud$Engine;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/ArenaHud$Engine;->inWorld()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 134
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x4

    :goto_2
    invoke-virtual {v2, v1}, Lru/stalker/anomaly/ArenaHud;->setVisibility(I)V

    if-eqz v0, :cond_3

    .line 135
    iget-object v0, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    invoke-virtual {v0}, Lru/stalker/anomaly/ArenaHud;->invalidate()V

    .line 136
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/ArenaHud$1;->this$0:Lru/stalker/anomaly/ArenaHud;

    const-wide/16 v1, 0x21

    invoke-virtual {v0, p0, v1, v2}, Lru/stalker/anomaly/ArenaHud;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
