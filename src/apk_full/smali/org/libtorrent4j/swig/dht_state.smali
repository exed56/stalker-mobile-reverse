.class public Lorg/libtorrent4j/swig/dht_state;
.super Ljava/lang/Object;
.source "dht_state.java"


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 83
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_dht_state()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/libtorrent4j/swig/dht_state;-><init>(JZ)V

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lorg/libtorrent4j/swig/dht_state;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/dht_state;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/dht_state;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    const/4 v2, 0x0

    .line 30
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/dht_state;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/dht_state;->delete()V

    return-wide v0

    .line 28
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Cannot release ownership as memory is not owned"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 79
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_clear(JLorg/libtorrent4j/swig/dht_state;)V

    return-void
.end method

.method public declared-synchronized delete()V
    .locals 5

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 43
    iget-boolean v4, p0, Lorg/libtorrent4j/swig/dht_state;->swigCMemOwn:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 44
    iput-boolean v4, p0, Lorg/libtorrent4j/swig/dht_state;->swigCMemOwn:Z

    .line 45
    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_dht_state(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected finalize()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/dht_state;->delete()V

    return-void
.end method

.method public getNids()Lorg/libtorrent4j/swig/address_sha1_hash_pair_vector;
    .locals 4

    .line 56
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_nids_get(JLorg/libtorrent4j/swig/dht_state;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 57
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/address_sha1_hash_pair_vector;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/address_sha1_hash_pair_vector;-><init>(JZ)V

    return-object v2
.end method

.method public getNodes()Lorg/libtorrent4j/swig/udp_endpoint_vector;
    .locals 4

    .line 65
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_nodes_get(JLorg/libtorrent4j/swig/dht_state;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 66
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/udp_endpoint_vector;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/udp_endpoint_vector;-><init>(JZ)V

    return-object v2
.end method

.method public getNodes6()Lorg/libtorrent4j/swig/udp_endpoint_vector;
    .locals 4

    .line 74
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_nodes6_get(JLorg/libtorrent4j/swig/dht_state;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 75
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/udp_endpoint_vector;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/udp_endpoint_vector;-><init>(JZ)V

    return-object v2
.end method

.method public setNids(Lorg/libtorrent4j/swig/address_sha1_hash_pair_vector;)V
    .locals 6

    .line 52
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/address_sha1_hash_pair_vector;->getCPtr(Lorg/libtorrent4j/swig/address_sha1_hash_pair_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_nids_set(JLorg/libtorrent4j/swig/dht_state;JLorg/libtorrent4j/swig/address_sha1_hash_pair_vector;)V

    return-void
.end method

.method public setNodes(Lorg/libtorrent4j/swig/udp_endpoint_vector;)V
    .locals 6

    .line 61
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/udp_endpoint_vector;->getCPtr(Lorg/libtorrent4j/swig/udp_endpoint_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_nodes_set(JLorg/libtorrent4j/swig/dht_state;JLorg/libtorrent4j/swig/udp_endpoint_vector;)V

    return-void
.end method

.method public setNodes6(Lorg/libtorrent4j/swig/udp_endpoint_vector;)V
    .locals 6

    .line 70
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_state;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/udp_endpoint_vector;->getCPtr(Lorg/libtorrent4j/swig/udp_endpoint_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_state_nodes6_set(JLorg/libtorrent4j/swig/dht_state;JLorg/libtorrent4j/swig/udp_endpoint_vector;)V

    return-void
.end method
