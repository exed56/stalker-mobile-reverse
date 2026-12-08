.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lru/stalker/cop/ModDownload$Mod;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;ZLru/stalker/cop/ModDownload$Mod;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$0:Lru/stalker/cop/ModsPage;

    iput-boolean p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$1:Z

    iput-object p3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$2:Lru/stalker/cop/ModDownload$Mod;

    iput-object p4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$0:Lru/stalker/cop/ModsPage;

    iget-boolean v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$1:Z

    iget-object v2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$2:Lru/stalker/cop/ModDownload$Mod;

    iget-object v3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;->f$3:Ljava/io/File;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/ModsPage;->lambda$installBox$32$ru-stalker-cop-ModsPage(ZLru/stalker/cop/ModDownload$Mod;Ljava/io/File;)V

    return-void
.end method
