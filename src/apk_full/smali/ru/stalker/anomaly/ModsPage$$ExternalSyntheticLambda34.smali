.class public final synthetic Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModsPage;

.field public final synthetic f$1:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModsPage;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;->f$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;->f$1:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;->f$0:Lru/stalker/anomaly/ModsPage;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;->f$1:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModsPage;->lambda$loadStats$7$ru-stalker-anomaly-ModsPage(Ljava/util/Map;)V

    return-void
.end method
