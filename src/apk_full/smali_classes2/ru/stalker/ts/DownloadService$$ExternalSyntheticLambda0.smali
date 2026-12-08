.class public final synthetic Lru/stalker/ts/DownloadService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/GameDownload;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/GameDownload;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/DownloadService$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ts/GameDownload;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/DownloadService$$ExternalSyntheticLambda0;->f$0:Lru/stalker/ts/GameDownload;

    invoke-virtual {v0}, Lru/stalker/ts/GameDownload;->abort()V

    return-void
.end method
