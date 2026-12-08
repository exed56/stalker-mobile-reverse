.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/cop/UpdateChecker$Info;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/UpdateChecker$Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;->f$0:Lru/stalker/cop/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;->f$1:Lru/stalker/cop/UpdateChecker$Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;->f$0:Lru/stalker/cop/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;->f$1:Lru/stalker/cop/UpdateChecker$Info;

    invoke-virtual {v0, v1}, Lru/stalker/cop/LauncherActivity;->lambda$showUpdateDialog$9$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/UpdateChecker$Info;)V

    return-void
.end method
