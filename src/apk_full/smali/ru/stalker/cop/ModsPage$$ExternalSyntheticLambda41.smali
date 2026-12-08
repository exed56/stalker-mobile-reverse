.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lru/stalker/cop/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;->f$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;->f$2:Lru/stalker/cop/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;->f$0:Lru/stalker/cop/ModsPage;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;->f$2:Lru/stalker/cop/ModDownload$Mod;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/ModsPage;->lambda$installBox$33$ru-stalker-cop-ModsPage(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)V

    return-void
.end method
