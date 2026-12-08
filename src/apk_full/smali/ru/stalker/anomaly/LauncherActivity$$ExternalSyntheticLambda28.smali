.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;IJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;->f$1:I

    iput-wide p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;->f$1:I

    iget-wide v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;->f$2:J

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/LauncherActivity;->lambda$refreshShopTile$61$ru-stalker-anomaly-LauncherActivity(IJ)V

    return-void
.end method
