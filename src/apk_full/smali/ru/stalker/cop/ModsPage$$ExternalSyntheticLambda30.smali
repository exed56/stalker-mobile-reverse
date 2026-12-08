.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:Lru/stalker/cop/ModDownload$DownloadLink;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$DownloadLink;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;->f$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;->f$1:Lru/stalker/cop/ModDownload$DownloadLink;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;->f$0:Lru/stalker/cop/ModsPage;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;->f$1:Lru/stalker/cop/ModDownload$DownloadLink;

    invoke-virtual {v0, v1, p1}, Lru/stalker/cop/ModsPage;->lambda$manualInstallBox$23$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$DownloadLink;Landroid/view/View;)V

    return-void
.end method
