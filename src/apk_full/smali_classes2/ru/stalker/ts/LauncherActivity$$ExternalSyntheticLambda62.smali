.class public final synthetic Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LauncherActivity;ZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/ts/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;->f$1:Z

    iput-boolean p3, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/ts/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;->f$1:Z

    iget-boolean v2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda62;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/LauncherActivity;->lambda$googleMenu$41$ru-stalker-ts-LauncherActivity(ZZ)V

    return-void
.end method
