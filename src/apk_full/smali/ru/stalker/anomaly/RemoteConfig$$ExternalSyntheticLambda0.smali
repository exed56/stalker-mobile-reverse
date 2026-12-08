.class public final synthetic Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;Landroid/os/Handler;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;->f$2:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    iget-object v2, p0, Lru/stalker/anomaly/RemoteConfig$$ExternalSyntheticLambda0;->f$2:Landroid/os/Handler;

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/RemoteConfig;->lambda$refreshAsync$0(Landroid/content/Context;Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-void
.end method
