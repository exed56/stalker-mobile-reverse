.class public final synthetic Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lru/stalker/anomaly/GoogleAuth$Done;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;->f$2:Lru/stalker/anomaly/GoogleAuth$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;->f$2:Lru/stalker/anomaly/GoogleAuth$Done;

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/GoogleAuth;->lambda$poll$8(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method
