.class Lru/stalker/soc/SquadHud$3;
.super Ljava/lang/Object;
.source "SquadHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/SquadHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/SquadHud;


# direct methods
.method constructor <init>(Lru/stalker/soc/SquadHud;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lru/stalker/soc/SquadHud$3;->this$0:Lru/stalker/soc/SquadHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 120
    iget-object v0, p0, Lru/stalker/soc/SquadHud$3;->this$0:Lru/stalker/soc/SquadHud;

    invoke-static {v0}, Lru/stalker/soc/SquadHud;->-$$Nest$fgetpressHead(Lru/stalker/soc/SquadHud;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 121
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/SquadHud$3;->this$0:Lru/stalker/soc/SquadHud;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/soc/SquadHud;->-$$Nest$fputdragging(Lru/stalker/soc/SquadHud;Z)V

    .line 122
    iget-object v0, p0, Lru/stalker/soc/SquadHud$3;->this$0:Lru/stalker/soc/SquadHud;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/soc/SquadHud;->performHapticFeedback(I)Z

    .line 123
    iget-object v0, p0, Lru/stalker/soc/SquadHud$3;->this$0:Lru/stalker/soc/SquadHud;

    invoke-virtual {v0}, Lru/stalker/soc/SquadHud;->invalidate()V

    return-void
.end method
