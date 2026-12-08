.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModLibrary$Profile;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$1:Lru/stalker/anomaly/ModLibrary$Profile;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$2:Ljava/util/List;

    iput-object p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$1:Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$2:Ljava/util/List;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/ModManager;->lambda$buildMenu$30$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
