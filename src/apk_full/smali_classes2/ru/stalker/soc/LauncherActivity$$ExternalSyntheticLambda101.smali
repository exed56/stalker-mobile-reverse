.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;ZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;->f$1:Z

    iput-boolean p3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;->f$1:Z

    iget-boolean v2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/LauncherActivity;->lambda$googleMenu$42$ru-stalker-soc-LauncherActivity(ZZ)V

    return-void
.end method
