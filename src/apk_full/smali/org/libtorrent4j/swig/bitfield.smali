.class public Lorg/libtorrent4j/swig/bitfield;
.super Ljava/lang/Object;
.source "bitfield.java"


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 52
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_bitfield__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/libtorrent4j/swig/bitfield;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 56
    invoke-static {p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_bitfield__SWIG_1(I)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/bitfield;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 1

    .line 60
    invoke-static {p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_bitfield__SWIG_2(IZ)J

    move-result-wide p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lorg/libtorrent4j/swig/bitfield;-><init>(JZ)V

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lorg/libtorrent4j/swig/bitfield;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/bitfield;)V
    .locals 2

    .line 64
    invoke-static {p1}, Lorg/libtorrent4j/swig/bitfield;->getCPtr(Lorg/libtorrent4j/swig/bitfield;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_bitfield__SWIG_3(JLorg/libtorrent4j/swig/bitfield;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/bitfield;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/byte_vector;)V
    .locals 2

    .line 140
    invoke-static {p1}, Lorg/libtorrent4j/swig/byte_vector;->getCPtr(Lorg/libtorrent4j/swig/byte_vector;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_bitfield__SWIG_4(JLorg/libtorrent4j/swig/byte_vector;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/bitfield;-><init>(JZ)V

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/bitfield;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/bitfield;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    const/4 v2, 0x0

    .line 30
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/bitfield;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/bitfield;->delete()V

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
.method public all_set()Z
    .locals 2

    .line 84
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_all_set(JLorg/libtorrent4j/swig/bitfield;)Z

    move-result v0

    return v0
.end method

.method public assign(Lorg/libtorrent4j/swig/byte_vector;)V
    .locals 6

    .line 144
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/byte_vector;->getCPtr(Lorg/libtorrent4j/swig/byte_vector;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_assign(JLorg/libtorrent4j/swig/bitfield;JLorg/libtorrent4j/swig/byte_vector;)V

    return-void
.end method

.method public at(I)Z
    .locals 2

    .line 68
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_at(JLorg/libtorrent4j/swig/bitfield;I)Z

    move-result p1

    return p1
.end method

.method public clear()V
    .locals 2

    .line 136
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_clear(JLorg/libtorrent4j/swig/bitfield;)V

    return-void
.end method

.method public clear_all()V
    .locals 2

    .line 132
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_clear_all(JLorg/libtorrent4j/swig/bitfield;)V

    return-void
.end method

.method public clear_bit(I)V
    .locals 2

    .line 76
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_clear_bit(JLorg/libtorrent4j/swig/bitfield;I)V

    return-void
.end method

.method public count()I
    .locals 2

    .line 108
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_count(JLorg/libtorrent4j/swig/bitfield;)I

    move-result v0

    return v0
.end method

.method public declared-synchronized delete()V
    .locals 5

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 43
    iget-boolean v4, p0, Lorg/libtorrent4j/swig/bitfield;->swigCMemOwn:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 44
    iput-boolean v4, p0, Lorg/libtorrent4j/swig/bitfield;->swigCMemOwn:Z

    .line 45
    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_bitfield(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J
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

.method public empty()Z
    .locals 2

    .line 100
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_empty(JLorg/libtorrent4j/swig/bitfield;)Z

    move-result v0

    return v0
.end method

.method protected finalize()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/bitfield;->delete()V

    return-void
.end method

.method public find_first_set()I
    .locals 2

    .line 112
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_find_first_set(JLorg/libtorrent4j/swig/bitfield;)I

    move-result v0

    return v0
.end method

.method public find_last_clear()I
    .locals 2

    .line 116
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_find_last_clear(JLorg/libtorrent4j/swig/bitfield;)I

    move-result v0

    return v0
.end method

.method public get_bit(I)Z
    .locals 2

    .line 72
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_get_bit(JLorg/libtorrent4j/swig/bitfield;I)Z

    move-result p1

    return p1
.end method

.method public none_set()Z
    .locals 2

    .line 88
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_none_set(JLorg/libtorrent4j/swig/bitfield;)Z

    move-result v0

    return v0
.end method

.method public num_words()I
    .locals 2

    .line 96
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_num_words(JLorg/libtorrent4j/swig/bitfield;)I

    move-result v0

    return v0
.end method

.method public resize(I)V
    .locals 2

    .line 124
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_resize__SWIG_1(JLorg/libtorrent4j/swig/bitfield;I)V

    return-void
.end method

.method public resize(IZ)V
    .locals 2

    .line 120
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_resize__SWIG_0(JLorg/libtorrent4j/swig/bitfield;IZ)V

    return-void
.end method

.method public set_all()V
    .locals 2

    .line 128
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_set_all(JLorg/libtorrent4j/swig/bitfield;)V

    return-void
.end method

.method public set_bit(I)V
    .locals 2

    .line 80
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_set_bit(JLorg/libtorrent4j/swig/bitfield;I)V

    return-void
.end method

.method public size()I
    .locals 2

    .line 92
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_size(JLorg/libtorrent4j/swig/bitfield;)I

    move-result v0

    return v0
.end method

.method public swap(Lorg/libtorrent4j/swig/bitfield;)V
    .locals 6

    .line 104
    iget-wide v0, p0, Lorg/libtorrent4j/swig/bitfield;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/bitfield;->getCPtr(Lorg/libtorrent4j/swig/bitfield;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->bitfield_swap(JLorg/libtorrent4j/swig/bitfield;JLorg/libtorrent4j/swig/bitfield;)V

    return-void
.end method
