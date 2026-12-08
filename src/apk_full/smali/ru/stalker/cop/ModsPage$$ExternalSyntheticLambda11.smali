.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModDownload$Mod;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModDownload$Mod;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/ModDownload$Mod;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/ModDownload$Mod;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;->f$1:Ljava/util/List;

    invoke-static {v0, v1}, Lru/stalker/cop/ModsPage;->lambda$partsList$37(Lru/stalker/cop/ModDownload$Mod;Ljava/util/List;)V

    return-void
.end method
