.class Lru/stalker/cs/SquadHud$2;
.super Ljava/lang/Object;
.source "SquadHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/SquadHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/SquadHud;


# direct methods
.method constructor <init>(Lru/stalker/cs/SquadHud;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lru/stalker/cs/SquadHud$2;->this$0:Lru/stalker/cs/SquadHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 114
    iget-object v0, p0, Lru/stalker/cs/SquadHud$2;->this$0:Lru/stalker/cs/SquadHud;

    invoke-virtual {v0}, Lru/stalker/cs/SquadHud;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/SquadHud$2;->this$0:Lru/stalker/cs/SquadHud;

    invoke-virtual {v0}, Lru/stalker/cs/SquadHud;->invalidate()V

    :cond_0
    return-void
.end method
