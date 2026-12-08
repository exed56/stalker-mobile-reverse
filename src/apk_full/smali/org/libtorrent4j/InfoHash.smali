.class public Lorg/libtorrent4j/InfoHash;
.super Lorg/libtorrent4j/SwigObject;
.source "InfoHash.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/SwigObject<",
        "Lorg/libtorrent4j/swig/info_hash_t;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    new-instance v0, Lorg/libtorrent4j/swig/info_hash_t;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/info_hash_t;-><init>()V

    invoke-direct {p0, v0}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/info_hash_t;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getBest()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 45
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/InfoHash;->h:Ljava/lang/Object;

    check-cast v1, Lorg/libtorrent4j/swig/info_hash_t;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/info_hash_t;->get_best()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public getV1()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 49
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    iget-object v1, p0, Lorg/libtorrent4j/InfoHash;->h:Ljava/lang/Object;

    check-cast v1, Lorg/libtorrent4j/swig/info_hash_t;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/info_hash_t;->getV1()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public hasV1()Z
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/libtorrent4j/InfoHash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/info_hash_t;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/info_hash_t;->has_v1()Z

    move-result v0

    return v0
.end method

.method public hasV2()Z
    .locals 1

    .line 41
    iget-object v0, p0, Lorg/libtorrent4j/InfoHash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/info_hash_t;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/info_hash_t;->has_v2()Z

    move-result v0

    return v0
.end method
