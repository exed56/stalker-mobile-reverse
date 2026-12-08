.class public final synthetic Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/DownloadService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$0:Lru/stalker/cop/DownloadService;

    iput-object p2, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$6:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$0:Lru/stalker/cop/DownloadService;

    iget-object v1, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;->f$6:Landroid/content/SharedPreferences;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/DownloadService;->lambda$onStartCommand$1$ru-stalker-cop-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    return-void
.end method
