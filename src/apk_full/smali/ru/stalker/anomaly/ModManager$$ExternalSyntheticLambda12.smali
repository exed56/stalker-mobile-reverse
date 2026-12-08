.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lru/stalker/anomaly/ModDownload$Mod;

.field public final synthetic f$3:Lru/stalker/anomaly/ModLibrary;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Landroid/net/Uri;Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModLibrary;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$2:Lru/stalker/anomaly/ModDownload$Mod;

    iput-object p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$3:Lru/stalker/anomaly/ModLibrary;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$2:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;->f$3:Lru/stalker/anomaly/ModLibrary;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/ModManager;->lambda$importForCatalog$53$ru-stalker-anomaly-ModManager(Landroid/net/Uri;Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModLibrary;)V

    return-void
.end method
