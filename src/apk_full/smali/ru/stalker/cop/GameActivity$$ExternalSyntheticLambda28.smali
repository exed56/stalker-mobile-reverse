.class public final synthetic Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/GameActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/GameActivity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda28;->f$0:Lru/stalker/cop/GameActivity;

    iput-object p2, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda28;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda28;->f$0:Lru/stalker/cop/GameActivity;

    iget-object v1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda28;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lru/stalker/cop/GameActivity;->lambda$fetchOrders$25$ru-stalker-cop-GameActivity(Ljava/lang/String;)V

    return-void
.end method
