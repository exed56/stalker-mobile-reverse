.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModLibrary$Mod;

.field public final synthetic f$2:Lru/stalker/anomaly/ModCheck$Report;

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Mod;Lru/stalker/anomaly/ModCheck$Report;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$1:Lru/stalker/anomaly/ModLibrary$Mod;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$2:Lru/stalker/anomaly/ModCheck$Report;

    iput-wide p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$3:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$1:Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$2:Lru/stalker/anomaly/ModCheck$Report;

    iget-wide v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;->f$3:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/ModManager;->lambda$recheck$0$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Mod;Lru/stalker/anomaly/ModCheck$Report;J)V

    return-void
.end method
