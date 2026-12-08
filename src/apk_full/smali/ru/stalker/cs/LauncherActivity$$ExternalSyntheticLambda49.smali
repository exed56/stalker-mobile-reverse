.class public final synthetic Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LauncherActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LauncherActivity;Landroid/net/Uri;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;->f$0:Lru/stalker/cs/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;->f$0:Lru/stalker/cs/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda49;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/LauncherActivity;->lambda$installModZip$82$ru-stalker-cs-LauncherActivity(Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method
