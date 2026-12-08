.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;ZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;->f$1:Z

    iput p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;->f$1:Z

    iget v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;->f$2:I

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/LauncherActivity;->lambda$sendRunReport$26$ru-stalker-anomaly-LauncherActivity(ZI)V

    return-void
.end method
