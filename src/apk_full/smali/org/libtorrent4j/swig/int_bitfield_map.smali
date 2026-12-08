.class public Lorg/libtorrent4j/swig/int_bitfield_map;
.super Ljava/util/AbstractMap;
.source "int_bitfield_map.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractMap<",
        "Ljava/lang/Integer;",
        "Lorg/libtorrent4j/swig/bitfield;",
        ">;"
    }
.end annotation


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 140
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_int_bitfield_map__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/libtorrent4j/swig/int_bitfield_map;-><init>(JZ)V

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 16
    iput-boolean p3, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/int_bitfield_map;)V
    .locals 2

    .line 144
    invoke-static {p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->getCPtr(Lorg/libtorrent4j/swig/int_bitfield_map;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_int_bitfield_map__SWIG_1(JLorg/libtorrent4j/swig/int_bitfield_map;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;-><init>(JZ)V

    return-void
.end method

.method private begin()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;
    .locals 4

    .line 222
    new-instance v0, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_begin(JLorg/libtorrent4j/swig/int_bitfield_map;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;-><init>(JZ)V

    return-object v0
.end method

.method private containsImpl(I)Z
    .locals 2

    .line 234
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_containsImpl(JLorg/libtorrent4j/swig/int_bitfield_map;I)Z

    move-result p1

    return p1
.end method

.method private end()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;
    .locals 4

    .line 226
    new-instance v0, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_end(JLorg/libtorrent4j/swig/int_bitfield_map;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;-><init>(JZ)V

    return-object v0
.end method

.method private find(I)Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;
    .locals 3

    .line 218
    new-instance v0, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v1, v2, p0, p1}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_find(JLorg/libtorrent4j/swig/int_bitfield_map;I)J

    move-result-wide v1

    const/4 p1, 0x1

    invoke-direct {v0, v1, v2, p1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;-><init>(JZ)V

    return-object v0
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/int_bitfield_map;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    return-wide v0
.end method

.method private putUnchecked(ILorg/libtorrent4j/swig/bitfield;)V
    .locals 7

    .line 238
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {p2}, Lorg/libtorrent4j/swig/bitfield;->getCPtr(Lorg/libtorrent4j/swig/bitfield;)J

    move-result-wide v4

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_putUnchecked(JLorg/libtorrent4j/swig/int_bitfield_map;IJLorg/libtorrent4j/swig/bitfield;)V

    return-void
.end method

.method private removeUnchecked(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)V
    .locals 6

    .line 242
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->getCPtr(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_removeUnchecked(JLorg/libtorrent4j/swig/int_bitfield_map;JLorg/libtorrent4j/swig/int_bitfield_map$Iterator;)V

    return-void
.end method

.method private sizeImpl()I
    .locals 2

    .line 230
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_sizeImpl(JLorg/libtorrent4j/swig/int_bitfield_map;)I

    move-result v0

    return v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/int_bitfield_map;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    const/4 v2, 0x0

    .line 30
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->delete()V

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

    .line 214
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_clear(JLorg/libtorrent4j/swig/int_bitfield_map;)V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 1

    .line 57
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 61
    :cond_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->containsImpl(I)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized delete()V
    .locals 5

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 43
    iget-boolean v4, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCMemOwn:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 44
    iput-boolean v4, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCMemOwn:Z

    .line 45
    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_int_bitfield_map(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J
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

.method public entrySet()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lorg/libtorrent4j/swig/bitfield;",
            ">;>;"
        }
    .end annotation

    .line 105
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 108
    invoke-direct {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->begin()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v1

    .line 109
    invoke-direct {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->end()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v2

    .line 110
    :goto_0
    invoke-static {v1, v2}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$000(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 111
    new-instance v3, Lorg/libtorrent4j/swig/int_bitfield_map$1;

    invoke-direct {v3, p0}, Lorg/libtorrent4j/swig/int_bitfield_map$1;-><init>(Lorg/libtorrent4j/swig/int_bitfield_map;)V

    .line 132
    invoke-static {v3, v1}, Lorg/libtorrent4j/swig/int_bitfield_map$1;->access$400(Lorg/libtorrent4j/swig/int_bitfield_map$1;Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Ljava/util/Map$Entry;

    move-result-object v3

    .line 111
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 133
    invoke-static {v1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$500(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected finalize()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->delete()V

    return-void
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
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
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->get(Ljava/lang/Object;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/Object;)Lorg/libtorrent4j/swig/bitfield;
    .locals 2

    .line 65
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 69
    :cond_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->find(I)Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object p1

    .line 70
    invoke-direct {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->end()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$000(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 71
    invoke-static {p1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$100(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v1
.end method

.method public isEmpty()Z
    .locals 2

    .line 210
    iget-wide v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->int_bitfield_map_isEmpty(JLorg/libtorrent4j/swig/int_bitfield_map;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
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
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {p0, p1, p2}, Lorg/libtorrent4j/swig/int_bitfield_map;->put(Ljava/lang/Integer;Lorg/libtorrent4j/swig/bitfield;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/Integer;Lorg/libtorrent4j/swig/bitfield;)Lorg/libtorrent4j/swig/bitfield;
    .locals 2

    .line 78
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lorg/libtorrent4j/swig/int_bitfield_map;->find(I)Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v0

    .line 79
    invoke-direct {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->end()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$000(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 80
    invoke-static {v0}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$100(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object p1

    .line 81
    invoke-static {v0, p2}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$200(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;Lorg/libtorrent4j/swig/bitfield;)V

    return-object p1

    .line 84
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1, p2}, Lorg/libtorrent4j/swig/int_bitfield_map;->putUnchecked(ILorg/libtorrent4j/swig/bitfield;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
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
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->remove(Ljava/lang/Object;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Lorg/libtorrent4j/swig/bitfield;
    .locals 2

    .line 90
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 94
    :cond_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->find(I)Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object p1

    .line 95
    invoke-direct {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->end()Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$000(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 96
    invoke-static {p1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$100(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object v0

    .line 97
    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map;->removeUnchecked(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)V

    return-object v0

    :cond_1
    return-object v1
.end method

.method public size()I
    .locals 1

    .line 53
    invoke-direct {p0}, Lorg/libtorrent4j/swig/int_bitfield_map;->sizeImpl()I

    move-result v0

    return v0
.end method
