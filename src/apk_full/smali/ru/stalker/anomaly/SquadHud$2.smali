.class Lru/stalker/anomaly/SquadHud$2;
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

    .line 112
    iput-object p1, p0, Lru/stalker/anomaly/SquadHud$2;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 114
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud$2;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud$2;->this$0:Lru/stalker/anomaly/SquadHud;

    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    :cond_0
    return-void
.end method
