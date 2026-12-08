.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:I

.field public final synthetic f$5:Lru/stalker/anomaly/LivePage$Done;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage;ZLjava/lang/String;Lorg/json/JSONObject;ILru/stalker/anomaly/LivePage$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$0:Lru/stalker/anomaly/LivePage;

    iput-boolean p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$3:Lorg/json/JSONObject;

    iput p5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$4:I

    iput-object p6, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$5:Lru/stalker/anomaly/LivePage$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$0:Lru/stalker/anomaly/LivePage;

    iget-boolean v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$3:Lorg/json/JSONObject;

    iget v4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$4:I

    iget-object v5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda44;->f$5:Lru/stalker/anomaly/LivePage$Done;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/LivePage;->lambda$call$1$ru-stalker-anomaly-LivePage(ZLjava/lang/String;Lorg/json/JSONObject;ILru/stalker/anomaly/LivePage$Done;)V

    return-void
.end method
