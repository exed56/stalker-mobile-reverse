.class public final synthetic Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/DownloadService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cs/DownloadService;

    iput-object p2, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$4:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cs/DownloadService;

    iget-object v1, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;->f$4:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/cs/DownloadService;->lambda$onStartCommand$1$ru-stalker-cs-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    return-void
.end method
