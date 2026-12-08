.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lru/stalker/anomaly/ModLibrary;

.field public final synthetic f$3:Lru/stalker/anomaly/ModLibrary$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;JLru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$0:Lru/stalker/anomaly/ModManager;

    iput-wide p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$1:J

    iput-object p4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$2:Lru/stalker/anomaly/ModLibrary;

    iput-object p5, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$3:Lru/stalker/anomaly/ModLibrary$Mod;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$0:Lru/stalker/anomaly/ModManager;

    iget-wide v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$1:J

    iget-object v3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$2:Lru/stalker/anomaly/ModLibrary;

    iget-object v4, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;->f$3:Lru/stalker/anomaly/ModLibrary$Mod;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ModManager;->lambda$crashBanner$22$ru-stalker-anomaly-ModManager(JLru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;)V

    return-void
.end method
