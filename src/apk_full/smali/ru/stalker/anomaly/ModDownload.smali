.class final Lru/stalker/anomaly/ModDownload;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModDownload$Mod;,
        Lru/stalker/anomaly/ModDownload$Shot;,
        Lru/stalker/anomaly/ModDownload$Part;,
        Lru/stalker/anomaly/ModDownload$FileEntry;,
        Lru/stalker/anomaly/ModDownload$Installed;
    }
.end annotation


# static fields
.field static final DEFAULT_WARNING:Ljava/lang/String; = "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0441\u0434\u0435\u043b\u0430\u043d\u043d\u044b\u0435 \u0441 \u044d\u0442\u0438\u043c \u043c\u043e\u0434\u043e\u043c, \u043f\u043e\u0441\u043b\u0435 \u0435\u0433\u043e \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u044f \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u044f\u0442\u0441\u044f \u2014 \u043a\u0430\u043a \u0438 \u043d\u0430 \u041f\u041a. \u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043c\u043e\u0434 \u043c\u043e\u0436\u043d\u043e \u0432 \u043b\u044e\u0431\u043e\u0439 \u043c\u043e\u043c\u0435\u043d\u0442, \u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c \u0434\u0430\u043b\u044c\u0448\u0435 \u043f\u0440\u0438\u0434\u0451\u0442\u0441\u044f \u0441 \u0431\u043e\u043b\u0435\u0435 \u0440\u0430\u043d\u043d\u0438\u0445 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439 \u0438\u043b\u0438 \u043d\u0430\u0447\u0430\u0442\u044c \u0437\u0430\u043d\u043e\u0432\u043e."

.field static final DIR_PATTERN:Ljava/lang/String; = "db/mobile_mods/[a-z0-9_]+"

.field static final MANIFEST:Ljava/lang/String; = "https://stalker-mobile.ru/files/mods/manifest.json"

.field static final MARKER:Ljava/lang/String; = ".mod.json"

.field private static final MAX_RETRIES:I = 0x28


# instance fields
.field private volatile active:Ljava/net/HttpURLConnection;

.field private final crcCache:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final gameDir:Ljava/io/File;

.field private lastReport:J

.field private final mod:Lru/stalker/anomaly/ModDownload$Mod;

.field private final parts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final ui:Lru/stalker/anomaly/GameDownload$Listener;


