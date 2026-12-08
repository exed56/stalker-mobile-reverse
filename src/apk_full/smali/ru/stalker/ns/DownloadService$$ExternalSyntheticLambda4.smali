.class public final synthetic Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/DownloadService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Z

.field public final synthetic f$6:Landroid/content/SharedPreferences;

.field public final synthetic f$7:Ljava/lang/String;

.field public final synthetic f$8:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZLandroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$0:Lru/stalker/ns/DownloadService;

    iput-object p2, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$4:Z

    iput-boolean p6, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$5:Z

    iput-object p7, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$6:Landroid/content/SharedPreferences;

    iput-object p8, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$7:Ljava/lang/String;

    iput-object p9, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$8:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$0:Lru/stalker/ns/DownloadService;

    iget-object v1, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$4:Z

    iget-boolean v5, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$5:Z

    iget-object v6, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$6:Landroid/content/SharedPreferences;

    iget-object v7, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$7:Ljava/lang/String;

    iget-object v8, p0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;->f$8:Ljava/lang/String;

    invoke-virtual/range {v0 .. v8}, Lru/stalker/ns/DownloadService;->lambda$onStartCommand$1$ru-stalker-ns-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZLandroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
