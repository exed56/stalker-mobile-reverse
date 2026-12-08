.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/anomaly/ModDeps$Result;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:[I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ModDeps$Result;ZZLjava/io/File;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$1:Lru/stalker/anomaly/ModDeps$Result;

    iput-boolean p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$2:Z

    iput-boolean p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$3:Z

    iput-object p5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$4:Ljava/io/File;

    iput-object p6, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$5:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$1:Lru/stalker/anomaly/ModDeps$Result;

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$2:Z

    iget-boolean v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$3:Z

    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$4:Ljava/io/File;

    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;->f$5:[I

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/LauncherActivity;->lambda$play$97$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ModDeps$Result;ZZLjava/io/File;[I)V

    return-void
.end method
