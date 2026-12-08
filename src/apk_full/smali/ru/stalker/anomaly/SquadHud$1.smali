.class Lru/stalker/anomaly/SquadHud$1;
.super Ljava/lang/Object;
.source "SquadHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SquadHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/SquadHud;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SquadHud;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lru/stalker/anomaly/SquadHud$1;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 107
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud$1;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-static {v0}, Lru/stalker/anomaly/SquadHud;->-$$Nest$mupdate(Lru/stalker/anomaly/SquadHud;)V

    .line 108
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud$1;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-static {v0}, Lru/stalker/anomaly/SquadHud;->-$$Nest$fgeth(Lru/stalker/anomaly/SquadHud;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud$1;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-static {v1}, Lru/stalker/anomaly/SquadHud;->-$$Nest$fgetopen(Lru/stalker/anomaly/SquadHud;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud$1;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-static {v1}, Lru/stalker/anomaly/SquadHud;->-$$Nest$fgetmercs(Lru/stalker/anomaly/SquadHud;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-wide/16 v1, 0xc8

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1c2

    :goto_0
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
