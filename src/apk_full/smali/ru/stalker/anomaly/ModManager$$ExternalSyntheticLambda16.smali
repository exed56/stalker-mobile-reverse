.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lru/stalker/anomaly/ModLibrary;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;->f$2:Lru/stalker/anomaly/ModLibrary;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;->f$2:Lru/stalker/anomaly/ModLibrary;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/ModManager;->lambda$newBuildCard$33$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)V

    return-void
.end method
