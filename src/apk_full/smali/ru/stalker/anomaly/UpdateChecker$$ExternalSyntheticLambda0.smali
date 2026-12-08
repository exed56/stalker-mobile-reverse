.class public final synthetic Lru/stalker/anomaly/UpdateChecker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/UpdateChecker$Result;

.field public final synthetic f$1:Lru/stalker/anomaly/UpdateChecker$Info;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/UpdateChecker$Result;Lru/stalker/anomaly/UpdateChecker$Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/UpdateChecker$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/UpdateChecker$Result;

    iput-object p2, p0, Lru/stalker/anomaly/UpdateChecker$$ExternalSyntheticLambda0;->f$1:Lru/stalker/anomaly/UpdateChecker$Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/UpdateChecker$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/UpdateChecker$Result;

    iget-object v1, p0, Lru/stalker/anomaly/UpdateChecker$$ExternalSyntheticLambda0;->f$1:Lru/stalker/anomaly/UpdateChecker$Info;

    invoke-static {v0, v1}, Lru/stalker/anomaly/UpdateChecker;->lambda$checkAsync$0(Lru/stalker/anomaly/UpdateChecker$Result;Lru/stalker/anomaly/UpdateChecker$Info;)V

    return-void
.end method
