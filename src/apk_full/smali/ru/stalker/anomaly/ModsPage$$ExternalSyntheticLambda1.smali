.class public final synthetic Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModsPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lru/stalker/anomaly/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModsPage;ZLru/stalker/anomaly/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ModsPage;

    iput-boolean p2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;->f$2:Lru/stalker/anomaly/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ModsPage;

    iget-boolean v1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;->f$2:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/ModsPage;->lambda$catalogBox$25$ru-stalker-anomaly-ModsPage(ZLru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V

    return-void
.end method
