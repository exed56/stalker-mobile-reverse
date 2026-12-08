.class public Lorg/libtorrent4j/swig/dht_stats_alert;
.super Lorg/libtorrent4j/swig/alert;
.source "dht_stats_alert.java"


# static fields
.field public static final alert_type:I

.field public static final priority:Lorg/libtorrent4j/swig/alert_priority;

.field public static final static_category:Lorg/libtorrent4j/swig/alert_category_t;


# instance fields
.field private transient swigCPtr:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 98
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_priority_get()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/swig/alert_priority;->swigToEnum(I)Lorg/libtorrent4j/swig/alert_priority;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/dht_stats_alert;->priority:Lorg/libtorrent4j/swig/alert_priority;

    .line 99
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_alert_type_get()I

    move-result v0

    sput v0, Lorg/libtorrent4j/swig/dht_stats_alert;->alert_type:I

    .line 100
    new-instance v0, Lorg/libtorrent4j/swig/alert_category_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_static_category_get()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/alert_category_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/dht_stats_alert;->static_category:Lorg/libtorrent4j/swig/alert_category_t;

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 2

    .line 15
    invoke-static {p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lorg/libtorrent4j/swig/alert;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/dht_stats_alert;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 20
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/dht_stats_alert;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 26
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 28
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    const/4 v2, 0x0

    .line 29
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCMemOwn:Z

    .line 30
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/dht_stats_alert;->delete()V

    return-wide v0

    .line 27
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
.method public category()Lorg/libtorrent4j/swig/alert_category_t;
    .locals 4

    .line 56
    new-instance v0, Lorg/libtorrent4j/swig/alert_category_t;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_category(JLorg/libtorrent4j/swig/dht_stats_alert;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/alert_category_t;-><init>(JZ)V

    return-object v0
.end method

.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 41
    :try_start_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 42
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCMemOwn:Z

    .line 44
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_dht_stats_alert(J)V

    .line 46
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    .line 48
    :cond_1
    invoke-super {p0}, Lorg/libtorrent4j/swig/alert;->delete()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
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

    .line 37
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/dht_stats_alert;->delete()V

    return-void
.end method

.method public getActive_requests()Lorg/libtorrent4j/swig/dht_lookup_vector;
    .locals 4

    .line 72
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_active_requests_get(JLorg/libtorrent4j/swig/dht_stats_alert;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 73
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/dht_lookup_vector;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/dht_lookup_vector;-><init>(JZ)V

    return-object v2
.end method

.method public getNid()Lorg/libtorrent4j/swig/sha1_hash;
    .locals 4

    .line 90
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_nid_get(JLorg/libtorrent4j/swig/dht_stats_alert;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 91
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/sha1_hash;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/sha1_hash;-><init>(JZ)V

    return-object v2
.end method

.method public getRouting_table()Lorg/libtorrent4j/swig/dht_routing_bucket_vector;
    .locals 4

    .line 81
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_routing_table_get(JLorg/libtorrent4j/swig/dht_stats_alert;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 82
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/dht_routing_bucket_vector;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/dht_routing_bucket_vector;-><init>(JZ)V

    return-object v2
.end method

.method public get_local_endpoint()Lorg/libtorrent4j/swig/udp_endpoint;
    .locals 4

    .line 95
    new-instance v0, Lorg/libtorrent4j/swig/udp_endpoint;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_get_local_endpoint(JLorg/libtorrent4j/swig/dht_stats_alert;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/udp_endpoint;-><init>(JZ)V

    return-object v0
.end method

.method public message()Ljava/lang/String;
    .locals 2

    .line 64
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_message(JLorg/libtorrent4j/swig/dht_stats_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setActive_requests(Lorg/libtorrent4j/swig/dht_lookup_vector;)V
    .locals 6

    .line 68
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/dht_lookup_vector;->getCPtr(Lorg/libtorrent4j/swig/dht_lookup_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_active_requests_set(JLorg/libtorrent4j/swig/dht_stats_alert;JLorg/libtorrent4j/swig/dht_lookup_vector;)V

    return-void
.end method

.method public setNid(Lorg/libtorrent4j/swig/sha1_hash;)V
    .locals 6

    .line 86
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/sha1_hash;->getCPtr(Lorg/libtorrent4j/swig/sha1_hash;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_nid_set(JLorg/libtorrent4j/swig/dht_stats_alert;JLorg/libtorrent4j/swig/sha1_hash;)V

    return-void
.end method

.method public setRouting_table(Lorg/libtorrent4j/swig/dht_routing_bucket_vector;)V
    .locals 6

    .line 77
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/dht_routing_bucket_vector;->getCPtr(Lorg/libtorrent4j/swig/dht_routing_bucket_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_routing_table_set(JLorg/libtorrent4j/swig/dht_stats_alert;JLorg/libtorrent4j/swig/dht_routing_bucket_vector;)V

    return-void
.end method

.method public type()I
    .locals 2

    .line 52
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_type(JLorg/libtorrent4j/swig/dht_stats_alert;)I

    move-result v0

    return v0
.end method

.method public what()Ljava/lang/String;
    .locals 2

    .line 60
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_stats_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_stats_alert_what(JLorg/libtorrent4j/swig/dht_stats_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
