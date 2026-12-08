.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$0:Ljava/io/File;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$0:Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;->f$3:Ljava/util/List;

    invoke-static {v0, v1, v2, v3}, Lru/stalker/anomaly/LauncherActivity;->lambda$shopPacksBeforeStart$64(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    return-void
.end method
