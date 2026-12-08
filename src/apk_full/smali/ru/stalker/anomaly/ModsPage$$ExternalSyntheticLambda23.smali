.class public final synthetic Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModsPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lru/stalker/anomaly/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;->f$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;->f$2:Lru/stalker/anomaly/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;->f$0:Lru/stalker/anomaly/ModsPage;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;->f$2:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->lambda$installBox$32$ru-stalker-anomaly-ModsPage(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)V

    return-void
.end method
