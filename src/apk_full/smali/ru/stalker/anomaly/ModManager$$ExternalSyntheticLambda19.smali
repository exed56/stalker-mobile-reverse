.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModLibrary;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Lru/stalker/anomaly/ModLibrary$Profile;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$1:Lru/stalker/anomaly/ModLibrary;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$2:Ljava/util/List;

    iput-object p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$3:Lru/stalker/anomaly/ModLibrary$Profile;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$1:Lru/stalker/anomaly/ModLibrary;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$2:Ljava/util/List;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;->f$3:Lru/stalker/anomaly/ModLibrary$Profile;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/ModManager;->lambda$buildCard$27$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Landroid/view/View;)V

    return-void
.end method
