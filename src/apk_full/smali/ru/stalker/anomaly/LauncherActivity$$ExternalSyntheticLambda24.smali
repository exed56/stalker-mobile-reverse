.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/GoogleAuth$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;ZZLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$2:Z

    iput-boolean p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$3:Z

    iput-object p5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$2:Z

    iget-boolean v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$3:Z

    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;->f$4:Ljava/lang/String;

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-virtual/range {v0 .. v8}, Lru/stalker/anomaly/LauncherActivity;->lambda$googleRun$55$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
