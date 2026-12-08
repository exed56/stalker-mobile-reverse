.class public final synthetic Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/ModsPage$Stars$OnRate;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/ModsPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lru/stalker/ns/ModDownload$Installed;

.field public final synthetic f$3:Lru/stalker/ns/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/ModsPage;Landroid/widget/TextView;Lru/stalker/ns/ModDownload$Installed;Lru/stalker/ns/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ns/ModsPage;

    iput-object p2, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$2:Lru/stalker/ns/ModDownload$Installed;

    iput-object p4, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$3:Lru/stalker/ns/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final rated(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ns/ModsPage;

    iget-object v1, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$2:Lru/stalker/ns/ModDownload$Installed;

    iget-object v3, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda10;->f$3:Lru/stalker/ns/ModDownload$Mod;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ns/ModsPage;->lambda$myRatingBox$37$ru-stalker-ns-ModsPage(Landroid/widget/TextView;Lru/stalker/ns/ModDownload$Installed;Lru/stalker/ns/ModDownload$Mod;I)V

    return-void
.end method
