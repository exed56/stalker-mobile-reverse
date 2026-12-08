.class public final synthetic Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ModsPage;

.field public final synthetic f$1:Lru/stalker/ts/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ModsPage;Lru/stalker/ts/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/ts/ModsPage;

    iput-object p2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda26;->f$1:Lru/stalker/ts/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/ts/ModsPage;

    iget-object v1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda26;->f$1:Lru/stalker/ts/ModDownload$Mod;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ts/ModsPage;->lambda$card$11$ru-stalker-ts-ModsPage(Lru/stalker/ts/ModDownload$Mod;Landroid/view/View;)V

    return-void
.end method
