.class public final synthetic Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ModsPage;

.field public final synthetic f$1:Lru/stalker/ts/ModApi$Stat;

.field public final synthetic f$2:Lru/stalker/ts/ModDownload$Mod;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ModsPage;Lru/stalker/ts/ModApi$Stat;Lru/stalker/ts/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/ts/ModsPage;

    iput-object p2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$1:Lru/stalker/ts/ModApi$Stat;

    iput-object p3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$2:Lru/stalker/ts/ModDownload$Mod;

    iput-object p4, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$3:Ljava/lang/String;

    iput p5, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/ts/ModsPage;

    iget-object v1, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$1:Lru/stalker/ts/ModApi$Stat;

    iget-object v2, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$2:Lru/stalker/ts/ModDownload$Mod;

    iget-object v3, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$3:Ljava/lang/String;

    iget v4, p0, Lru/stalker/ts/ModsPage$$ExternalSyntheticLambda24;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/ts/ModsPage;->lambda$myRatingBox$38$ru-stalker-ts-ModsPage(Lru/stalker/ts/ModApi$Stat;Lru/stalker/ts/ModDownload$Mod;Ljava/lang/String;I)V

    return-void
.end method
