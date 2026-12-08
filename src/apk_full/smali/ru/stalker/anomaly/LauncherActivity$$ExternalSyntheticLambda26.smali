.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$3:Landroid/app/AlertDialog;

.field public final synthetic f$4:Landroid/widget/ProgressBar;

.field public final synthetic f$5:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$3:Landroid/app/AlertDialog;

    iput-object p5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$4:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$5:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$3:Landroid/app/AlertDialog;

    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$4:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;->f$5:Landroid/widget/TextView;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/LauncherActivity;->lambda$verifyArchives$43$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void
.end method
