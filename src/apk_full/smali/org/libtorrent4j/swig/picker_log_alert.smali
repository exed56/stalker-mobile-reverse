.class public Lorg/libtorrent4j/swig/picker_log_alert;
.super Lorg/libtorrent4j/swig/peer_alert;
.source "picker_log_alert.java"


# static fields
.field public static final alert_type:I

.field public static final backup1:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final backup2:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final end_game:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final extent_affinity:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final partial_ratio:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final prefer_contiguous:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final prio_sequential_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final prioritize_partials:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final priority:Lorg/libtorrent4j/swig/alert_priority;

.field public static final random_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final rarest_first:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final rarest_first_partials:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final reverse_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final reverse_rarest_first:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final reverse_sequential:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final sequential_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final static_category:Lorg/libtorrent4j/swig/alert_category_t;

.field public static final suggested_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

.field public static final time_critical:Lorg/libtorrent4j/swig/picker_flags_t;


# instance fields
.field private transient swigCPtr:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 80
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_priority_get()I

    move-result v0

    invoke-static {v0}, Lorg/libtorrent4j/swig/alert_priority;->swigToEnum(I)Lorg/libtorrent4j/swig/alert_priority;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->priority:Lorg/libtorrent4j/swig/alert_priority;

    .line 81
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_alert_type_get()I

    move-result v0

    sput v0, Lorg/libtorrent4j/swig/picker_log_alert;->alert_type:I

    .line 82
    new-instance v0, Lorg/libtorrent4j/swig/alert_category_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_static_category_get()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/alert_category_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->static_category:Lorg/libtorrent4j/swig/alert_category_t;

    .line 83
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_partial_ratio_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->partial_ratio:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 84
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_prioritize_partials_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->prioritize_partials:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 85
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_rarest_first_partials_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->rarest_first_partials:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 86
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_rarest_first_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->rarest_first:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 87
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_reverse_rarest_first_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->reverse_rarest_first:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 88
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_suggested_pieces_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->suggested_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 89
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_prio_sequential_pieces_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->prio_sequential_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 90
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_sequential_pieces_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->sequential_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 91
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_reverse_pieces_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->reverse_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 92
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_time_critical_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->time_critical:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 93
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_random_pieces_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->random_pieces:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 94
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_prefer_contiguous_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->prefer_contiguous:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 95
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_reverse_sequential_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->reverse_sequential:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 96
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_backup1_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->backup1:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 97
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_backup2_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->backup2:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 98
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_end_game_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->end_game:Lorg/libtorrent4j/swig/picker_flags_t;

    .line 99
    new-instance v0, Lorg/libtorrent4j/swig/picker_flags_t;

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_extent_affinity_get()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    sput-object v0, Lorg/libtorrent4j/swig/picker_log_alert;->extent_affinity:Lorg/libtorrent4j/swig/picker_flags_t;

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 2

    .line 15
    invoke-static {p1, p2}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lorg/libtorrent4j/swig/peer_alert;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/picker_log_alert;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 20
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/picker_log_alert;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 26
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 28
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    const/4 v2, 0x0

    .line 29
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCMemOwn:Z

    .line 30
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/picker_log_alert;->delete()V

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
.method public blocks()Lorg/libtorrent4j/swig/piece_block_vector;
    .locals 4

    .line 77
    new-instance v0, Lorg/libtorrent4j/swig/piece_block_vector;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_blocks(JLorg/libtorrent4j/swig/picker_log_alert;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/piece_block_vector;-><init>(JZ)V

    return-object v0
.end method

.method public category()Lorg/libtorrent4j/swig/alert_category_t;
    .locals 4

    .line 56
    new-instance v0, Lorg/libtorrent4j/swig/alert_category_t;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_category(JLorg/libtorrent4j/swig/picker_log_alert;)J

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
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 42
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCMemOwn:Z

    .line 44
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_picker_log_alert(J)V

    .line 46
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    .line 48
    :cond_1
    invoke-super {p0}, Lorg/libtorrent4j/swig/peer_alert;->delete()V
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
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/picker_log_alert;->delete()V

    return-void
.end method

.method public getPicker_flags()Lorg/libtorrent4j/swig/picker_flags_t;
    .locals 4

    .line 72
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_picker_flags_get(JLorg/libtorrent4j/swig/picker_log_alert;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 73
    :cond_0
    new-instance v2, Lorg/libtorrent4j/swig/picker_flags_t;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lorg/libtorrent4j/swig/picker_flags_t;-><init>(JZ)V

    return-object v2
.end method

.method public message()Ljava/lang/String;
    .locals 2

    .line 64
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_message(JLorg/libtorrent4j/swig/picker_log_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setPicker_flags(Lorg/libtorrent4j/swig/picker_flags_t;)V
    .locals 6

    .line 68
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/picker_flags_t;->getCPtr(Lorg/libtorrent4j/swig/picker_flags_t;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_picker_flags_set(JLorg/libtorrent4j/swig/picker_log_alert;JLorg/libtorrent4j/swig/picker_flags_t;)V

    return-void
.end method

.method public type()I
    .locals 2

    .line 52
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_type(JLorg/libtorrent4j/swig/picker_log_alert;)I

    move-result v0

    return v0
.end method

.method public what()Ljava/lang/String;
    .locals 2

    .line 60
    iget-wide v0, p0, Lorg/libtorrent4j/swig/picker_log_alert;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->picker_log_alert_what(JLorg/libtorrent4j/swig/picker_log_alert;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
