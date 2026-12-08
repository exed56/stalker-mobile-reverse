.class public final synthetic Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ModsPage;

.field public final synthetic f$1:Lru/stalker/soc/ModDownload$Mod;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/soc/ModsPage;

    iput-object p2, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$1:Lru/stalker/soc/ModDownload$Mod;

    iput-object p3, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/soc/ModsPage;

    iget-object v1, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$1:Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;->f$3:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/soc/ModsPage;->lambda$installBox$28$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
