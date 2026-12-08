.class public final synthetic Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModCheck$Ref;

.field public final synthetic f$1:Lru/stalker/anomaly/ModCheck$Report;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModCheck$Ref;Lru/stalker/anomaly/ModCheck$Report;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ModCheck$Ref;

    iput-object p2, p0, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;->f$1:Lru/stalker/anomaly/ModCheck$Report;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ModCheck$Ref;

    iget-object v1, p0, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;->f$1:Lru/stalker/anomaly/ModCheck$Report;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lru/stalker/anomaly/ModCheck;->lambda$check$0(Lru/stalker/anomaly/ModCheck$Ref;Lru/stalker/anomaly/ModCheck$Report;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
