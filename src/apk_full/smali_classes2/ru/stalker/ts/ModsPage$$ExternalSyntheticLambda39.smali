.class public final synthetic Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ModsPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lru/stalker/ts/ModDownload$Mod;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ModsPage;ZLru/stalker/ts/ModDownload$Mod;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$0:Lru/stalker/ts/ModsPage;

    iput-boolean p2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$1:Z

    iput-object p3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$2:Lru/stalker/ts/ModDownload$Mod;

    iput-object p4, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$0:Lru/stalker/ts/ModsPage;

    iget-boolean v1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$1:Z

    iget-object v2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$2:Lru/stalker/ts/ModDownload$Mod;

    iget-object v3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda39;->f$3:Ljava/io/File;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ts/ModsPage;->lambda$installBox$32$ru-stalker-ts-ModsPage(ZLru/stalker/ts/ModDownload$Mod;Ljava/io/File;)V

    return-void
.end method
