.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;->f$1:I

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->lambda$relaunchAfterGameExit$20$ru-stalker-anomaly-LauncherActivity(I)V

    return-void
.end method
