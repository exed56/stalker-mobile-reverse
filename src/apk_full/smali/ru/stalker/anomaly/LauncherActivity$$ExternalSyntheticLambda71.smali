.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/CrashReporter$Result;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;->f$2:Z

    return-void
.end method


# virtual methods
.method public final done(I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/LauncherActivity;->lambda$sendRunReport$27$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;ZI)V

    return-void
.end method
