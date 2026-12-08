.class public final synthetic Lru/stalker/cs/InvOverlay$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/InvOverlay;

.field public final synthetic f$1:Lru/stalker/cs/InvOverlay$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/InvOverlay;Lru/stalker/cs/InvOverlay$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/InvOverlay$$ExternalSyntheticLambda14;->f$0:Lru/stalker/cs/InvOverlay;

    iput-object p2, p0, Lru/stalker/cs/InvOverlay$$ExternalSyntheticLambda14;->f$1:Lru/stalker/cs/InvOverlay$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/InvOverlay$$ExternalSyntheticLambda14;->f$0:Lru/stalker/cs/InvOverlay;

    iget-object v1, p0, Lru/stalker/cs/InvOverlay$$ExternalSyntheticLambda14;->f$1:Lru/stalker/cs/InvOverlay$Item;

    invoke-virtual {v0, v1}, Lru/stalker/cs/InvOverlay;->lambda$showSelected$8$ru-stalker-cs-InvOverlay(Lru/stalker/cs/InvOverlay$Item;)V

    return-void
.end method
