.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModImport$Archive;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Lru/stalker/anomaly/ModLibrary;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$1:Lru/stalker/anomaly/ModImport$Archive;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$2:Ljava/util/List;

    iput-object p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$3:Lru/stalker/anomaly/ModLibrary;

    iput-object p5, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$1:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$2:Ljava/util/List;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$3:Lru/stalker/anomaly/ModLibrary;

    iget-object v4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/ModManager;->lambda$install$45$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)V

    return-void
.end method
