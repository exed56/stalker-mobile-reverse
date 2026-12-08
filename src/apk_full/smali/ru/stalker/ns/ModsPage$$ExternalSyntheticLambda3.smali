.class public final synthetic Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/ModsPage;

.field public final synthetic f$1:Lru/stalker/ns/ModApi$Stat;

.field public final synthetic f$2:Lru/stalker/ns/ModDownload$Mod;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/ModsPage;Lru/stalker/ns/ModApi$Stat;Lru/stalker/ns/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$0:Lru/stalker/ns/ModsPage;

    iput-object p2, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$1:Lru/stalker/ns/ModApi$Stat;

    iput-object p3, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$2:Lru/stalker/ns/ModDownload$Mod;

    iput-object p4, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iput p5, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$0:Lru/stalker/ns/ModsPage;

    iget-object v1, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$1:Lru/stalker/ns/ModApi$Stat;

    iget-object v2, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$2:Lru/stalker/ns/ModDownload$Mod;

    iget-object v3, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iget v4, p0, Lru/stalker/ns/ModsPage$$ExternalSyntheticLambda3;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/ns/ModsPage;->lambda$myRatingBox$35$ru-stalker-ns-ModsPage(Lru/stalker/ns/ModApi$Stat;Lru/stalker/ns/ModDownload$Mod;Ljava/lang/String;I)V

    return-void
.end method
