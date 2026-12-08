.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;ZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;->f$0:Lru/stalker/cop/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;->f$1:Z

    iput p3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;->f$0:Lru/stalker/cop/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;->f$1:Z

    iget v2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;->f$2:I

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/LauncherActivity;->lambda$sendRunReport$25$ru-stalker-cop-LauncherActivity(ZI)V

    return-void
.end method
