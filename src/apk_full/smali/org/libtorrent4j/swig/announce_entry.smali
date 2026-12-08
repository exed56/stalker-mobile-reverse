.class public Lorg/libtorrent4j/swig/announce_entry;
.super Ljava/lang/Object;
.source "announce_entry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libtorrent4j/swig/announce_entry$tracker_source;
    }
.end annotation


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 52
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_announce_entry__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/libtorrent4j/swig/announce_entry;-><init>(JZ)V

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 117
    invoke-static {p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_announce_entry__SWIG_2(Ljava/lang/String;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/announce_entry;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/announce_entry;)V
    .locals 2

    .line 56
    invoke-static {p1}, Lorg/libtorrent4j/swig/announce_entry;->getCPtr(Lorg/libtorrent4j/swig/announce_entry;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_announce_entry__SWIG_1(JLorg/libtorrent4j/swig/announce_entry;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/announce_entry;-><init>(JZ)V

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/announce_entry;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/announce_entry;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    const/4 v2, 0x0

    .line 30
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/announce_entry;->delete()V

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
.method public declared-synchronized delete()V
    .locals 5

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 43
    iget-boolean v4, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCMemOwn:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 44
    iput-boolean v4, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCMemOwn:Z

    .line 45
    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_announce_entry(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J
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
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/announce_entry;->delete()V

    return-void
.end method

.method public getEndpoints()Lorg/libtorrent4j/swig/announce_endpoint_vector;
    .locals 4

    .line 80
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_endpoints_get(JLorg/libtorrent4j/swig/announce_entry;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 81
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/announce_endpoint_vector;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/announce_endpoint_vector;-><init>(JZ)V

    return-object v2
.end method

.method public getFail_limit()S
    .locals 2

    .line 97
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_fail_limit_get(JLorg/libtorrent4j/swig/announce_entry;)S

    move-result v0

    return v0
.end method

.method public getSource()S
    .locals 2

    .line 105
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_source_get(JLorg/libtorrent4j/swig/announce_entry;)S

    move-result v0

    return v0
.end method

.method public getTier()S
    .locals 2

    .line 89
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_tier_get(JLorg/libtorrent4j/swig/announce_entry;)S

    move-result v0

    return v0
.end method

.method public getTrackerid()Ljava/lang/String;
    .locals 2

    .line 72
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_trackerid_get(JLorg/libtorrent4j/swig/announce_entry;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 2

    .line 64
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_url_get(JLorg/libtorrent4j/swig/announce_entry;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVerified()Z
    .locals 2

    .line 113
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_verified_get(JLorg/libtorrent4j/swig/announce_entry;)Z

    move-result v0

    return v0
.end method

.method public setEndpoints(Lorg/libtorrent4j/swig/announce_endpoint_vector;)V
    .locals 6

    .line 76
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/announce_endpoint_vector;->getCPtr(Lorg/libtorrent4j/swig/announce_endpoint_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_endpoints_set(JLorg/libtorrent4j/swig/announce_entry;JLorg/libtorrent4j/swig/announce_endpoint_vector;)V

    return-void
.end method

.method public setFail_limit(S)V
    .locals 2

    .line 93
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_fail_limit_set(JLorg/libtorrent4j/swig/announce_entry;S)V

    return-void
.end method

.method public setSource(S)V
    .locals 2

    .line 101
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_source_set(JLorg/libtorrent4j/swig/announce_entry;S)V

    return-void
.end method

.method public setTier(S)V
    .locals 2

    .line 85
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_tier_set(JLorg/libtorrent4j/swig/announce_entry;S)V

    return-void
.end method

.method public setTrackerid(Ljava/lang/String;)V
    .locals 2

    .line 68
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_trackerid_set(JLorg/libtorrent4j/swig/announce_entry;Ljava/lang/String;)V

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 2

    .line 60
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_url_set(JLorg/libtorrent4j/swig/announce_entry;Ljava/lang/String;)V

    return-void
.end method

.method public setVerified(Z)V
    .locals 2

    .line 109
    iget-wide v0, p0, Lorg/libtorrent4j/swig/announce_entry;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->announce_entry_verified_set(JLorg/libtorrent4j/swig/announce_entry;Z)V

    return-void
.end method
