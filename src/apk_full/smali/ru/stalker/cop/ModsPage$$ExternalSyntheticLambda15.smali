.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:Lru/stalker/cop/ModApi$Stat;

.field public final synthetic f$2:Lru/stalker/cop/ModDownload$Mod;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModApi$Stat;Lru/stalker/cop/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$1:Lru/stalker/cop/ModApi$Stat;

    iput-object p3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$2:Lru/stalker/cop/ModDownload$Mod;

    iput-object p4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$3:Ljava/lang/String;

    iput p5, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$0:Lru/stalker/cop/ModsPage;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$1:Lru/stalker/cop/ModApi$Stat;

    iget-object v2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$2:Lru/stalker/cop/ModDownload$Mod;

    iget-object v3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$3:Ljava/lang/String;

    iget v4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/cop/ModsPage;->lambda$myRatingBox$38$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModApi$Stat;Lru/stalker/cop/ModDownload$Mod;Ljava/lang/String;I)V

    return-void
.end method
