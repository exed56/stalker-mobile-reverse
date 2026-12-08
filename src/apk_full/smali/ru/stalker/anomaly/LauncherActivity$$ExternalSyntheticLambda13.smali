.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lru/stalker/anomaly/ArchiveCheck$Result;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/concurrent/atomic/AtomicBoolean;Lru/stalker/anomaly/ArchiveCheck$Result;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$2:Lru/stalker/anomaly/ArchiveCheck$Result;

    iput-object p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$2:Lru/stalker/anomaly/ArchiveCheck$Result;

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;->f$3:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/LauncherActivity;->lambda$verifyArchives$41$ru-stalker-anomaly-LauncherActivity(Ljava/util/concurrent/atomic/AtomicBoolean;Lru/stalker/anomaly/ArchiveCheck$Result;Landroid/app/AlertDialog;)V

    return-void
.end method
