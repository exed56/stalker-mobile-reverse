.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;Landroid/net/Uri;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;->f$0:Lru/stalker/cop/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;->f$0:Lru/stalker/cop/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/LauncherActivity;->lambda$installModZip$85$ru-stalker-cop-LauncherActivity(Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method
