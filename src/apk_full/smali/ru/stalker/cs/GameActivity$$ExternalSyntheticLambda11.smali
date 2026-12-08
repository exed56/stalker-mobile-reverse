.class public final synthetic Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lru/stalker/cs/CoopTunnel;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lru/stalker/cs/CoopTunnel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda11;->f$1:Lru/stalker/cs/CoopTunnel;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda11;->f$1:Lru/stalker/cs/CoopTunnel;

    invoke-static {v0, v1}, Lru/stalker/cs/GameActivity;->lambda$startCoop$15(Ljava/lang/String;Lru/stalker/cs/CoopTunnel;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
