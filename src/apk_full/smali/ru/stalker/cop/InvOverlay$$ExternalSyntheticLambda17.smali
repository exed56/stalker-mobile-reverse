.class public final synthetic Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/InvOverlay;

.field public final synthetic f$1:Lru/stalker/cop/InvOverlay$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/InvOverlay;Lru/stalker/cop/InvOverlay$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;->f$0:Lru/stalker/cop/InvOverlay;

    iput-object p2, p0, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;->f$1:Lru/stalker/cop/InvOverlay$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;->f$0:Lru/stalker/cop/InvOverlay;

    iget-object v1, p0, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;->f$1:Lru/stalker/cop/InvOverlay$Item;

    invoke-virtual {v0, v1}, Lru/stalker/cop/InvOverlay;->lambda$showSelected$8$ru-stalker-cop-InvOverlay(Lru/stalker/cop/InvOverlay$Item;)V

    return-void
.end method
