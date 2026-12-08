.class public final synthetic Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GameActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GameActivity;ZLjava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;->f$0:Lru/stalker/anomaly/GameActivity;

    iput-boolean p2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;->f$0:Lru/stalker/anomaly/GameActivity;

    iget-boolean v1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda35;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/GameActivity;->lambda$ack$27$ru-stalker-anomaly-GameActivity(ZLjava/util/List;)V

    return-void
.end method
