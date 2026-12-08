.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lru/stalker/anomaly/ModLibrary$Profile;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$2:Lru/stalker/anomaly/ModLibrary$Profile;

    iput-boolean p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$3:Z

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$2:Lru/stalker/anomaly/ModLibrary$Profile;

    iget-boolean v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/ModManager;->lambda$buildCard$28$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;ZLandroid/view/View;)Z

    move-result p1

    return p1
.end method