# direct methods
.method constructor <init>(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/Set;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lru/stalker/anomaly/GameDownload$Listener;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")V"
        }
    .end annotation

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 503
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload;->crcCache:Ljava/util/Set;

    .line 342
    iput-object p1, p0, Lru/stalker/anomaly/ModDownload;->gameDir:Ljava/io/File;

    .line 343
    iput-object p2, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    .line 344
    iput-object p3, p0, Lru/stalker/anomaly/ModDownload;->parts:Ljava/util/Set;

    .line 345
    iput-object p4, p0, Lru/stalker/anomaly/ModDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    .line 346
    iput-object p5, p0, Lru/stalker/anomaly/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private static archive(Ljava/lang/String;)Z
    .locals 1

    .line 263
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 264
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".*\\.x?db[0-9a-z]?$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static bytesToGet(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/Set;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 295
    :cond_0
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDownload;->modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object v2

    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDownload;->stageDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object p0

    .line 297
    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModDownload$Part;

    .line 298
    iget-boolean v4, v3, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    if-nez v4, :cond_2

    iget-object v4, v3, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 299
    :cond_2
    iget-object v3, v3, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModDownload$FileEntry;

    invoke-static {v2, v4}, Lru/stalker/anomaly/ModDownload;->ready(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {p0, v4}, Lru/stalker/anomaly/ModDownload;->ready(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-wide v4, v4, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    add-long/2addr v0, v4

    goto :goto_1

    :cond_4
    return-wide v0
.end method

.method private check()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/anomaly/GameDownload$Cancelled;
        }
    .end annotation

    .line 576
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lru/stalker/anomaly/GameDownload$Cancelled;

    invoke-direct {v0}, Lru/stalker/anomaly/GameDownload$Cancelled;-><init>()V

    throw v0
.end method

.method private crcOk(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/anomaly/GameDownload$Cancelled;
        }
    .end annotation

    .line 507
    new-instance v0, Ljava/io/File;

    iget-object v1, p2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 508
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p2, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    iget-object v4, p2, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 509
    iget-object v2, p2, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/ModDownload;->crcCache:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 510
    :cond_0
    invoke-static {p1, p2}, Lru/stalker/anomaly/ModDownload;->markerHas(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v3

    .line 511
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/ModDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    iget-object v2, p2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 512
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v2, 0x40000

    .line 513
    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 514
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 516
    :goto_0
    :try_start_1
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_2

    .line 517
    invoke-virtual {p1, v2, v3, v0}, Ljava/util/zip/CRC32;->update([BII)V

    .line 518
    invoke-direct {p0}, Lru/stalker/anomaly/ModDownload;->check()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 520
    :cond_2
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 525
    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%08x"

    invoke-static {v0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 526
    iget-object p2, p0, Lru/stalker/anomaly/ModDownload;->crcCache:Ljava/util/Set;

    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    return p1

    :catchall_0
    move-exception p1

    .line 514
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return v3

    :catch_1
    move-exception p1

    .line 521
    throw p1

    :cond_4
    :goto_2
    return v3
.end method

.method private downloadGz(Lru/stalker/anomaly/ModDownload$FileEntry;Ljava/io/File;JJ)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v2, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    const-string v3, "\u041d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u0430 "

    .line 471
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 472
    iget-wide v6, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    cmp-long v6, v4, v6

    const-wide/16 v7, 0x0

    if-lez v6, :cond_0

    .line 474
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    move-wide v4, v7

    .line 477
    :cond_0
    iget-object v6, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v6, v6, Lru/stalker/anomaly/ModDownload$Mod;->base:Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->path:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    cmp-long v9, v4, v7

    const/4 v10, 0x0

    if-lez v9, :cond_1

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "bytes="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    :cond_1
    move-object v11, v10

    :goto_0
    invoke-static {v6, v11}, Lru/stalker/anomaly/ModDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v11

    .line 478
    iput-object v11, p0, Lru/stalker/anomaly/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 480
    :try_start_0
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v12, 0x194

    if-eq v6, v12, :cond_9

    .line 482
    div-int/lit8 v3, v6, 0x64

    const/4 v12, 0x2

    if-ne v3, v12, :cond_8

    const/4 v12, 0x0

    if-lez v9, :cond_2

    const/16 v2, 0xce

    if-ne v6, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    move v2, v12

    :goto_1
    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    move-wide v7, v4

    :goto_2
    const/high16 v3, 0x40000

    .line 485
    new-array v9, v3, [B

    .line 486
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v14, Ljava/io/FileOutputStream;

    move-object/from16 v3, p2

    invoke-direct {v14, v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 488
    :goto_3
    :try_start_2
    invoke-virtual {v13, v9}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_4

    .line 489
    invoke-virtual {v14, v9, v12, v2}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v2, v2

    add-long/2addr v7, v2

    .line 491
    iget-object v2, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    add-long v3, p3, v7

    move-object v1, p0

    move-wide/from16 v5, p5

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/ModDownload;->progress(Ljava/lang/String;JJ)V

    .line 492
    invoke-direct {p0}, Lru/stalker/anomaly/ModDownload;->check()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 494
    :cond_4
    :try_start_3
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v13, :cond_5

    :try_start_4
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 496
    :cond_5
    iput-object v10, p0, Lru/stalker/anomaly/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 497
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 499
    iget-wide v2, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    cmp-long v2, v7, v2

    if-nez v2, :cond_6

    return-void

    :cond_6
    new-instance v2, Ljava/io/IOException;

    iget-wide v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u0444\u0430\u0439\u043b \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f \u043d\u0430 "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " \u0438\u0437 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u0431\u0430\u0439\u0442"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 486
    :try_start_5
    invoke-virtual {v14}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v13, :cond_7

    :try_start_7
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_5
    throw v2

    .line 482
    :cond_8
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 481
    :cond_9
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    iget-object v0, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u041e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    .line 496
    iput-object v10, p0, Lru/stalker/anomaly/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 497
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 498
    throw v0
.end method

.method static fetch(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p1

    .line 136
    const-string v2, "size"

    const-string v3, "about"

    const-string v4, "id"

    const-string v5, ".mods_catalog.json"

    const-string v6, "url"

    const-string v7, "title"

    .line 0
    const-string v0, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    .line 136
    invoke-static {v1}, Lru/stalker/anomaly/ModDownload;->manifestUrl(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    .line 137
    invoke-static {v8, v9}, Lru/stalker/anomaly/ModDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v10

    .line 142
    :try_start_0
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    .line 143
    div-int/lit8 v12, v11, 0x64

    const/4 v13, 0x2

    if-ne v12, v13, :cond_1

    .line 144
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    invoke-static {v11}, Lru/stalker/anomaly/ModDownload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v11

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v11, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 145
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    .line 147
    :try_start_1
    new-instance v12, Ljava/io/FileOutputStream;

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v12, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 148
    :try_start_2
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 149
    :try_start_3
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v13, v0

    .line 147
    :try_start_4
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v13
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    :cond_0
    :goto_1
    move-object v0, v9

    goto :goto_4

    .line 143
    :cond_1
    :try_start_6
    new-instance v12, Ljava/io/IOException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v12, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v12
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    move-object/from16 v17, v10

    goto/16 :goto_12

    :catch_2
    move-object/from16 v17, v10

    goto/16 :goto_11

    :catch_3
    move-exception v0

    move-object v11, v9

    :goto_2
    if-nez v1, :cond_2

    move-object v12, v9

    goto :goto_3

    .line 153
    :cond_2
    :try_start_7
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_3
    if-eqz v12, :cond_3

    .line 154
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v1
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v1, :cond_3

    .line 156
    :try_start_8
    new-instance v1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v12

    invoke-static {v12}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v12

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v12, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    move-object v11, v1

    goto :goto_1

    :catch_4
    :cond_3
    :goto_4
    if-nez v11, :cond_5

    if-eqz v0, :cond_4

    goto :goto_5

    .line 161
    :cond_4
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435\u0442 \u0441\u043f\u0438\u0441\u043a\u0430 \u043c\u043e\u0434\u043e\u0432"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_5
    throw v0

    :cond_5
    const/16 v0, 0x2f

    .line 162
    invoke-virtual {v8, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x0

    invoke-virtual {v8, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 163
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 164
    const-string v12, "mods"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    move v12, v5

    :goto_6
    if-eqz v11, :cond_15

    .line 165
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_15

    .line 166
    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_14

    .line 167
    const-string v14, "anomaly"

    const-string v15, "game"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_14

    const-string v14, "manual"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_6

    goto/16 :goto_f

    .line 168
    :cond_6
    new-instance v14, Lru/stalker/anomaly/ModDownload$Mod;

    invoke-direct {v14}, Lru/stalker/anomaly/ModDownload$Mod;-><init>()V

    .line 169
    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    .line 170
    iget-object v15, v14, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    const-string v5, "[A-Za-z0-9_\\-]+"

    invoke-virtual {v15, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    goto/16 :goto_f

    .line 171
    :cond_7
    iget-object v5, v14, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v13, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v14, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    .line 172
    const-string v5, "version"

    invoke-virtual {v13, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v14, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    .line 173
    invoke-virtual {v13, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v14, Lru/stalker/anomaly/ModDownload$Mod;->about:Ljava/lang/String;

    .line 174
    const-string v5, "dir"

    iget-object v15, v14, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "db/mobile_mods/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x5c

    const/16 v9, 0x2f

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    .line 175
    iget-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    const-string v5, "db/mobile_mods/[a-z0-9_]+"

    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_f

    .line 176
    :cond_8
    iput-object v1, v14, Lru/stalker/anomaly/ModDownload$Mod;->base:Ljava/lang/String;

    .line 177
    const-string v0, "tagline"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    .line 178
    const-string v0, "authors"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    .line 179
    const-string v0, "port"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->port:Ljava/lang/String;

    .line 180
    const-string v0, "warning"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->warning:Ljava/lang/String;
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object v5, v10

    .line 181
    :try_start_a
    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v14, Lru/stalker/anomaly/ModDownload$Mod;->size:J

    .line 182
    const-string v0, "cover"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lru/stalker/anomaly/ModDownload;->media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->cover:Ljava/lang/String;

    .line 183
    const-string v0, "description"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v9, v14, Lru/stalker/anomaly/ModDownload$Mod;->description:Ljava/util/List;

    invoke-static {v0, v9}, Lru/stalker/anomaly/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 184
    const-string v0, "tags"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v9, v14, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-static {v0, v9}, Lru/stalker/anomaly/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 185
    const-string v0, "requirements"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v9, v14, Lru/stalker/anomaly/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-static {v0, v9}, Lru/stalker/anomaly/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 186
    const-string v0, "source"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 187
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "https://"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 188
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v14, Lru/stalker/anomaly/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    .line 189
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    .line 191
    :cond_9
    const-string v0, "features"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v9, 0x0

    :goto_7
    if-eqz v0, :cond_b

    .line 192
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_b

    .line 193
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_a

    .line 194
    iget-object v15, v14, Lru/stalker/anomaly/ModDownload$Mod;->features:Ljava/util/List;

    move-object/from16 v16, v0

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-object/from16 v17, v5

    :try_start_b
    const-string v5, "text"

    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_a
    move-object/from16 v16, v0

    move-object/from16 v17, v5

    :goto_8
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v16

    move-object/from16 v5, v17

    goto :goto_7

    :cond_b
    move-object/from16 v17, v5

    .line 196
    const-string v0, "gallery"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v5, 0x0

    :goto_9
    if-eqz v0, :cond_e

    .line 197
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v5, v9, :cond_e

    .line 198
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_c

    const/4 v10, 0x0

    goto :goto_a

    .line 199
    :cond_c
    const-string v10, "img"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lru/stalker/anomaly/ModDownload;->media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_a
    if-nez v10, :cond_d

    goto :goto_b

    .line 201
    :cond_d
    new-instance v15, Lru/stalker/anomaly/ModDownload$Shot;

    invoke-direct {v15}, Lru/stalker/anomaly/ModDownload$Shot;-><init>()V

    .line 202
    iput-object v10, v15, Lru/stalker/anomaly/ModDownload$Shot;->url:Ljava/lang/String;

    .line 203
    const-string v10, "caption"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v15, Lru/stalker/anomaly/ModDownload$Shot;->caption:Ljava/lang/String;

    .line 204
    const-string v10, "art"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    iput-boolean v9, v15, Lru/stalker/anomaly/ModDownload$Shot;->art:Z

    .line 205
    iget-object v9, v14, Lru/stalker/anomaly/ModDownload$Mod;->gallery:Ljava/util/List;

    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 207
    :cond_e
    const-string v0, "parts"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v5, 0x0

    :goto_c
    if-eqz v0, :cond_12

    .line 208
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v5, v9, :cond_12

    .line 209
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 210
    new-instance v10, Lru/stalker/anomaly/ModDownload$Part;

    invoke-direct {v10}, Lru/stalker/anomaly/ModDownload$Part;-><init>()V

    .line 211
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v10, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    .line 212
    iget-object v13, v10, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v9, v7, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v10, Lru/stalker/anomaly/ModDownload$Part;->title:Ljava/lang/String;

    .line 213
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v10, Lru/stalker/anomaly/ModDownload$Part;->about:Ljava/lang/String;

    .line 214
    const-string v13, "required"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v10, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    .line 215
    const-string v13, "default"

    iget-boolean v15, v10, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    invoke-virtual {v9, v13, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13

    iput-boolean v13, v10, Lru/stalker/anomaly/ModDownload$Part;->def:Z

    .line 216
    const-string v13, "files"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v13, 0x0

    :goto_d
    if-eqz v9, :cond_11

    .line 217
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v13, v15, :cond_11

    .line 218
    invoke-virtual {v9, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 v16, v0

    .line 219
    new-instance v0, Lru/stalker/anomaly/ModDownload$FileEntry;

    invoke-direct {v0}, Lru/stalker/anomaly/ModDownload$FileEntry;-><init>()V

    move-object/from16 v18, v1

    .line 220
    const-string v1, "name"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    .line 221
    const-string v1, "path"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->path:Ljava/lang/String;

    move-object v1, v3

    move-object/from16 v19, v4

    .line 222
    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    .line 223
    const-string v3, "gz"

    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    .line 224
    const-string v3, "crc"

    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    .line 225
    iget-object v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    const-string v4, "[A-Za-z0-9_.\\-]+\\.x?db[0-9a-z]?"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_10

    iget-object v3, v0, Lru/stalker/anomaly/ModDownload$FileEntry;->path:Ljava/lang/String;

    const-string v4, ".."

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_f

    goto :goto_e

    .line 226
    :cond_f
    iget-object v3, v10, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    :goto_e
    add-int/lit8 v13, v13, 0x1

    move-object v3, v1

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move-object/from16 v4, v19

    goto :goto_d

    :cond_11
    move-object/from16 v16, v0

    move-object/from16 v18, v1

    move-object v1, v3

    move-object/from16 v19, v4

    .line 228
    iget-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move-object v3, v1

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move-object/from16 v4, v19

    goto/16 :goto_c

    :cond_12
    move-object/from16 v18, v1

    move-object v1, v3

    move-object/from16 v19, v4

    .line 230
    iget-object v0, v14, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_10

    .line 231
    :cond_13
    invoke-interface {v8, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_10

    :catchall_3
    move-exception v0

    move-object/from16 v17, v5

    goto :goto_12

    :catch_5
    move-object/from16 v17, v5

    goto :goto_11

    :cond_14
    :goto_f
    move-object/from16 v18, v1

    move-object v1, v3

    move-object/from16 v19, v4

    move-object/from16 v17, v10

    :goto_10
    add-int/lit8 v12, v12, 0x1

    move-object v3, v1

    move-object/from16 v10, v17

    move-object/from16 v1, v18

    move-object/from16 v4, v19

    const/16 v0, 0x2f

    const/4 v5, 0x0

    const/4 v9, 0x0

    goto/16 :goto_6

    :cond_15
    move-object/from16 v17, v10

    .line 237
    invoke-virtual/range {v17 .. v17}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v8

    .line 235
    :catch_6
    :goto_11
    :try_start_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception v0

    .line 237
    :goto_12
    invoke-virtual/range {v17 .. v17}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 238
    throw v0
.end method

.method private fetchOne(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;JJ)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v2, p2

    .line 411
    const-string v9, "\u0430\u0440\u0445\u0438\u0432 "

    new-instance v3, Ljava/io/File;

    iget-object v0, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v10, ".download_"

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".gz"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v8, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v11, 0x0

    move v12, v11

    .line 414
    :goto_0
    invoke-direct/range {p0 .. p0}, Lru/stalker/anomaly/ModDownload;->check()V

    .line 416
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v4, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_7
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5

    cmp-long v0, v0, v4

    if-eqz v0, :cond_0

    move-object/from16 v1, p0

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    :try_start_1
    invoke-direct/range {v1 .. v7}, Lru/stalker/anomaly/ModDownload;->downloadGz(Lru/stalker/anomaly/ModDownload$FileEntry;Ljava/io/File;JJ)V
    :try_end_1
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto/16 :goto_6

    :catch_1
    move-exception v0

    goto/16 :goto_9

    :catch_2
    move-exception v0

    goto/16 :goto_9

    :cond_0
    move-object/from16 v1, p0

    .line 428
    :goto_1
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    iget-object v4, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 429
    new-instance v4, Ljava/io/File;

    iget-object v0, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".part"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v8, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 430
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v5, 0x40000

    .line 432
    new-array v6, v5, [B

    .line 433
    :try_start_2
    new-instance v7, Ljava/util/zip/GZIPInputStream;

    new-instance v10, Ljava/io/BufferedInputStream;

    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v10, v12, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    const/high16 v5, 0x10000

    invoke-direct {v7, v10, v5}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_2
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 434
    :try_start_3
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-wide/16 v12, 0x0

    .line 436
    :goto_2
    :try_start_4
    invoke-virtual {v7, v6}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_1

    .line 437
    invoke-virtual {v5, v6, v11, v10}, Ljava/io/OutputStream;->write([BII)V

    .line 438
    invoke-virtual {v0, v6, v11, v10}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long v14, v10

    add-long/2addr v12, v14

    .line 440
    invoke-direct {v1}, Lru/stalker/anomaly/ModDownload;->check()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 442
    :cond_1
    :try_start_5
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 454
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v6, "%08x"

    invoke-static {v5, v6, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 455
    iget-wide v5, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    cmp-long v5, v12, v5

    if-nez v5, :cond_6

    iget-object v5, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 462
    :cond_2
    new-instance v0, Ljava/io/File;

    iget-object v5, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v0, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 463
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 464
    :cond_4
    :goto_3
    invoke-virtual {v4, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 466
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 467
    iget-object v3, v1, Lru/stalker/anomaly/ModDownload;->crcCache:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-wide v4, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 464
    :cond_5
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 457
    :cond_6
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 459
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 460
    new-instance v0, Ljava/io/IOException;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043d\u0435 \u0441\u043e\u0448\u0451\u043b\u0441\u044f \u043f\u043e \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0435, \u0431\u0443\u0434\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u043d \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object v6, v0

    .line 433
    :try_start_7
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    move-object v5, v0

    :try_start_9
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v5
    :try_end_a
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3

    :catch_3
    move-exception v0

    .line 449
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 451
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 452
    new-instance v3, Ljava/io/IOException;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d, \u0431\u0443\u0434\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u043d \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_4
    move-exception v0

    .line 444
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 445
    throw v0

    :catch_5
    move-exception v0

    move-object/from16 v1, p0

    .line 421
    :goto_6
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_8

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ENOSPC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_7

    .line 422
    :cond_7
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_7
    add-int/lit8 v12, v12, 0x1

    const/16 v4, 0x28

    if-gt v12, v4, :cond_9

    .line 424
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    const-string v4, "\u0421\u0432\u044f\u0437\u044c \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0430\u0441\u044c, \u043f\u043e\u0432\u0442\u043e\u0440 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434\u2026"

    invoke-interface {v0, v4}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    mul-int/lit8 v0, v12, 0x2

    add-int/lit8 v0, v0, 0x2

    const/16 v4, 0x1e

    .line 425
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-direct {v1, v4, v5}, Lru/stalker/anomaly/ModDownload;->sleep(J)V

    goto/16 :goto_0

    .line 423
    :cond_9
    throw v0

    :catch_6
    move-exception v0

    goto :goto_8

    :catch_7
    move-exception v0

    :goto_8
    move-object/from16 v1, p0

    .line 419
    :goto_9
    throw v0
.end method

.method static gb(J)Ljava/lang/String;
    .locals 3

    .line 608
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide v1, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    .line 269
    const-string v1, "db/mobile_mods/[a-z0-9_]+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 270
    :cond_0
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 273
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_3

    .line 274
    array-length v3, p1

    move v4, v1

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v6, p1, v4

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/ModDownload;->archive(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v5, v2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    move v5, v1

    :cond_4
    if-nez v5, :cond_5

    return-object v0

    .line 276
    :cond_5
    new-instance p1, Ljava/io/File;

    const-string v0, ".mod.json"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 277
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 279
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 280
    new-instance p1, Lru/stalker/anomaly/ModDownload$Installed;

    invoke-direct {p1}, Lru/stalker/anomaly/ModDownload$Installed;-><init>()V

    .line 281
    const-string v0, "version"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    .line 282
    const-string v0, "parts"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    :goto_1
    if-eqz p0, :cond_6

    .line 283
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_6

    iget-object v0, p1, Lru/stalker/anomaly/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    return-object p1

    .line 287
    :catch_0
    :cond_7
    new-instance p0, Lru/stalker/anomaly/ModDownload$Installed;

    invoke-direct {p0}, Lru/stalker/anomaly/ModDownload$Installed;-><init>()V

    .line 288
    iput-boolean v2, p0, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    return-object p0

    :cond_8
    :goto_2
    return-object v0
.end method

.method static manifestUrl(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 107
    const-string v0, "/"

    if-eqz p0, :cond_3

    .line 108
    new-instance v1, Ljava/io/File;

    const-string v2, "mods_base"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 111
    :try_start_0
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 112
    const-string v1, "http"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    .line 113
    :goto_0
    const-string v2, "127.0.0.1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "localhost"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "10.0.2.2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 114
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "manifest.json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 118
    :catch_0
    :cond_3
    const-string p0, "https://stalker-mobile.ru/files/mods/manifest.json"

    return-object p0
.end method

.method private static markerHas(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z
    .locals 4

    .line 531
    new-instance v0, Ljava/io/File;

    const-string v1, ".mod.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 532
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 534
    :cond_0
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 535
    const-string v0, "complete"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 536
    :cond_1
    const-string v0, "files"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 537
    iget-object v0, p1, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    return v1
.end method

.method private static media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "[A-Za-z0-9_./\\-]+\\.(jpg|jpeg|png|webp)"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;
    .locals 0

    .line 243
    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDownload;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 588
    invoke-static {p0}, Lru/stalker/anomaly/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 v0, 0x3a98

    .line 589
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x7530

    .line 590
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 591
    const-string v0, "User-Agent"

    const-string v1, "StalkerMobile-anomaly"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    const-string v0, "Accept-Encoding"

    const-string v1, "identity"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 593
    const-string v0, "Range"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method private progress(Ljava/lang/String;JJ)V
    .locals 9

    .line 569
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 570
    iget-wide v2, p0, Lru/stalker/anomaly/ModDownload;->lastReport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    cmp-long v2, p2, p4

    if-gez v2, :cond_0

    return-void

    .line 571
    :cond_0
    iput-wide v0, p0, Lru/stalker/anomaly/ModDownload;->lastReport:J

    .line 572
    iget-object v3, p0, Lru/stalker/anomaly/ModDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-interface/range {v3 .. v8}, Lru/stalker/anomaly/GameDownload$Listener;->onProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 599
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 600
    new-array v1, v1, [B

    .line 602
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 603
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    .line 604
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_2

    .line 598
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method private static ready(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z
    .locals 2

    .line 305
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 306
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide p0, p1, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    cmp-long p0, v0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static remove(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    .line 314
    const-string v1, "db/mobile_mods/[a-z0-9_]+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p2, :cond_3

    .line 315
    const-string v1, "[A-Za-z0-9_\\-]+"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 316
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "mods_download"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 317
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 318
    array-length v2, p2

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p2, v3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 319
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 321
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 323
    :cond_3
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 p1, 0x1

    if-nez p0, :cond_4

    return p1

    .line 326
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 327
    array-length v1, p2

    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_6

    aget-object v3, p2, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_5

    move p1, v0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 328
    :cond_6
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_7

    .line 329
    array-length p2, p2

    if-nez p2, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_7

    return v0

    :cond_7
    return p1

    :cond_8
    :goto_2
    return v0
.end method

.method private static resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 248
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 249
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    .line 250
    :cond_0
    invoke-static {p0, v2}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 251
    :cond_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    move-object p0, v3

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method private sleep(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/anomaly/GameDownload$Cancelled;
        }
    .end annotation

    .line 580
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 581
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    .line 582
    invoke-direct {p0}, Lru/stalker/anomaly/ModDownload;->check()V

    const-wide/16 p1, 0xc8

    .line 583
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p1, Lru/stalker/anomaly/GameDownload$Cancelled;

    invoke-direct {p1}, Lru/stalker/anomaly/GameDownload$Cancelled;-><init>()V

    throw p1

    :cond_0
    return-void
.end method

.method private static stageDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;
    .locals 3

    .line 258
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v2, "mods_download"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object p0, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static strings(Lorg/json/JSONArray;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    .line 129
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 130
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    .line 131
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeMarker(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 545
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 546
    const-string v1, "id"

    iget-object v2, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 547
    const-string v1, "version"

    iget-object v2, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 548
    const-string v1, "title"

    iget-object v2, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 549
    const-string v1, "author"

    iget-object v2, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 550
    const-string v1, "complete"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 551
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 552
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 553
    iget-object v4, p0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v4, v4, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ModDownload$Part;

    .line 554
    iget-boolean v6, v5, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    if-nez v6, :cond_1

    iget-object v6, p0, Lru/stalker/anomaly/ModDownload;->parts:Ljava/util/Set;

    iget-object v7, v5, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_0

    .line 555
    :cond_1
    iget-object v6, v5, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 556
    iget-object v5, v5, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModDownload$FileEntry;

    iget-object v7, v6, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-object v6, v6, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v3, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 558
    :cond_2
    const-string v4, "parts"

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 559
    const-string v1, "files"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 560
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    const-string v4, ".mod.json"

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 561
    :try_start_1
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 562
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p1

    .line 560
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 564
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 350
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 351
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload;->active:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void
.end method

.method run()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 356
    iget-object v1, v0, Lru/stalker/anomaly/ModDownload;->gameDir:Ljava/io/File;

    iget-object v2, v0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-static {v1, v2}, Lru/stalker/anomaly/ModDownload;->modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object v7

    .line 357
    iget-object v1, v0, Lru/stalker/anomaly/ModDownload;->gameDir:Ljava/io/File;

    iget-object v2, v0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-static {v1, v2}, Lru/stalker/anomaly/ModDownload;->stageDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object v1

    .line 358
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    const-string v8, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 359
    :cond_1
    :goto_0
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 360
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 362
    iget-object v3, v0, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v3, v3, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v4, 0x0

    move-wide v11, v4

    move-wide v5, v11

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModDownload$Part;

    .line 363
    iget-object v13, v4, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/anomaly/ModDownload$FileEntry;

    .line 364
    iget-boolean v15, v4, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    if-nez v15, :cond_3

    iget-object v15, v0, Lru/stalker/anomaly/ModDownload;->parts:Ljava/util/Set;

    iget-object v11, v4, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v15, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_2

    .line 365
    :cond_3
    iget-object v11, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 366
    invoke-static {v7, v14}, Lru/stalker/anomaly/ModDownload;->ready(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-direct {v0, v7, v14}, Lru/stalker/anomaly/ModDownload;->crcOk(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_2

    .line 367
    :cond_4
    invoke-static {v1, v14}, Lru/stalker/anomaly/ModDownload;->ready(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-direct {v0, v1, v14}, Lru/stalker/anomaly/ModDownload;->crcOk(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    const-wide/16 v11, 0x0

    goto :goto_1

    .line 368
    :cond_5
    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 369
    iget-wide v11, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    add-long/2addr v5, v11

    goto :goto_2

    .line 374
    :cond_6
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModDownload$FileEntry;

    move-object v15, v1

    iget-wide v0, v4, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    add-long/2addr v11, v0

    iget-wide v0, v4, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    invoke-static {v13, v14, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    move-object/from16 v0, p0

    move-object v1, v15

    goto :goto_3

    :cond_7
    move-object v15, v1

    .line 375
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {v15}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0

    add-long/2addr v11, v13

    cmp-long v3, v11, v0

    if-gtz v3, :cond_13

    .line 379
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const-wide/16 v3, 0x0

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lru/stalker/anomaly/ModDownload$FileEntry;

    .line 380
    invoke-direct/range {p0 .. p0}, Lru/stalker/anomaly/ModDownload;->check()V

    move-object/from16 v0, p0

    move-object v1, v15

    .line 381
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ModDownload;->fetchOne(Ljava/io/File;Lru/stalker/anomaly/ModDownload$FileEntry;JJ)V

    move-wide v0, v5

    move-object v6, v2

    .line 382
    iget-wide v12, v6, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    add-long v2, v3, v12

    move-wide v4, v0

    .line 383
    iget-object v1, v6, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModDownload;->progress(Ljava/lang/String;JJ)V

    move-wide/from16 v16, v4

    move-object v4, v0

    move-wide/from16 v0, v16

    .line 384
    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-wide v5, v0

    move-wide v3, v2

    goto :goto_4

    :cond_8
    move-object/from16 v4, p0

    .line 386
    invoke-direct {v4}, Lru/stalker/anomaly/ModDownload;->check()V

    .line 389
    iget-object v0, v4, Lru/stalker/anomaly/ModDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    iget-object v1, v4, Lru/stalker/anomaly/ModDownload;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v1, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 390
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5

    :cond_9
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 391
    :cond_a
    :goto_5
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 392
    array-length v2, v0

    move v3, v1

    :goto_6
    if-ge v3, v2, :cond_c

    aget-object v5, v0, v3

    .line 393
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 394
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-static {v6}, Lru/stalker/anomaly/ModDownload;->archive(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v9, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b

    .line 395
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_b
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 397
    :cond_c
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModDownload$FileEntry;

    .line 398
    new-instance v3, Ljava/io/File;

    iget-object v5, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v3, v15, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v5, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_8

    :cond_d
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 400
    :cond_e
    :goto_8
    invoke-virtual {v3, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_7

    :cond_f
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0442\u0438 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0432 \u043f\u0430\u043f\u043a\u0443 \u043c\u043e\u0434\u0430"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 402
    :cond_10
    invoke-direct {v4, v7}, Lru/stalker/anomaly/ModDownload;->writeMarker(Ljava/io/File;)V

    .line 403
    invoke-virtual {v15}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 404
    array-length v2, v0

    :goto_9
    if-ge v1, v2, :cond_12

    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_11

    .line 405
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 407
    :cond_12
    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    return-void

    :cond_13
    move-object/from16 v4, p0

    .line 377
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v11, v12}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430: \u043d\u0443\u0436\u043d\u043e "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0413\u0411, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0413\u0411."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
.end method
