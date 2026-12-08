.class Lru/stalker/soc/ArenaHud$1;
.super Ljava/lang/Object;
.source "ArenaHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ArenaHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/ArenaHud;


# direct methods
.method constructor <init>(Lru/stalker/soc/ArenaHud;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 139
    iget-object v0, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-static {v0}, Lru/stalker/soc/ArenaHud;->-$$Nest$fgetrunning(Lru/stalker/soc/ArenaHud;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 141
    :cond_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-static {v0}, Lru/stalker/soc/ArenaHud;->-$$Nest$fgetengine(Lru/stalker/soc/ArenaHud;)Lru/stalker/soc/ArenaHud$Engine;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/ArenaHud$Engine;->poll()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, ""

    .line 142
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-static {v1, v0}, Lru/stalker/soc/ArenaHud;->-$$Nest$mparse(Lru/stalker/soc/ArenaHud;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-static {v0}, Lru/stalker/soc/ArenaHud;->-$$Nest$fgethave(Lru/stalker/soc/ArenaHud;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-static {v0}, Lru/stalker/soc/ArenaHud;->-$$Nest$fgetengine(Lru/stalker/soc/ArenaHud;)Lru/stalker/soc/ArenaHud$Engine;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/ArenaHud$Engine;->inWorld()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 144
    :goto_1
    iget-object v2, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x4

    :goto_2
    invoke-virtual {v2, v1}, Lru/stalker/soc/ArenaHud;->setVisibility(I)V

    if-eqz v0, :cond_3

    .line 145
    iget-object v0, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    invoke-virtual {v0}, Lru/stalker/soc/ArenaHud;->invalidate()V

    .line 146
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/ArenaHud$1;->this$0:Lru/stalker/soc/ArenaHud;

    const-wide/16 v1, 0x21

    invoke-virtual {v0, p0, v1, v2}, Lru/stalker/soc/ArenaHud;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
