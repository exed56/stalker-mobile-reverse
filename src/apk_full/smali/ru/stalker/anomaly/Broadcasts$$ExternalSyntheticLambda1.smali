.class public final synthetic Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Lru/stalker/anomaly/Broadcasts$Result;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lru/stalker/anomaly/Broadcasts$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;->f$2:Lru/stalker/anomaly/Broadcasts$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;->f$1:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/anomaly/Broadcasts$$ExternalSyntheticLambda1;->f$2:Lru/stalker/anomaly/Broadcasts$Result;

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/Broadcasts;->lambda$fetchAsync$1(Landroid/content/Context;Landroid/os/Handler;Lru/stalker/anomaly/Broadcasts$Result;)V

    return-void
.end method
