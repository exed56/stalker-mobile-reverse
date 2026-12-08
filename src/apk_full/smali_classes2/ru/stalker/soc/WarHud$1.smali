.class Lru/stalker/soc/WarHud$1;
.super Ljava/lang/Object;
.source "WarHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/WarHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/WarHud;


# direct methods
.method constructor <init>(Lru/stalker/soc/WarHud;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 168
    iget-object v0, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-static {v0}, Lru/stalker/soc/WarHud;->-$$Nest$fgetrunning(Lru/stalker/soc/WarHud;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 170
    :cond_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-static {v0}, Lru/stalker/soc/WarHud;->-$$Nest$fgetengine(Lru/stalker/soc/WarHud;)Lru/stalker/soc/WarHud$Engine;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/WarHud$Engine;->poll()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, ""

    .line 171
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-static {v1, v0}, Lru/stalker/soc/WarHud;->-$$Nest$mparse(Lru/stalker/soc/WarHud;Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-static {v0}, Lru/stalker/soc/WarHud;->-$$Nest$fgethave(Lru/stalker/soc/WarHud;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-static {v0}, Lru/stalker/soc/WarHud;->-$$Nest$fgetengine(Lru/stalker/soc/WarHud;)Lru/stalker/soc/WarHud$Engine;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/WarHud$Engine;->inWorld()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 173
    :goto_1
    iget-object v2, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x4

    :goto_2
    invoke-virtual {v2, v1}, Lru/stalker/soc/WarHud;->setVisibility(I)V

    if-eqz v0, :cond_3

    .line 174
    iget-object v0, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    invoke-virtual {v0}, Lru/stalker/soc/WarHud;->invalidate()V

    .line 175
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/WarHud$1;->this$0:Lru/stalker/soc/WarHud;

    const-wide/16 v1, 0x21

    invoke-virtual {v0, p0, v1, v2}, Lru/stalker/soc/WarHud;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
