.class Lru/stalker/hub/P2p$2;
.super Ljava/lang/Object;
.source "P2p.java"

# interfaces
.implements Lorg/libtorrent4j/AlertListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/P2p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 748
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public alert(Lorg/libtorrent4j/alerts/Alert;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/libtorrent4j/alerts/Alert<",
            "*>;)V"
        }
    .end annotation

    .line 755
    invoke-interface {p1}, Lorg/libtorrent4j/alerts/Alert;->type()Lorg/libtorrent4j/alerts/AlertType;

    move-result-object v0

    .line 756
    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->SAVE_RESUME_DATA:Lorg/libtorrent4j/alerts/AlertType;

    const-string v2, "StalkerP2p"

    if-ne v0, v1, :cond_1

    .line 757
    check-cast p1, Lorg/libtorrent4j/alerts/SaveResumeDataAlert;

    .line 758
    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/SaveResumeDataAlert;->handle()Lorg/libtorrent4j/TorrentHandle;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentHandle;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v0

    invoke-virtual {v0}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object v0

    .line 759
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetentries()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/hub/P2p$Entry;

    if-eqz v1, :cond_0

    .line 760
    iget-boolean v3, v1, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    if-nez v3, :cond_0

    .line 762
    :try_start_0
    new-instance v3, Ljava/io/File;

    iget-object v1, v1, Lru/stalker/hub/P2p$Entry;->stateDir:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".resume"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/SaveResumeDataAlert;->params()Lorg/libtorrent4j/AddTorrentParams;

    move-result-object p1

    invoke-static {p1}, Lorg/libtorrent4j/AddTorrentParams;->writeResumeDataBuf(Lorg/libtorrent4j/AddTorrentParams;)[B

    move-result-object p1

    invoke-static {v3, p1}, Lru/stalker/hub/P2p;->writeAtomic(Ljava/io/File;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 764
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "resume not saved: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    :cond_0
    :goto_0
    invoke-static {v0}, Lru/stalker/hub/P2p;->-$$Nest$smdoneResume(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 768
    :cond_1
    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->SAVE_RESUME_DATA_FAILED:Lorg/libtorrent4j/alerts/AlertType;

    if-ne v0, v1, :cond_2

    .line 769
    check-cast p1, Lorg/libtorrent4j/alerts/TorrentAlert;

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/TorrentAlert;->handle()Lorg/libtorrent4j/TorrentHandle;

    move-result-object p1

    invoke-virtual {p1}, Lorg/libtorrent4j/TorrentHandle;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object p1

    invoke-virtual {p1}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$smdoneResume(Ljava/lang/String;)V

    return-void

    .line 770
    :cond_2
    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->FILE_ERROR:Lorg/libtorrent4j/alerts/AlertType;

    if-ne v0, v1, :cond_4

    .line 771
    check-cast p1, Lorg/libtorrent4j/alerts/FileErrorAlert;

    .line 772
    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/FileErrorAlert;->handle()Lorg/libtorrent4j/TorrentHandle;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/hub/P2p;->-$$Nest$smentryOf(Lorg/libtorrent4j/TorrentHandle;)Lru/stalker/hub/P2p$Entry;

    move-result-object v0

    .line 773
    const-string v1, ": "

    if-eqz v0, :cond_3

    iget-boolean v3, v0, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    if-eqz v3, :cond_3

    .line 775
    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/FileErrorAlert;->filename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/FileErrorAlert;->error()Lorg/libtorrent4j/ErrorCode;

    move-result-object p1

    invoke-virtual {p1}, Lorg/libtorrent4j/ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "seed file error "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetbroken()Ljava/util/Set;

    move-result-object p1

    iget-object v0, v0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v0, v0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 777
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void

    .line 779
    :cond_3
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/FileErrorAlert;->filename()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/FileErrorAlert;->error()Lorg/libtorrent4j/ErrorCode;

    move-result-object p1

    invoke-virtual {p1}, Lorg/libtorrent4j/ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u043f\u0438\u0441\u0438 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$sfputfatal(Ljava/lang/String;)V

    return-void

    .line 781
    :cond_4
    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->TORRENT_ERROR:Lorg/libtorrent4j/alerts/AlertType;

    if-ne v0, v1, :cond_6

    .line 782
    check-cast p1, Lorg/libtorrent4j/alerts/TorrentErrorAlert;

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/TorrentErrorAlert;->handle()Lorg/libtorrent4j/TorrentHandle;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/hub/P2p;->-$$Nest$smentryOf(Lorg/libtorrent4j/TorrentHandle;)Lru/stalker/hub/P2p$Entry;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 783
    iget-boolean v1, v0, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    if-eqz v1, :cond_5

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetbroken()Ljava/util/Set;

    move-result-object p1

    iget-object v0, v0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v0, v0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void

    .line 784
    :cond_5
    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/TorrentErrorAlert;->error()Lorg/libtorrent4j/ErrorCode;

    move-result-object p1

    invoke-virtual {p1}, Lorg/libtorrent4j/ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$sfputfatal(Ljava/lang/String;)V

    return-void

    .line 785
    :cond_6
    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->HASH_FAILED:Lorg/libtorrent4j/alerts/AlertType;

    if-ne v0, v1, :cond_8

    .line 786
    check-cast p1, Lorg/libtorrent4j/alerts/HashFailedAlert;

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/HashFailedAlert;->handle()Lorg/libtorrent4j/TorrentHandle;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$smentryOf(Lorg/libtorrent4j/TorrentHandle;)Lru/stalker/hub/P2p$Entry;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 787
    iget-boolean v0, p1, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    if-eqz v0, :cond_7

    .line 789
    iget-object v0, p1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v0, v0, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "seed hash failed: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetbroken()Ljava/util/Set;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object p1, p1, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 791
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void

    .line 793
    :cond_7
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgethashFails()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$sfputhashFails(I)V

    :cond_8
    :goto_1
    return-void
.end method

.method public types()[I
    .locals 5

    .line 750
    sget-object v0, Lorg/libtorrent4j/alerts/AlertType;->SAVE_RESUME_DATA:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v0}, Lorg/libtorrent4j/alerts/AlertType;->swig()I

    move-result v0

    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->SAVE_RESUME_DATA_FAILED:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->swig()I

    move-result v1

    sget-object v2, Lorg/libtorrent4j/alerts/AlertType;->FILE_ERROR:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v2}, Lorg/libtorrent4j/alerts/AlertType;->swig()I

    move-result v2

    sget-object v3, Lorg/libtorrent4j/alerts/AlertType;->TORRENT_ERROR:Lorg/libtorrent4j/alerts/AlertType;

    .line 751
    invoke-virtual {v3}, Lorg/libtorrent4j/alerts/AlertType;->swig()I

    move-result v3

    sget-object v4, Lorg/libtorrent4j/alerts/AlertType;->HASH_FAILED:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v4}, Lorg/libtorrent4j/alerts/AlertType;->swig()I

    move-result v4

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    return-object v0
.end method
