.class public final synthetic Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/ModsPage;

.field public final synthetic f$1:Lru/stalker/ns/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/ModsPage;Lru/stalker/ns/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/ns/ModsPage;

    iput-object p2, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda19;->f$1:Lru/stalker/ns/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/ns/ModsPage;

    iget-object v1, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda19;->f$1:Lru/stalker/ns/ModDownload$Mod;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ns/ModsPage;->lambda$detail$15$ru-stalker-ns-ModsPage(Lru/stalker/ns/ModDownload$Mod;Landroid/view/View;)V

    return-void
.end method
