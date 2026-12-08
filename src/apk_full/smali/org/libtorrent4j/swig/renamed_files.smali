.class public Lorg/libtorrent4j/swig/renamed_files;
.super Ljava/lang/Object;
.source "renamed_files.java"


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 80
    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->new_renamed_files()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/libtorrent4j/swig/renamed_files;-><init>(JZ)V

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    return-void
.end method

.method protected static getCPtr(Lorg/libtorrent4j/swig/renamed_files;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 21
    :cond_0
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    return-wide v0
.end method

.method protected static swigRelease(Lorg/libtorrent4j/swig/renamed_files;)J
    .locals 3

    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    const/4 v2, 0x0

    .line 30
    iput-boolean v2, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/renamed_files;->delete()V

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
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 43
    iget-boolean v4, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCMemOwn:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 44
    iput-boolean v4, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCMemOwn:Z

    .line 45
    invoke-static {v0, v1}, Lorg/libtorrent4j/swig/libtorrent_jni;->delete_renamed_files(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J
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

.method public export_filenames_ex()Lorg/libtorrent4j/swig/int_string_map;
    .locals 4

    .line 76
    new-instance v0, Lorg/libtorrent4j/swig/int_string_map;

    iget-wide v1, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_export_filenames_ex(JLorg/libtorrent4j/swig/renamed_files;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/libtorrent4j/swig/int_string_map;-><init>(JZ)V

    return-object v0
.end method

.method public file_absolute_path(Lorg/libtorrent4j/swig/file_storage;I)Z
    .locals 7

    .line 60
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/file_storage;->getCPtr(Lorg/libtorrent4j/swig/file_storage;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_file_absolute_path(JLorg/libtorrent4j/swig/renamed_files;JLorg/libtorrent4j/swig/file_storage;I)Z

    move-result p1

    return p1
.end method

.method public file_name_ex(Lorg/libtorrent4j/swig/file_storage;I)Ljava/lang/String;
    .locals 7

    .line 68
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/file_storage;->getCPtr(Lorg/libtorrent4j/swig/file_storage;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_file_name_ex(JLorg/libtorrent4j/swig/renamed_files;JLorg/libtorrent4j/swig/file_storage;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public file_path(Lorg/libtorrent4j/swig/file_storage;I)Ljava/lang/String;
    .locals 7

    .line 56
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/file_storage;->getCPtr(Lorg/libtorrent4j/swig/file_storage;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_file_path__SWIG_1(JLorg/libtorrent4j/swig/renamed_files;JLorg/libtorrent4j/swig/file_storage;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public file_path(Lorg/libtorrent4j/swig/file_storage;ILjava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 52
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/file_storage;->getCPtr(Lorg/libtorrent4j/swig/file_storage;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_file_path__SWIG_0(JLorg/libtorrent4j/swig/renamed_files;JLorg/libtorrent4j/swig/file_storage;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected finalize()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/renamed_files;->delete()V

    return-void
.end method

.method public import_filenames_ex(Lorg/libtorrent4j/swig/file_storage;Lorg/libtorrent4j/swig/int_string_map;)V
    .locals 9

    .line 72
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/file_storage;->getCPtr(Lorg/libtorrent4j/swig/file_storage;)J

    move-result-wide v3

    invoke-static {p2}, Lorg/libtorrent4j/swig/int_string_map;->getCPtr(Lorg/libtorrent4j/swig/int_string_map;)J

    move-result-wide v6

    move-object v2, p0

    move-object v5, p1

    move-object v8, p2

    invoke-static/range {v0 .. v8}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_import_filenames_ex(JLorg/libtorrent4j/swig/renamed_files;JLorg/libtorrent4j/swig/file_storage;JLorg/libtorrent4j/swig/int_string_map;)V

    return-void
.end method

.method public rename_file(Lorg/libtorrent4j/swig/file_storage;ILjava/lang/String;)V
    .locals 8

    .line 64
    iget-wide v0, p0, Lorg/libtorrent4j/swig/renamed_files;->swigCPtr:J

    invoke-static {p1}, Lorg/libtorrent4j/swig/file_storage;->getCPtr(Lorg/libtorrent4j/swig/file_storage;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lorg/libtorrent4j/swig/libtorrent_jni;->renamed_files_rename_file(JLorg/libtorrent4j/swig/renamed_files;JLorg/libtorrent4j/swig/file_storage;ILjava/lang/String;)V

    return-void
.end method
