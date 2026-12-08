.class public final synthetic Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModsPage;

.field public final synthetic f$1:Lru/stalker/anomaly/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;->f$1:Lru/stalker/anomaly/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/ModsPage;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;->f$1:Lru/stalker/anomaly/ModDownload$Mod;

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/ModsPage;->lambda$catalogBox$26$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/net/Uri;)V

    return-void
.end method
