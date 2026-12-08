.class Lorg/libtorrent4j/SessionManager$1;
.super Ljava/lang/Object;
.source "SessionManager.java"

# interfaces
.implements Lorg/libtorrent4j/AlertListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/libtorrent4j/SessionManager;->fetchMagnet(Ljava/lang/String;ILjava/io/File;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/libtorrent4j/SessionManager;

.field final synthetic val$data:Ljava/util/concurrent/atomic/AtomicReference;

.field final synthetic val$info_hash:Lorg/libtorrent4j/swig/info_hash_t;

.field final synthetic val$signal:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Lorg/libtorrent4j/SessionManager;Lorg/libtorrent4j/swig/info_hash_t;Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 648
    iput-object p1, p0, Lorg/libtorrent4j/SessionManager$1;->this$0:Lorg/libtorrent4j/SessionManager;

    iput-object p2, p0, Lorg/libtorrent4j/SessionManager$1;->val$info_hash:Lorg/libtorrent4j/swig/info_hash_t;

    iput-object p3, p0, Lorg/libtorrent4j/SessionManager$1;->val$data:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p4, p0, Lorg/libtorrent4j/SessionManager$1;->val$signal:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public alert(Lorg/libtorrent4j/alerts/Alert;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/libtorrent4j/alerts/Alert<",
            "*>;)V"
        }
    .end annotation

    .line 656
    move-object v0, p1

    check-cast v0, Lorg/libtorrent4j/alerts/TorrentAlert;

    invoke-virtual {v0}, Lorg/libtorrent4j/alerts/TorrentAlert;->swig()Lorg/libtorrent4j/swig/alert;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/torrent_alert;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/torrent_alert;->getHandle()Lorg/libtorrent4j/swig/torrent_handle;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 657
    invoke-virtual {v1}, Lorg/libtorrent4j/swig/torrent_handle;->is_valid()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/torrent_handle;->info_hash()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    iget-object v2, p0, Lorg/libtorrent4j/SessionManager$1;->val$info_hash:Lorg/libtorrent4j/swig/info_hash_t;

    invoke-virtual {v2}, Lorg/libtorrent4j/swig/info_hash_t;->get_best()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/libtorrent4j/swig/sha1_hash;->ne(Lorg/libtorrent4j/swig/sha1_hash;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 661
    :cond_0
    invoke-interface {p1}, Lorg/libtorrent4j/alerts/Alert;->type()Lorg/libtorrent4j/alerts/AlertType;

    move-result-object v1

    .line 663
    sget-object v2, Lorg/libtorrent4j/alerts/AlertType;->METADATA_RECEIVED:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1, v2}, Lorg/libtorrent4j/alerts/AlertType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 664
    invoke-virtual {v0}, Lorg/libtorrent4j/alerts/TorrentAlert;->handle()Lorg/libtorrent4j/TorrentHandle;

    move-result-object v0

    sget-object v2, Lorg/libtorrent4j/TorrentHandle;->SAVE_INFO_DICT:Lorg/libtorrent4j/swig/resume_data_flags_t;

    invoke-virtual {v0, v2}, Lorg/libtorrent4j/TorrentHandle;->saveResumeData(Lorg/libtorrent4j/swig/resume_data_flags_t;)V

    .line 667
    :cond_1
    sget-object v0, Lorg/libtorrent4j/alerts/AlertType;->SAVE_RESUME_DATA:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1, v0}, Lorg/libtorrent4j/alerts/AlertType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 670
    :try_start_0
    check-cast p1, Lorg/libtorrent4j/alerts/SaveResumeDataAlert;

    invoke-virtual {p1}, Lorg/libtorrent4j/alerts/SaveResumeDataAlert;->params()Lorg/libtorrent4j/AddTorrentParams;

    move-result-object p1

    invoke-virtual {p1}, Lorg/libtorrent4j/AddTorrentParams;->swig()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/libtorrent4j/swig/add_torrent_params;

    .line 671
    invoke-static {p1}, Lorg/libtorrent4j/swig/libtorrent;->write_torrent_file_buf_ex(Lorg/libtorrent4j/swig/add_torrent_params;)Lorg/libtorrent4j/swig/byte_vector;

    move-result-object p1

    .line 672
    iget-object v0, p0, Lorg/libtorrent4j/SessionManager$1;->val$data:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p1}, Lorg/libtorrent4j/Vectors;->byte_vector2bytes(Lorg/libtorrent4j/swig/byte_vector;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 673
    iget-object p1, p0, Lorg/libtorrent4j/SessionManager$1;->val$signal:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 675
    const-string v0, "Error building magnet torrent data"

    invoke-static {v0, p1}, Lorg/libtorrent4j/Log;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 679
    :cond_2
    :goto_0
    sget-object p1, Lorg/libtorrent4j/alerts/AlertType;->METADATA_FAILED:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1, p1}, Lorg/libtorrent4j/alerts/AlertType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 680
    const-string p1, "Error downloading magnet metadata"

    invoke-static {p1}, Lorg/libtorrent4j/Log;->error(Ljava/lang/String;)V

    .line 681
    iget-object p1, p0, Lorg/libtorrent4j/SessionManager$1;->val$signal:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 683
    :cond_3
    sget-object p1, Lorg/libtorrent4j/alerts/AlertType;->SAVE_RESUME_DATA_FAILED:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1, p1}, Lorg/libtorrent4j/alerts/AlertType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 684
    const-string p1, "Error saving resume data"

    invoke-static {p1}, Lorg/libtorrent4j/Log;->error(Ljava/lang/String;)V

    .line 685
    iget-object p1, p0, Lorg/libtorrent4j/SessionManager$1;->val$signal:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_4
    :goto_1
    return-void
.end method

.method public types()[I
    .locals 1

    .line 651
    invoke-static {}, Lorg/libtorrent4j/SessionManager;->access$000()[I

    move-result-object v0

    return-object v0
.end method
