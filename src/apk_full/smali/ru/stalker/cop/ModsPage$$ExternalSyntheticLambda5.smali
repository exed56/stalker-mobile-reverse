.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/ModsPage$Stars$OnRate;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lru/stalker/cop/ModDownload$Installed;

.field public final synthetic f$3:Lru/stalker/cop/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;Landroid/widget/TextView;Lru/stalker/cop/ModDownload$Installed;Lru/stalker/cop/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$2:Lru/stalker/cop/ModDownload$Installed;

    iput-object p4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$3:Lru/stalker/cop/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final rated(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cop/ModsPage;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$2:Lru/stalker/cop/ModDownload$Installed;

    iget-object v3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;->f$3:Lru/stalker/cop/ModDownload$Mod;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cop/ModsPage;->lambda$myRatingBox$40$ru-stalker-cop-ModsPage(Landroid/widget/TextView;Lru/stalker/cop/ModDownload$Installed;Lru/stalker/cop/ModDownload$Mod;I)V

    return-void
.end method
