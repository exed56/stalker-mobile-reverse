.class public final synthetic Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GameActivity;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GameActivity;JLorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/GameActivity;

    iput-wide p2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;->f$1:J

    iput-object p4, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;->f$2:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/GameActivity;

    iget-wide v1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;->f$1:J

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda20;->f$2:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/GameActivity;->lambda$fetchOrders$19$ru-stalker-anomaly-GameActivity(JLorg/json/JSONArray;)V

    return-void
.end method
