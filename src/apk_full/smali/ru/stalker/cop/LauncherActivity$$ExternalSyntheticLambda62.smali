.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/cop/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$2:Ljava/util/List;

    iput-boolean p4, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/cop/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$2:Ljava/util/List;

    iget-boolean v3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/LauncherActivity;->lambda$onBroadcasts$6$ru-stalker-cop-LauncherActivity(Landroid/content/Context;Ljava/util/List;Z)V

    return-void
.end method
