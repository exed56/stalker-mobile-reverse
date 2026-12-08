.class public final synthetic Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lru/stalker/anomaly/GoogleAuth$Done;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;->f$1:Lru/stalker/anomaly/GoogleAuth$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;->f$1:Lru/stalker/anomaly/GoogleAuth$Done;

    invoke-static {v0, v1}, Lru/stalker/anomaly/GoogleAuth;->lambda$poll$9(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method
