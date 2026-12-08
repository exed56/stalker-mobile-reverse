.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lru/stalker/anomaly/ModLibrary$Profile;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$2:Lru/stalker/anomaly/ModLibrary$Profile;

    iput-object p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$3:Ljava/util/List;

    iput-object p5, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$5:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$2:Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$3:Ljava/util/List;

    iget-object v4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;->f$5:Z

    move-object v6, p1

    move v7, p2

    invoke-virtual/range {v0 .. v7}, Lru/stalker/anomaly/ModManager;->lambda$buildMenu$32$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
