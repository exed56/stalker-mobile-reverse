.class public Lorg/libtorrent4j/swig/dht_mutable_item_alert;
.super Lorg/libtorrent4j/swig/alert;
.source "dht_mutable_item_alert.java"


# static fields
.field public static final alert_type:I

.field public static final priority:Lorg/libtorrent4j/swig/alert_priority;

.field public static final static_category:Lorg/libtorrent4j/swig/alert_category_t;


# instance fields
.field private transient swigCPtr:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 116
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_priority_get()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/swig/alert_priority;->swigToEnum(I)Lorg/libtorrent4j/swig/alert_priority;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->priority:Lorg/libtorrent4j/swig/alert_priority;

    .line 117
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_alert_type_get()I

    move-result v0

    sput v0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->alert_type:I

    .line 118
    new-instance v0, Lorg/libtorrent4j/swig/alert_category_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_static_category_get()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/alert_category_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->static_category:Lorg/libtorrent4j/swig/alert_category_t;

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 2

    .line 15
    invoke-static {p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lorg/libtorrent4j/swig/alert;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/dht_mutable_item_alert;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 20
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/dht_mutable_item_alert;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 26
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 28
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    const/4 v2, 0x0

    .line 29
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCMemOwn:Z

    .line 30
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->delete()V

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

    iget-wide v1, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_category(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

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
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 42
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCMemOwn:Z

    .line 44
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_dht_mutable_item_alert(J)V

    .line 46
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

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
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->delete()V

    return-void
.end method

.method public getAuthoritative()Z
    .locals 2

    .line 97
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_authoritative_get(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)Z

    move-result v0

    return v0
.end method

.method public getItem()Lorg/libtorrent4j/swig/entry;
    .locals 4

    .line 88
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_item_get(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 89
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/entry;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/entry;-><init>(JZ)V

    return-object v2
.end method

.method public getSalt()Ljava/lang/String;
    .locals 2

    .line 80
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_salt_get(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSeq()J
    .locals 2

    .line 72
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_seq_get(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

    move-result-wide v0

    return-wide v0
.end method

.method public get_key()Lorg/libtorrent4j/swig/byte_array_32;
    .locals 4

    .line 101
    new-instance v0, Lorg/libtorrent4j/swig/byte_array_32;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_get_key(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/byte_array_32;-><init>(JZ)V

    return-object v0
.end method

.method public get_salt()Lorg/libtorrent4j/swig/byte_vector;
    .locals 4

    .line 113
    new-instance v0, Lorg/libtorrent4j/swig/byte_vector;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_get_salt(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/byte_vector;-><init>(JZ)V

    return-object v0
.end method

.method public get_seq()J
    .locals 2

    .line 109
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_get_seq(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

    move-result-wide v0

    return-wide v0
.end method

.method public get_signature()Lorg/libtorrent4j/swig/byte_array_64;
    .locals 4

    .line 105
    new-instance v0, Lorg/libtorrent4j/swig/byte_array_64;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_get_signature(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/byte_array_64;-><init>(JZ)V

    return-object v0
.end method

.method public message()Ljava/lang/String;
    .locals 2

    .line 64
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_message(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setAuthoritative(Z)V
    .locals 2

    .line 93
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_authoritative_set(JLorg/libtorrent4j/swig/dht_mutable_item_alert;Z)V

    return-void
.end method

.method public setItem(Lorg/libtorrent4j/swig/entry;)V
    .locals 6

    .line 84
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/entry;->getCPtr(Lorg/libtorrent4j/swig/entry;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_item_set(JLorg/libtorrent4j/swig/dht_mutable_item_alert;JLorg/libtorrent4j/swig/entry;)V

    return-void
.end method

.method public setSalt(Ljava/lang/String;)V
    .locals 2

    .line 76
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_salt_set(JLorg/libtorrent4j/swig/dht_mutable_item_alert;Ljava/lang/String;)V

    return-void
.end method

.method public setSeq(J)V
    .locals 2

    .line 68
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_seq_set(JLorg/libtorrent4j/swig/dht_mutable_item_alert;J)V

    return-void
.end method

.method public type()I
    .locals 2

    .line 52
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_type(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)I

    move-result v0

    return v0
.end method

.method public what()Ljava/lang/String;
    .locals 2

    .line 60
    iget-wide v0, p0, Lorg/libtorrent4j/swig/dht_mutable_item_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->dht_mutable_item_alert_what(JLorg/libtorrent4j/swig/dht_mutable_item_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
