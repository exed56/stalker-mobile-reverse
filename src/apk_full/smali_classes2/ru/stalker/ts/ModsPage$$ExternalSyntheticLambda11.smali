.class public final synthetic Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/ModsPage$Stars$OnRate;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ModsPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lru/stalker/ts/ModDownload$Installed;

.field public final synthetic f$3:Lru/stalker/ts/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ModsPage;Landroid/widget/TextView;Lru/stalker/ts/ModDownload$Installed;Lru/stalker/ts/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/ts/ModsPage;

    iput-object p2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$2:Lru/stalker/ts/ModDownload$Installed;

    iput-object p4, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$3:Lru/stalker/ts/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final rated(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/ts/ModsPage;

    iget-object v1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$2:Lru/stalker/ts/ModDownload$Installed;

    iget-object v3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda11;->f$3:Lru/stalker/ts/ModDownload$Mod;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ts/ModsPage;->lambda$myRatingBox$40$ru-stalker-ts-ModsPage(Landroid/widget/TextView;Lru/stalker/ts/ModDownload$Installed;Lru/stalker/ts/ModDownload$Mod;I)V

    return-void
.end method
