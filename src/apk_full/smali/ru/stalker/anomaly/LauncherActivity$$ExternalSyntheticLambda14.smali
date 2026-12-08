.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Exception;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Exception;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/LauncherActivity;->lambda$verifyArchives$42$ru-stalker-anomaly-LauncherActivity(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Exception;)V

    return-void
.end method
