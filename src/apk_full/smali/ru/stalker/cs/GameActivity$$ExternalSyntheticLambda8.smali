.class public final synthetic Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/CoopTunnel$Listener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/GameActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/GameActivity;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda8;->f$0:Lru/stalker/cs/GameActivity;

    iput-boolean p2, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda8;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onState(Ljava/lang/String;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda8;->f$0:Lru/stalker/cs/GameActivity;

    iget-boolean v1, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda8;->f$1:Z

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/cs/GameActivity;->lambda$startCoop$13$ru-stalker-cs-GameActivity(ZLjava/lang/String;I)V

    return-void
.end method
