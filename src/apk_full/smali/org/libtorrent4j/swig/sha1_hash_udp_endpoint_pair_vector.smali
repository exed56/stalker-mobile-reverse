.class public Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;
.super Ljava/util/AbstractList;
.source "sha1_hash_udp_endpoint_pair_vector.java"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;",
        ">;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 111
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_sha1_hash_udp_endpoint_pair_vector__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V
    .locals 2

    .line 127
    invoke-static {p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;->getCPtr(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)J

    move-result-wide v0

    invoke-static {p1, v0, v1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_sha1_hash_udp_endpoint_pair_vector__SWIG_2(IJLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)J

    move-result-wide p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;-><init>(JZ)V

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 16
    iput-boolean p3, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;",
            ">;)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;-><init>()V

    .line 64
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    .line 65
    invoke-direct {p0, v0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doAdd(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)V
    .locals 2

    .line 115
    invoke-static {p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->getCPtr(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_sha1_hash_udp_endpoint_pair_vector__SWIG_1(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>([Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;-><init>()V

    .line 54
    array-length v0, p1

    invoke-direct {p0, v0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doReserve(I)V

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 57
    invoke-direct {p0, v2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doAdd(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private doAdd(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V
    .locals 7

    .line 147
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;->getCPtr(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)J

    move-result-wide v4

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doAdd__SWIG_1(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;IJLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    return-void
.end method

.method private doAdd(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V
    .locals 6

    .line 143
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;->getCPtr(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doAdd__SWIG_0(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    return-void
.end method

.method private doCapacity()I
    .locals 2

    .line 131
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doCapacity(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)I

    move-result v0

    return v0
.end method

.method private doGet(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;
    .locals 3

    .line 155
    new-instance v0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v1, v2, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doGet(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;I)J

    move-result-wide v1

    const/4 p1, 0x0

    invoke-direct {v0, v1, v2, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;-><init>(JZ)V

    return-object v0
.end method

.method private doRemove(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;
    .locals 3

    .line 151
    new-instance v0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v1, v2, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doRemove(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;I)J

    move-result-wide v1

    const/4 p1, 0x1

    invoke-direct {v0, v1, v2, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;-><init>(JZ)V

    return-object v0
.end method

.method private doRemoveRange(II)V
    .locals 2

    .line 163
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doRemoveRange(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;II)V

    return-void
.end method

.method private doReserve(I)V
    .locals 2

    .line 135
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doReserve(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;I)V

    return-void
.end method

.method private doSet(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;
    .locals 8

    .line 159
    new-instance v0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;->getCPtr(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)J

    move-result-wide v5

    move-object v3, p0

    move v4, p1

    move-object v7, p2

    invoke-static/range {v1 .. v7}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doSet(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;IJLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)J

    move-result-wide p1

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, v1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;-><init>(JZ)V

    return-object v0
.end method

.method private doSize()I
    .locals 2

    .line 139
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_doSize(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)I

    move-result v0

    return v0
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    const/4 v2, 0x0

    .line 30
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->delete()V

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
.method public bridge synthetic add(ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 11
    check-cast p2, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    invoke-virtual {p0, p1, p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->add(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    return-void
.end method

.method public add(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V
    .locals 1

    .line 84
    iget v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    .line 85
    invoke-direct {p0, p1, p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doAdd(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    return-void
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    check-cast p1, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    invoke-virtual {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->add(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)Z

    move-result p1

    return p1
.end method

.method public add(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)Z
    .locals 2

    .line 78
    iget v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    .line 79
    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doAdd(Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)V

    return v1
.end method

.method public capacity()I
    .locals 1

    .line 103
    invoke-direct {p0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doCapacity()I

    move-result v0

    return v0
.end method

.method public clear()V
    .locals 2

    .line 123
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_clear(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)V

    return-void
.end method

.method public declared-synchronized delete()V
    .locals 5

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 43
    iget-boolean v4, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCMemOwn:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 44
    iput-boolean v4, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCMemOwn:Z

    .line 45
    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_sha1_hash_udp_endpoint_pair_vector(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J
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
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->delete()V

    return-void
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->get(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doGet(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object p1

    return-object p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 119
    iget-wide v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->sha1_hash_udp_endpoint_pair_vector_isEmpty(JLorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->remove(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object p1

    return-object p1
.end method

.method public remove(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;
    .locals 1

    .line 89
    iget v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    .line 90
    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doRemove(I)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object p1

    return-object p1
.end method

.method protected removeRange(II)V
    .locals 1

    .line 94
    iget v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->modCount:I

    .line 95
    invoke-direct {p0, p1, p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doRemoveRange(II)V

    return-void
.end method

.method public reserve(I)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doReserve(I)V

    return-void
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 11
    check-cast p2, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    invoke-virtual {p0, p1, p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->set(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object p1

    return-object p1
.end method

.method public set(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doSet(ILorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;)Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 99
    invoke-direct {p0}, Lorg/libtorrent4j/swig/sha1_hash_udp_endpoint_pair_vector;->doSize()I

    move-result v0

    return v0
.end method
