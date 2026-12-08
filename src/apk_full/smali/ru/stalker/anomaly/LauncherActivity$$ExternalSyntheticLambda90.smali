.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/widget/ProgressBar;

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/widget/TextView;

.field public final synthetic f$6:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;IILandroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$2:Landroid/widget/ProgressBar;

    iput p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$3:I

    iput p5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$4:I

    iput-object p6, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$5:Landroid/widget/TextView;

    iput-object p7, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$6:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$2:Landroid/widget/ProgressBar;

    iget v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$3:I

    iget v4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$4:I

    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$5:Landroid/widget/TextView;

    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;->f$6:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lru/stalker/anomaly/LauncherActivity;->lambda$verifyArchives$39(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;IILandroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
