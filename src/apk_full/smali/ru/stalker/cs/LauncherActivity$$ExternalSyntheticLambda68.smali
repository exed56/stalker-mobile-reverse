.class public final synthetic Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:[I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LauncherActivity;ZLjava/io/File;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$0:Lru/stalker/cs/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$1:Z

    iput-object p3, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$3:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$0:Lru/stalker/cs/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$1:Z

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda68;->f$3:[I

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cs/LauncherActivity;->lambda$play$90$ru-stalker-cs-LauncherActivity(ZLjava/io/File;[I)V

    return-void
.end method
