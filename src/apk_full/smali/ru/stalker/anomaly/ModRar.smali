.class final Lru/stalker/anomaly/ModRar;
.super Ljava/lang/Object;
.source "ModRar.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static loaded:Z


# instance fields
.field dir:Z

.field encrypted:Z

.field private h:J

.field name:Ljava/lang/String;

.field size:J


# direct methods
.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/ModRar;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/ModRar;->h:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$smread(J[BII)I
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lru/stalker/anomaly/ModRar;->read(J[BII)I

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/os/ParcelFileDescriptor;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {}, Lru/stalker/anomaly/ModRar;->available()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    .line 55
    :try_start_0
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    sget v1, Landroid/system/OsConstants;->SEEK_SET:I

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3, v1}, Landroid/system/Os;->lseek(Ljava/io/FileDescriptor;JI)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result p1

    invoke-static {p1}, Lru/stalker/anomaly/ModRar;->open(I)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/ModRar;->h:J

    return-void

    .line 57
    :catch_0
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 58
    new-instance p1, Ljava/io/IOException;

    const-string v0, "RAR: \u0444\u0430\u0439\u043b \u043d\u0435\u043b\u044c\u0437\u044f \u043f\u0435\u0440\u0435\u0447\u0438\u0442\u0430\u0442\u044c \u0441 \u043d\u0430\u0447\u0430\u043b\u0430"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 52
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u0449\u0438\u043a RAR \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u0441\u044f"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static declared-synchronized available()Z
    .locals 5

    const-string v0, "\u043d\u0435\u0442 libmodrar: "

    const-class v1, Lru/stalker/anomaly/ModRar;

    monitor-enter v1

    .line 18
    :try_start_0
    sget-boolean v2, Lru/stalker/anomaly/ModRar;->loaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_0

    .line 20
    :try_start_1
    const-string v2, "modrar"

    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 21
    sput-boolean v2, Lru/stalker/anomaly/ModRar;->loaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 23
    :try_start_2
    const-string v3, "ModRar"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    :cond_0
    :goto_0
    sget-boolean v0, Lru/stalker/anomaly/ModRar;->loaded:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v1

    return v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method private static native close(J)V
.end method

.method private static native dir(J)Z
.end method

.method private static native encrypted(J)Z
.end method

.method private static native next(J)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native open(I)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native read(J[BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native size(J)J
.end method

.method private static native skip(J)V
.end method


# virtual methods
.method public close()V
    .locals 5

    .line 97
    iget-wide v0, p0, Lru/stalker/anomaly/ModRar;->h:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModRar;->close(J)V

    .line 98
    :cond_0
    iput-wide v2, p0, Lru/stalker/anomaly/ModRar;->h:J

    return-void
.end method

.method next()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-wide v0, p0, Lru/stalker/anomaly/ModRar;->h:J

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModRar;->next(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v2, 0x5c

    const/16 v3, 0x2f

    .line 67
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    .line 68
    iget-wide v2, p0, Lru/stalker/anomaly/ModRar;->h:J

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModRar;->size(J)J

    move-result-wide v2

    iput-wide v2, p0, Lru/stalker/anomaly/ModRar;->size:J

    .line 69
    iget-wide v2, p0, Lru/stalker/anomaly/ModRar;->h:J

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModRar;->dir(J)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    iput-boolean v1, p0, Lru/stalker/anomaly/ModRar;->dir:Z

    .line 70
    iget-wide v0, p0, Lru/stalker/anomaly/ModRar;->h:J

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModRar;->encrypted(J)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/anomaly/ModRar;->encrypted:Z

    return v2
.end method

.method skipData()V
    .locals 2

    .line 75
    iget-wide v0, p0, Lru/stalker/anomaly/ModRar;->h:J

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModRar;->skip(J)V

    return-void
.end method

.method stream()Ljava/io/InputStream;
    .locals 1

    .line 80
    new-instance v0, Lru/stalker/anomaly/ModRar$1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ModRar$1;-><init>(Lru/stalker/anomaly/ModRar;)V

    return-object v0
.end method
