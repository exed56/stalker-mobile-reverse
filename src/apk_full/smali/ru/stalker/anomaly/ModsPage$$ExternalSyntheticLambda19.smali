.class public final synthetic Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/ModsPage$Stars$OnRate;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModsPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lru/stalker/anomaly/ModDownload$Installed;

.field public final synthetic f$3:Lru/stalker/anomaly/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModsPage;Landroid/widget/TextView;Lru/stalker/anomaly/ModDownload$Installed;Lru/stalker/anomaly/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$2:Lru/stalker/anomaly/ModDownload$Installed;

    iput-object p4, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$3:Lru/stalker/anomaly/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final rated(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/anomaly/ModsPage;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$2:Lru/stalker/anomaly/ModDownload$Installed;

    iget-object v3, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;->f$3:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/ModsPage;->lambda$myRatingBox$39$ru-stalker-anomaly-ModsPage(Landroid/widget/TextView;Lru/stalker/anomaly/ModDownload$Installed;Lru/stalker/anomaly/ModDownload$Mod;I)V

    return-void
.end method
