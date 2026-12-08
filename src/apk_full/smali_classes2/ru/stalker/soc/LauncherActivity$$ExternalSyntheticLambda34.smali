.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;ZLjava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;->f$1:Z

    iput-object p3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;->f$1:Z

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/LauncherActivity;->lambda$startDirSearch$33$ru-stalker-soc-LauncherActivity(ZLjava/io/File;)V

    return-void
.end method
