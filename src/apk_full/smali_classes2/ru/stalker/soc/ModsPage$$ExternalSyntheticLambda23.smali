.class public final synthetic Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ModsPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lru/stalker/soc/ModDownload$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;->f$0:Lru/stalker/soc/ModsPage;

    iput-object p2, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;->f$2:Lru/stalker/soc/ModDownload$Mod;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;->f$0:Lru/stalker/soc/ModsPage;

    iget-object v1, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;->f$2:Lru/stalker/soc/ModDownload$Mod;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/soc/ModsPage;->lambda$installBox$31$ru-stalker-soc-ModsPage(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Landroid/content/DialogInterface;I)V

    return-void
.end method
