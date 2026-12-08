.class public final synthetic Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ModsPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lru/stalker/ts/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ModsPage;Ljava/io/File;Lru/stalker/ts/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ts/ModsPage;

    iput-object p2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;->f$2:Lru/stalker/ts/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ts/ModsPage;

    iget-object v1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda42;->f$2:Lru/stalker/ts/ModDownload$Mod;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/ModsPage;->lambda$installBox$33$ru-stalker-ts-ModsPage(Ljava/io/File;Lru/stalker/ts/ModDownload$Mod;)V

    return-void
.end method
