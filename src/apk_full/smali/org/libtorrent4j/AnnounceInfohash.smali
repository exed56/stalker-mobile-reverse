.class public final Lorg/libtorrent4j/AnnounceInfohash;
.super Lorg/libtorrent4j/SwigObject;
.source "AnnounceInfohash.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/SwigObject<",
        "Lorg/libtorrent4j/swig/announce_infohash;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/announce_infohash;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public fails()S
    .locals 1

    .line 32
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceInfohash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_infohash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_infohash;->getFails()S

    move-result v0

    return v0
.end method

.method public isWorking()Z
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceInfohash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_infohash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_infohash;->getFails()S

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public message()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceInfohash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_infohash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_infohash;->getMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updating()Z
    .locals 1

    .line 41
    iget-object v0, p0, Lorg/libtorrent4j/AnnounceInfohash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/announce_infohash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/announce_infohash;->getUpdating()Z

    move-result v0

    return v0
.end method
