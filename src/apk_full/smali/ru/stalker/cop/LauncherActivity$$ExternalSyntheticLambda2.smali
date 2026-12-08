.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:[I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cop/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;->f$2:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cop/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;->f$2:[I

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/LauncherActivity;->lambda$play$94$ru-stalker-cop-LauncherActivity(Ljava/io/File;[I)V

    return-void
.end method
