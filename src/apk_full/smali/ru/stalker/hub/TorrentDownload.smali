.class public final Lru/stalker/hub/TorrentDownload;
.super Ljava/lang/Object;
.source "TorrentDownload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/TorrentDownload$Listener;,
        Lru/stalker/hub/TorrentDownload$Progress;
    }
.end annotation


# static fields
.field public static final NS_ASSET:Ljava/lang/String; = "ns/NS_OGSR.torrent"

.field public static final NS_HASH:Ljava/lang/String; = "09d362155cc8554db920a9c30ee952f0ed85438a"

.field public static final NS_MAGNET:Ljava/lang/String; = "magnet:?xt=urn:btih:09d362155cc8554db920a9c30ee952f0ed85438a&dn=NS_OGSR&xl=33775951872&tr=https%3A%2F%2Fstalker-mobile.ru%2Fannounce&tr=http%3A%2F%2Fretracker.local%2Fannounce&tr=udp%3A%2F%2Ftracker.opentrackr.org%3A1337%2Fannounce&tr=udp%3A%2F%2Fopen.stealth.si%3A80%2Fannounce&tr=udp%3A%2F%2Ftracker.torrent.eu.org%3A451%2Fannounce&tr=udp%3A%2F%2Fexodus.desync.com%3A6969%2Fannounce&tr=udp%3A%2F%2Fexplodie.org%3A6969%2Fannounce&tr=https%3A%2F%2Ftracker.gbitt.info%3A443%2Fannounce"

.field public static final NS_ROOT:Ljava/lang/String; = "NS_OGSR"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private volatile hash:Ljava/lang/String;

.field private final listener:Lru/stalker/hub/TorrentDownload$Listener;

.field private volatile rootName:Ljava/lang/String;

.field private final saveParent:Ljava/io/File;

.field private final source:Ljava/lang/String;

.field private final stateDir:Ljava/io/File;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final verify:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/hub/TorrentDownload;->hash:Ljava/lang/String;

    const-string v1, "NS_OGSR"

    iput-object v1, p0, Lru/stalker/hub/TorrentDownload;->rootName:Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/hub/TorrentDownload;->ctx:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lru/stalker/hub/TorrentDownload;->stateDir:Ljava/io/File;

    .line 60
    iput-object p3, p0, Lru/stalker/hub/TorrentDownload;->saveParent:Ljava/io/File;

    if-nez p4, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lru/stalker/hub/TorrentDownload;->source:Ljava/lang/String;

    .line 62
    iput-boolean p5, p0, Lru/stalker/hub/TorrentDownload;->verify:Z

    .line 63
    iput-object p6, p0, Lru/stalker/hub/TorrentDownload;->listener:Lru/stalker/hub/TorrentDownload$Listener;

    .line 64
    iput-object p7, p0, Lru/stalker/hub/TorrentDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static stopSeeding(Z)V
    .locals 0

    return-void
.end method


# virtual methods
.method public abort()V
    .locals 2

    .line 78
    iget-object v0, p0, Lru/stalker/hub/TorrentDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public gameDir()Ljava/io/File;
    .locals 3

    .line 74
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/hub/TorrentDownload;->saveParent:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/hub/TorrentDownload;->rootName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public isMain()Z
    .locals 2

    .line 69
    const-string v0, "09d362155cc8554db920a9c30ee952f0ed85438a"

    iget-object v1, p0, Lru/stalker/hub/TorrentDownload;->hash:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public run()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lru/stalker/hub/TorrentDownload;->source:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "asset"

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/hub/TorrentDownload;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_3

    .line 85
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lru/stalker/hub/TorrentDownload;->saveParent:Ljava/io/File;

    const-string v4, "NS_OGSR"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 86
    invoke-static {v2}, Lru/stalker/hub/NsGithub;->spaceNeeded(Ljava/io/File;)J

    move-result-wide v3

    invoke-static {v2}, Lru/stalker/hub/NsGithub;->usable(Ljava/io/File;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v3, v7

    if-lez v9, :cond_3

    cmp-long v7, v5, v7

    if-lez v7, :cond_3

    const-wide/32 v7, 0x12c00000

    add-long/2addr v7, v3

    cmp-long v7, v5, v7

    if-ltz v7, :cond_2

    goto :goto_2

    .line 87
    :cond_2
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    invoke-static {v3, v4, v5, v6, v2}, Lru/stalker/hub/NsGithub;->noSpaceText(JJLjava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_3
    :goto_2
    :try_start_0
    iget-object v2, p0, Lru/stalker/hub/TorrentDownload;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_4

    sget-object v0, Lru/stalker/hub/P2p;->NS:Lru/stalker/hub/P2p$Share;

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_3
    move-object v3, v0

    iget-object v4, p0, Lru/stalker/hub/TorrentDownload;->saveParent:Ljava/io/File;

    iget-object v5, p0, Lru/stalker/hub/TorrentDownload;->stateDir:Ljava/io/File;

    iget-object v0, p0, Lru/stalker/hub/TorrentDownload;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, ""

    goto :goto_4

    :cond_5
    iget-object v0, p0, Lru/stalker/hub/TorrentDownload;->source:Ljava/lang/String;

    :goto_4
    move-object v6, v0

    iget-boolean v7, p0, Lru/stalker/hub/TorrentDownload;->verify:Z

    iget-object v8, p0, Lru/stalker/hub/TorrentDownload;->listener:Lru/stalker/hub/TorrentDownload$Listener;

    iget-object v9, p0, Lru/stalker/hub/TorrentDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static/range {v2 .. v9}, Lru/stalker/hub/P2p;->download(Landroid/content/Context;Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object v0
    :try_end_0
    .catch Lru/stalker/hub/NsGithub$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentInfo;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v1

    invoke-virtual {v1}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/hub/TorrentDownload;->hash:Ljava/lang/String;

    .line 100
    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentInfo;->name()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/TorrentDownload;->rootName:Ljava/lang/String;

    return-void

    :catch_0
    move-exception v0

    .line 96
    iget-object v1, p0, Lru/stalker/hub/TorrentDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_6

    throw v0

    .line 97
    :cond_6
    new-instance v1, Lru/stalker/hub/NsGithub$Fatal;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->explain(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_1
    move-exception v0

    .line 93
    throw v0
.end method
