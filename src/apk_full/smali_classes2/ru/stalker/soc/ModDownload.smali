.class final Lru/stalker/soc/ModDownload;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/ModDownload$Mod;,
        Lru/stalker/soc/ModDownload$Shot;,
        Lru/stalker/soc/ModDownload$Part;,
        Lru/stalker/soc/ModDownload$FileEntry;,
        Lru/stalker/soc/ModDownload$Installed;
    }
.end annotation


# static fields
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

.field private final mod:Lru/stalker/soc/ModDownload$Mod;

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

.field private final ui:Lru/stalker/soc/GameDownload$Listener;


# direct methods
.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/soc/ModDownload;)Lru/stalker/soc/GameDownload$Listener;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ModDownload;->ui:Lru/stalker/soc/GameDownload$Listener;

    return-object p0
.end method

.method constructor <init>(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Ljava/util/Set;Lru/stalker/soc/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lru/stalker/soc/ModDownload$Mod;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lru/stalker/soc/GameDownload$Listener;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")V"
        }
    .end annotation

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 467
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload;->crcCache:Ljava/util/Set;

    .line 289
    iput-object p1, p0, Lru/stalker/soc/ModDownload;->gameDir:Ljava/io/File;

    .line 290
    iput-object p2, p0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    .line 291
    iput-object p3, p0, Lru/stalker/soc/ModDownload;->parts:Ljava/util/Set;

    .line 292
    iput-object p4, p0, Lru/stalker/soc/ModDownload;->ui:Lru/stalker/soc/GameDownload$Listener;

    .line 293
    iput-object p5, p0, Lru/stalker/soc/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method static bytesToGet(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Ljava/util/Set;)J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lru/stalker/soc/ModDownload$Mod;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    .line 251
    invoke-static {p0, p1}, Lru/stalker/soc/ModDownload;->modDir(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)Ljava/io/File;

    move-result-object p0

    .line 253
    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ModDownload$Part;

    .line 254
    iget-object v3, v2, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 255
    :cond_1
    iget-object v2, v2, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ModDownload$FileEntry;

    invoke-static {p0, v3}, Lru/stalker/soc/ModDownload;->ready(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-wide v3, v3, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    add-long/2addr v0, v3

    goto :goto_1

    :cond_3
    return-wide v0
.end method

.method private check()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/soc/GameDownload$Cancelled;
        }
    .end annotation

    .line 539
    iget-object v0, p0, Lru/stalker/soc/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lru/stalker/soc/GameDownload$Cancelled;

    invoke-direct {v0}, Lru/stalker/soc/GameDownload$Cancelled;-><init>()V

    throw v0
.end method

.method private crcOk(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/soc/GameDownload$Cancelled;
        }
    .end annotation

    .line 471
    iget-object v0, p2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_6

    iget-object v0, p0, Lru/stalker/soc/ModDownload;->crcCache:Ljava/util/Set;

    iget-object v2, p2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-wide v3, p2, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    iget-object v5, p2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 472
    :cond_0
    invoke-static {p1, p2}, Lru/stalker/soc/ModDownload;->markerHas(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 473
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ModDownload;->ui:Lru/stalker/soc/GameDownload$Listener;

    iget-object v3, p2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lru/stalker/soc/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 474
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 475
    invoke-static {}, Lru/stalker/soc/ModDownload;->sha256()Ljava/security/MessageDigest;

    move-result-object v3

    const/high16 v4, 0x40000

    .line 476
    new-array v4, v4, [B

    const/4 v5, 0x0

    .line 477
    :try_start_0
    new-instance v6, Ljava/io/FileInputStream;

    new-instance v7, Ljava/io/File;

    invoke-static {p1, p2}, Lru/stalker/soc/ModDownload;->home(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object p1

    iget-object v8, p2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v7, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 479
    :goto_0
    :try_start_1
    invoke-virtual {v6, v4}, Ljava/io/InputStream;->read([B)I

    move-result p1

    if-lez p1, :cond_2

    .line 480
    invoke-virtual {v0, v4, v5, p1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 481
    invoke-virtual {v3, v4, v5, p1}, Ljava/security/MessageDigest;->update([BII)V

    .line 482
    invoke-direct {p0}, Lru/stalker/soc/ModDownload;->check()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 484
    :cond_2
    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 489
    iget-object p1, p2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v6, "%08x"

    invoke-static {v4, v6, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p2, Lru/stalker/soc/ModDownload$FileEntry;->sha256:Ljava/lang/String;

    .line 490
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p2, Lru/stalker/soc/ModDownload$FileEntry;->sha256:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/ModDownload;->hex([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v5

    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    .line 491
    iget-object p1, p0, Lru/stalker/soc/ModDownload;->crcCache:Ljava/util/Set;

    iget-object v0, p2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-wide v3, p2, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    iget-object p2, p2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_5
    return v1

    :catchall_0
    move-exception p1

    .line 477
    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_4
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return v5

    :catch_1
    move-exception p1

    .line 485
    throw p1

    :cond_6
    :goto_3
    return v1
.end method

.method private downloadGz(Lru/stalker/soc/ModDownload$FileEntry;Ljava/io/File;JJ)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v2, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    const-string v3, "\u041d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u0430 "

    .line 435
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 436
    iget-wide v6, v0, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    cmp-long v6, v4, v6

    const-wide/16 v7, 0x0

    if-lez v6, :cond_0

    .line 438
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    move-wide v4, v7

    .line 441
    :cond_0
    iget-object v6, p0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v6, v6, Lru/stalker/soc/ModDownload$Mod;->base:Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/soc/ModDownload$FileEntry;->path:Ljava/lang/String;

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
    invoke-static {v6, v11}, Lru/stalker/soc/ModDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v11

    .line 442
    iput-object v11, p0, Lru/stalker/soc/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 444
    :try_start_0
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v12, 0x194

    if-eq v6, v12, :cond_9

    .line 446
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

    .line 449
    new-array v9, v3, [B

    .line 450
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

    .line 452
    :goto_3
    :try_start_2
    invoke-virtual {v13, v9}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_4

    .line 453
    invoke-virtual {v14, v9, v12, v2}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v2, v2

    add-long/2addr v7, v2

    .line 455
    iget-object v2, v0, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    add-long v3, p3, v7

    move-object v1, p0

    move-wide/from16 v5, p5

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ModDownload;->progress(Ljava/lang/String;JJ)V

    .line 456
    invoke-direct {p0}, Lru/stalker/soc/ModDownload;->check()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 458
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

    .line 460
    :cond_5
    iput-object v10, p0, Lru/stalker/soc/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 461
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 463
    iget-wide v2, v0, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    cmp-long v2, v7, v2

    if-nez v2, :cond_6

    return-void

    :cond_6
    new-instance v2, Ljava/io/IOException;

    iget-wide v3, v0, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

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

    .line 450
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

    .line 446
    :cond_8
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 445
    :cond_9
    new-instance v2, Lru/stalker/soc/GameDownload$Fatal;

    iget-object v0, v0, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u041e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    .line 460
    iput-object v10, p0, Lru/stalker/soc/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 461
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 462
    throw v0
.end method

.method static fetch(Ljava/io/File;)Ljava/util/List;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/soc/ModDownload$Mod;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 118
    const-string v1, "size"

    const-string v2, "[a-z0-9_]+"

    const-string v3, "about"

    const-string v4, "id"

    const-string v5, "url"

    const-string v6, "title"

    .line 0
    const-string v7, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    .line 118
    invoke-static {v0}, Lru/stalker/soc/ModDownload;->manifestUrl(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    if-nez v0, :cond_0

    move-object v10, v9

    goto :goto_0

    .line 121
    :cond_0
    new-instance v10, Ljava/io/File;

    const-string v11, ".mods_catalog.json"

    invoke-direct {v10, v0, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    :goto_0
    :try_start_0
    invoke-static {v8, v9}, Lru/stalker/soc/ModDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 127
    :try_start_1
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v12, 0x194

    if-ne v0, v12, :cond_2

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v11, :cond_1

    .line 216
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    return-object v0

    .line 129
    :cond_2
    :try_start_2
    div-int/lit8 v12, v0, 0x64

    const/4 v13, 0x2

    if-ne v12, v13, :cond_3

    .line 130
    new-instance v7, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/ModDownload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v0, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v10, :cond_4

    .line 132
    :try_start_3
    new-instance v12, Ljava/io/FileOutputStream;

    invoke-direct {v12, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v13, v0

    :try_start_6
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v13
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 129
    :cond_3
    :try_start_8
    new-instance v12, Ljava/io/IOException;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v12, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v12
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    move-object v9, v11

    goto/16 :goto_11

    :catch_0
    move-object v9, v11

    goto/16 :goto_10

    :catch_1
    move-exception v0

    goto :goto_2

    :catchall_3
    move-exception v0

    goto/16 :goto_11

    :catch_2
    move-exception v0

    move-object v11, v9

    :goto_2
    if-eqz v10, :cond_14

    .line 136
    :try_start_9
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_14

    .line 137
    new-instance v7, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v0, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 139
    :catch_3
    :cond_4
    :goto_3
    :try_start_a
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/16 v7, 0x2f

    .line 140
    invoke-virtual {v8, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    const/4 v10, 0x0

    invoke-virtual {v8, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 141
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 142
    const-string v12, "mods"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v12, v10

    :goto_4
    if-eqz v0, :cond_12

    .line 143
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_12

    .line 144
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 145
    const-string v14, "soc"

    const-string v15, "game"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_5

    :goto_5
    move-object/from16 v16, v0

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v17, v5

    move-object/from16 p0, v11

    goto/16 :goto_e

    .line 146
    :cond_5
    new-instance v14, Lru/stalker/soc/ModDownload$Mod;

    invoke-direct {v14}, Lru/stalker/soc/ModDownload$Mod;-><init>()V

    .line 147
    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    .line 148
    iget-object v15, v14, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v13, v6, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    .line 149
    const-string v15, "version"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    .line 150
    invoke-virtual {v13, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/soc/ModDownload$Mod;->about:Ljava/lang/String;

    .line 151
    const-string v15, "dir"

    iget-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v13, v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    .line 152
    iput-object v7, v14, Lru/stalker/soc/ModDownload$Mod;->base:Ljava/lang/String;

    .line 153
    iget-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-virtual {v9, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_5

    .line 154
    :cond_6
    const-string v9, "tagline"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->tagline:Ljava/lang/String;

    .line 155
    const-string v9, "kind"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->kind:Ljava/lang/String;

    .line 156
    const-string v9, "authors"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->authors:Ljava/lang/String;

    .line 157
    const-string v9, "port"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->port:Ljava/lang/String;
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    move-object/from16 p0, v11

    .line 158
    :try_start_b
    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v14, Lru/stalker/soc/ModDownload$Mod;->size:J

    .line 159
    const-string v10, "cover"

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lru/stalker/soc/ModDownload;->media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lru/stalker/soc/ModDownload$Mod;->cover:Ljava/lang/String;

    .line 160
    const-string v10, "description"

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    iget-object v11, v14, Lru/stalker/soc/ModDownload$Mod;->description:Ljava/util/List;

    invoke-static {v10, v11}, Lru/stalker/soc/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 161
    const-string v10, "tags"

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    iget-object v11, v14, Lru/stalker/soc/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-static {v10, v11}, Lru/stalker/soc/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 162
    const-string v10, "requirements"

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    iget-object v11, v14, Lru/stalker/soc/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-static {v10, v11}, Lru/stalker/soc/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 163
    const-string v10, "source"

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_7

    .line 164
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v15, "https://"

    invoke-virtual {v11, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 165
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v14, Lru/stalker/soc/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    .line 166
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lru/stalker/soc/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    .line 168
    :cond_7
    const-string v10, "features"

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    const/4 v11, 0x0

    :goto_6
    if-eqz v10, :cond_9

    .line 169
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v11, v15, :cond_9

    .line 170
    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-eqz v15, :cond_8

    .line 171
    iget-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->features:Ljava/util/List;

    move-object/from16 v16, v0

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v5

    const-string v5, "text"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_8
    move-object/from16 v16, v0

    move-object/from16 v17, v5

    :goto_7
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, v16

    move-object/from16 v5, v17

    goto :goto_6

    :cond_9
    move-object/from16 v16, v0

    move-object/from16 v17, v5

    .line 173
    const-string v0, "gallery"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v5, 0x0

    :goto_8
    if-eqz v0, :cond_c

    .line 174
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v5, v9, :cond_c

    .line 175
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_a

    const/4 v10, 0x0

    goto :goto_9

    .line 176
    :cond_a
    const-string v10, "img"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lru/stalker/soc/ModDownload;->media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_9
    if-nez v10, :cond_b

    goto :goto_a

    .line 178
    :cond_b
    new-instance v11, Lru/stalker/soc/ModDownload$Shot;

    invoke-direct {v11}, Lru/stalker/soc/ModDownload$Shot;-><init>()V

    .line 179
    iput-object v10, v11, Lru/stalker/soc/ModDownload$Shot;->url:Ljava/lang/String;

    .line 180
    const-string v10, "caption"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v11, Lru/stalker/soc/ModDownload$Shot;->caption:Ljava/lang/String;

    .line 181
    const-string v10, "art"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    iput-boolean v9, v11, Lru/stalker/soc/ModDownload$Shot;->art:Z

    .line 182
    iget-object v9, v14, Lru/stalker/soc/ModDownload$Mod;->gallery:Ljava/util/List;

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 184
    :cond_c
    const-string v0, "parts"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v5, 0x0

    :goto_b
    if-eqz v0, :cond_11

    .line 185
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v5, v9, :cond_11

    .line 186
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 187
    new-instance v10, Lru/stalker/soc/ModDownload$Part;

    invoke-direct {v10}, Lru/stalker/soc/ModDownload$Part;-><init>()V

    .line 188
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    .line 189
    iget-object v11, v10, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v9, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lru/stalker/soc/ModDownload$Part;->title:Ljava/lang/String;

    .line 190
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lru/stalker/soc/ModDownload$Part;->about:Ljava/lang/String;

    .line 191
    const-string v11, "required"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    iput-boolean v11, v10, Lru/stalker/soc/ModDownload$Part;->required:Z

    .line 192
    const-string v11, "default"

    iget-boolean v13, v10, Lru/stalker/soc/ModDownload$Part;->required:Z

    invoke-virtual {v9, v11, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    iput-boolean v11, v10, Lru/stalker/soc/ModDownload$Part;->def:Z

    .line 193
    const-string v11, "files"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v11, 0x0

    :goto_c
    if-eqz v9, :cond_10

    .line 194
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v11, v13, :cond_10

    .line 195
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 196
    new-instance v15, Lru/stalker/soc/ModDownload$FileEntry;

    invoke-direct {v15}, Lru/stalker/soc/ModDownload$FileEntry;-><init>()V

    move-object/from16 v18, v0

    .line 197
    const-string v0, "name"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    .line 198
    const-string v0, "path"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->path:Ljava/lang/String;

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    .line 199
    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v15, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    .line 200
    const-string v0, "gz"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v15, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    .line 201
    const-string v0, "crc"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    .line 202
    const-string v0, "sha256"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->sha256:Ljava/lang/String;

    .line 203
    const-string v0, "subdir"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->subdir:Ljava/lang/String;

    .line 204
    iget-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    const-string v3, "[A-Za-z0-9_.\\-]+\\.db"

    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->path:Ljava/lang/String;

    const-string v3, ".."

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_d

    .line 205
    :cond_d
    iget-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->subdir:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, v15, Lru/stalker/soc/ModDownload$FileEntry;->subdir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_d

    .line 206
    :cond_e
    iget-object v0, v10, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    :goto_d
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, v18

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    goto/16 :goto_c

    :cond_10
    move-object/from16 v18, v0

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    .line 208
    iget-object v0, v14, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v18

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    goto/16 :goto_b

    :cond_11
    move-object/from16 v19, v3

    move-object/from16 v20, v4

    .line 210
    invoke-interface {v8, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :goto_e
    add-int/lit8 v12, v12, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v11, p0

    move-object/from16 v0, v16

    move-object/from16 v5, v17

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    goto/16 :goto_4

    :catchall_4
    move-exception v0

    goto :goto_f

    :cond_12
    move-object/from16 p0, v11

    if-eqz p0, :cond_13

    .line 216
    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_13
    return-object v8

    :catchall_5
    move-exception v0

    move-object/from16 p0, v11

    :goto_f
    move-object/from16 v9, p0

    goto :goto_11

    :catch_4
    move-object/from16 p0, v11

    :catch_5
    move-object/from16 v9, p0

    goto :goto_10

    .line 136
    :cond_14
    :try_start_c
    throw v0
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 214
    :catch_6
    :goto_10
    :try_start_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    :goto_11
    if-eqz v9, :cond_15

    .line 216
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 217
    :cond_15
    throw v0
.end method

.method private fetchOne(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;JJ)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v2, p2

    .line 370
    const-string v8, "\u0430\u0440\u0445\u0438\u0432 "

    invoke-static/range {p1 .. p2}, Lru/stalker/soc/ModDownload;->home(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object v9

    .line 371
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lru/stalker/soc/GameDownload$Fatal;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 372
    :cond_1
    :goto_0
    new-instance v3, Ljava/io/File;

    iget-object v0, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v10, ".download_"

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".gz"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v11, 0x0

    move v12, v11

    .line 375
    :goto_1
    invoke-direct/range {p0 .. p0}, Lru/stalker/soc/ModDownload;->check()V

    .line 377
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v4, v2, Lru/stalker/soc/ModDownload$FileEntry;->gz:J
    :try_end_0
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_7
    .catch Lru/stalker/soc/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5

    cmp-long v0, v0, v4

    if-eqz v0, :cond_2

    move-object/from16 v1, p0

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    :try_start_1
    invoke-direct/range {v1 .. v7}, Lru/stalker/soc/ModDownload;->downloadGz(Lru/stalker/soc/ModDownload$FileEntry;Ljava/io/File;JJ)V
    :try_end_1
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lru/stalker/soc/GameDownload$Fatal; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto/16 :goto_7

    :catch_1
    move-exception v0

    goto/16 :goto_a

    :catch_2
    move-exception v0

    goto/16 :goto_a

    :cond_2
    move-object/from16 v1, p0

    .line 389
    :goto_2
    iget-object v0, v1, Lru/stalker/soc/ModDownload;->ui:Lru/stalker/soc/GameDownload$Listener;

    iget-object v4, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Lru/stalker/soc/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 390
    new-instance v4, Ljava/io/File;

    iget-object v0, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".part"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 391
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 392
    invoke-static {}, Lru/stalker/soc/ModDownload;->sha256()Ljava/security/MessageDigest;

    move-result-object v5

    const/high16 v6, 0x40000

    .line 394
    new-array v7, v6, [B

    .line 395
    :try_start_2
    new-instance v10, Ljava/util/zip/GZIPInputStream;

    new-instance v12, Ljava/io/BufferedInputStream;

    new-instance v13, Ljava/io/FileInputStream;

    invoke-direct {v13, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v12, v13, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    const/high16 v6, 0x10000

    invoke-direct {v10, v12, v6}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_2
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 396
    :try_start_3
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-wide/16 v12, 0x0

    .line 398
    :goto_3
    :try_start_4
    invoke-virtual {v10, v7}, Ljava/io/InputStream;->read([B)I

    move-result v14

    if-lez v14, :cond_3

    .line 399
    invoke-virtual {v6, v7, v11, v14}, Ljava/io/OutputStream;->write([BII)V

    .line 400
    invoke-virtual {v0, v7, v11, v14}, Ljava/util/zip/CRC32;->update([BII)V

    .line 401
    invoke-virtual {v5, v7, v11, v14}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v14, v14

    add-long/2addr v12, v14

    .line 403
    invoke-direct {v1}, Lru/stalker/soc/ModDownload;->check()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    .line 405
    :cond_3
    :try_start_5
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 417
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v7, "%08x"

    invoke-static {v6, v7, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 418
    iget-wide v6, v2, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    cmp-long v6, v12, v6

    if-nez v6, :cond_9

    iget-object v6, v2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    iget-object v6, v2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_4
    iget-object v0, v2, Lru/stalker/soc/ModDownload$FileEntry;->sha256:Ljava/lang/String;

    .line 419
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, v2, Lru/stalker/soc/ModDownload$FileEntry;->sha256:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v5

    invoke-static {v5}, Lru/stalker/soc/ModDownload;->hex([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 426
    :cond_5
    new-instance v0, Ljava/io/File;

    iget-object v5, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v0, v9, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 427
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_4

    :cond_6
    new-instance v2, Lru/stalker/soc/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 428
    :cond_7
    :goto_4
    invoke-virtual {v4, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 430
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 431
    iget-object v0, v1, Lru/stalker/soc/ModDownload;->crcCache:Ljava/util/Set;

    iget-object v3, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-wide v4, v2, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    iget-object v2, v2, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 428
    :cond_8
    new-instance v2, Lru/stalker/soc/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 421
    :cond_9
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 423
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 424
    new-instance v0, Ljava/io/IOException;

    iget-object v2, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043d\u0435 \u0441\u043e\u0448\u0451\u043b\u0441\u044f \u043f\u043e \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0435, \u0431\u0443\u0434\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u043d \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object v5, v0

    .line 395
    :try_start_7
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    move-object v5, v0

    :try_start_9
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v5
    :try_end_a
    .catch Lru/stalker/soc/GameDownload$Cancelled; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3

    :catch_3
    move-exception v0

    .line 412
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 414
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 415
    new-instance v3, Ljava/io/IOException;

    iget-object v2, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d, \u0431\u0443\u0434\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u043d \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_4
    move-exception v0

    .line 407
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 408
    throw v0

    :catch_5
    move-exception v0

    move-object/from16 v1, p0

    .line 382
    :goto_7
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ENOSPC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_8

    .line 383
    :cond_a
    new-instance v0, Lru/stalker/soc/GameDownload$Fatal;

    const-string v2, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e."

    invoke-direct {v0, v2}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    :goto_8
    add-int/lit8 v12, v12, 0x1

    const/16 v4, 0x28

    if-gt v12, v4, :cond_c

    .line 385
    iget-object v0, v1, Lru/stalker/soc/ModDownload;->ui:Lru/stalker/soc/GameDownload$Listener;

    const-string v4, "\u0421\u0432\u044f\u0437\u044c \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0430\u0441\u044c, \u043f\u043e\u0432\u0442\u043e\u0440 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434\u2026"

    invoke-interface {v0, v4}, Lru/stalker/soc/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    mul-int/lit8 v0, v12, 0x2

    add-int/lit8 v0, v0, 0x2

    const/16 v4, 0x1e

    .line 386
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-direct {v1, v4, v5}, Lru/stalker/soc/ModDownload;->sleep(J)V

    goto/16 :goto_1

    .line 384
    :cond_c
    throw v0

    :catch_6
    move-exception v0

    goto :goto_9

    :catch_7
    move-exception v0

    :goto_9
    move-object/from16 v1, p0

    .line 380
    :goto_a
    throw v0
.end method

.method static gb(J)Ljava/lang/String;
    .locals 3

    .line 585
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

.method private static hex([B)Ljava/lang/String;
    .locals 6

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 580
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 581
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static home(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Ljava/io/File;
    .locals 1

    .line 261
    iget-object v0, p1, Lru/stalker/soc/ModDownload$FileEntry;->subdir:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$FileEntry;->subdir:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;
    .locals 7

    .line 227
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 229
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, ".mod.json"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 230
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 232
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 233
    new-instance v2, Lru/stalker/soc/ModDownload$Installed;

    invoke-direct {v2}, Lru/stalker/soc/ModDownload$Installed;-><init>()V

    .line 234
    const-string v4, "version"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    .line 235
    const-string v4, "complete"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v2, Lru/stalker/soc/ModDownload$Installed;->complete:Z

    .line 236
    const-string v4, "parts"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v4, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 237
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    iget-object v5, v2, Lru/stalker/soc/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v2

    .line 241
    :catch_0
    :cond_2
    const-string v0, "foto"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fotoStatus(Ljava/io/File;)I

    move-result p0

    if-eqz p0, :cond_3

    .line 242
    new-instance p0, Lru/stalker/soc/ModDownload$Installed;

    invoke-direct {p0}, Lru/stalker/soc/ModDownload$Installed;-><init>()V

    .line 243
    iput-boolean v3, p0, Lru/stalker/soc/ModDownload$Installed;->manual:Z

    return-object p0

    :cond_3
    return-object v1
.end method

.method static manifestUrl(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 89
    const-string v0, "/"

    if-eqz p0, :cond_3

    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 90
    new-instance v1, Ljava/io/File;

    const-string v2, "mods_base"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 93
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

    .line 94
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

    .line 95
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

    .line 96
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

    .line 100
    :catch_0
    :cond_3
    const-string p0, "https://stalker-mobile.ru/files/mods/manifest.json"

    return-object p0
.end method

.method private static markerHas(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z
    .locals 4

    .line 496
    new-instance v0, Ljava/io/File;

    const-string v1, ".mod.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 497
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 499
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

    .line 500
    const-string v0, "complete"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 501
    :cond_1
    const-string v0, "files"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 502
    iget-object v0, p1, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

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

    .line 105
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

    .line 107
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

.method static modDir(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)Ljava/io/File;
    .locals 1

    .line 221
    iget-object v0, p1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p0, v0}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 222
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 551
    invoke-static {p0}, Lru/stalker/soc/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 v0, 0x3a98

    .line 552
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x7530

    .line 553
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 554
    const-string v0, "User-Agent"

    const-string v1, "StalkerMobile-soc"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    const-string v0, "Accept-Encoding"

    const-string v1, "identity"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 556
    const-string v0, "Range"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method private progress(Ljava/lang/String;JJ)V
    .locals 9

    .line 532
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 533
    iget-wide v2, p0, Lru/stalker/soc/ModDownload;->lastReport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    cmp-long v2, p2, p4

    if-gez v2, :cond_0

    return-void

    .line 534
    :cond_0
    iput-wide v0, p0, Lru/stalker/soc/ModDownload;->lastReport:J

    .line 535
    iget-object v3, p0, Lru/stalker/soc/ModDownload;->ui:Lru/stalker/soc/GameDownload$Listener;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-interface/range {v3 .. v8}, Lru/stalker/soc/GameDownload$Listener;->onProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 562
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 563
    new-array v1, v1, [B

    .line 565
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 566
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    .line 567
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_2

    .line 561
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

.method private static ready(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z
    .locals 2

    .line 264
    new-instance v0, Ljava/io/File;

    invoke-static {p0, p1}, Lru/stalker/soc/ModDownload;->home(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object p0

    iget-object v1, p1, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide p0, p1, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    cmp-long p0, v0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static remove(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 269
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 270
    invoke-static {p0}, Lru/stalker/soc/ModDownload;->removeTree(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static removeTree(Ljava/io/File;)Z
    .locals 8

    .line 275
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 276
    array-length v3, v0

    move v4, v1

    move v5, v2

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v6, v0, v4

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-static {v6}, Lru/stalker/soc/ModDownload;->removeTree(Ljava/io/File;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_0
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v6

    if-nez v6, :cond_1

    :goto_1
    move v5, v1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    move v5, v2

    .line 277
    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_4

    if-eqz v5, :cond_4

    return v2

    :cond_4
    return v1
.end method

.method private static sha256()Ljava/security/MessageDigest;
    .locals 2

    .line 572
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 574
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private sleep(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/soc/GameDownload$Cancelled;
        }
    .end annotation

    .line 543
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 544
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    .line 545
    invoke-direct {p0}, Lru/stalker/soc/ModDownload;->check()V

    const-wide/16 p1, 0xc8

    .line 546
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p1, Lru/stalker/soc/GameDownload$Cancelled;

    invoke-direct {p1}, Lru/stalker/soc/GameDownload$Cancelled;-><init>()V

    throw p1

    :cond_0
    return-void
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

    .line 111
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 112
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    .line 113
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

.method private writeMarker(Ljava/io/File;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 511
    const-string v1, "id"

    iget-object v2, p0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 512
    const-string v1, "version"

    iget-object v2, p0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 513
    const-string v1, "complete"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 514
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 515
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 516
    iget-object v3, p0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v3, v3, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ModDownload$Part;

    .line 517
    iget-boolean v5, v4, Lru/stalker/soc/ModDownload$Part;->required:Z

    if-nez v5, :cond_1

    iget-object v5, p0, Lru/stalker/soc/ModDownload;->parts:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 518
    :cond_1
    iget-object v5, v4, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    if-eqz p2, :cond_0

    .line 519
    iget-object v4, v4, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/soc/ModDownload$FileEntry;

    iget-object v6, v5, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-object v5, v5, Lru/stalker/soc/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 521
    :cond_2
    const-string p2, "parts"

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    const-string p2, "files"

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 523
    new-instance p2, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, ".mod.json"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 524
    :try_start_1
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 525
    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p1

    .line 523
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 527
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 297
    iget-object v0, p0, Lru/stalker/soc/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 298
    iget-object v0, p0, Lru/stalker/soc/ModDownload;->active:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 299
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void
.end method

.method run()V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 303
    iget-object v1, v0, Lru/stalker/soc/ModDownload;->gameDir:Ljava/io/File;

    iget-object v2, v0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    invoke-static {v1, v2}, Lru/stalker/soc/ModDownload;->modDir(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)Ljava/io/File;

    move-result-object v1

    .line 304
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lru/stalker/soc/GameDownload$Fatal;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 306
    :cond_1
    :goto_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 307
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 309
    iget-object v5, v0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v5, v5, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v8, 0x0

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/soc/ModDownload$Part;

    .line 310
    iget-object v11, v10, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_3
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lru/stalker/soc/ModDownload$FileEntry;

    .line 311
    iget-object v13, v12, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 312
    iget-boolean v13, v10, Lru/stalker/soc/ModDownload$Part;->required:Z

    if-nez v13, :cond_4

    iget-object v13, v0, Lru/stalker/soc/ModDownload;->parts:Ljava/util/Set;

    iget-object v14, v10, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v13, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    goto :goto_1

    .line 313
    :cond_4
    iget-object v13, v12, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 314
    invoke-static {v1, v12}, Lru/stalker/soc/ModDownload;->ready(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-direct {v0, v1, v12}, Lru/stalker/soc/ModDownload;->crcOk(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Z

    move-result v13

    if-nez v13, :cond_3

    .line 315
    :cond_5
    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    iget-wide v12, v12, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    add-long/2addr v8, v12

    goto :goto_1

    .line 320
    :cond_6
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 321
    invoke-interface {v5, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 322
    iget-object v10, v0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v10, v10, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lru/stalker/soc/ModDownload$Part;

    iget-object v11, v11, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lru/stalker/soc/ModDownload$FileEntry;

    invoke-static {v1, v12}, Lru/stalker/soc/ModDownload;->home(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object v12

    invoke-interface {v5, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 323
    :cond_8
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, 0x0

    if-eqz v10, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 324
    invoke-virtual {v10}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v10

    if-eqz v10, :cond_9

    .line 325
    array-length v12, v10

    :goto_3
    if-ge v11, v12, :cond_9

    aget-object v13, v10, v11

    .line 326
    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    .line 327
    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_a

    invoke-interface {v3, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_a

    invoke-interface {v2, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_a

    .line 328
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    :cond_a
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 333
    :cond_b
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ModDownload$FileEntry;

    iget-wide v6, v3, Lru/stalker/soc/ModDownload$FileEntry;->size:J

    add-long/2addr v12, v6

    iget-wide v5, v3, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    goto :goto_4

    .line 334
    :cond_c
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    add-long/2addr v12, v14

    cmp-long v5, v12, v2

    if-gtz v5, :cond_15

    .line 337
    invoke-direct {v0, v1, v11}, Lru/stalker/soc/ModDownload;->writeMarker(Ljava/io/File;Z)V

    .line 340
    iget-object v2, v0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-wide v5, v8

    :cond_d
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v7, 0x1

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ModDownload$Part;

    .line 341
    iget-boolean v8, v3, Lru/stalker/soc/ModDownload$Part;->required:Z

    if-nez v8, :cond_e

    iget-object v8, v0, Lru/stalker/soc/ModDownload;->parts:Ljava/util/Set;

    iget-object v9, v3, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_e

    goto :goto_5

    .line 343
    :cond_e
    iget-object v8, v3, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v11

    :cond_f
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/soc/ModDownload$FileEntry;

    invoke-interface {v4, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    move v9, v7

    goto :goto_6

    :cond_10
    if-nez v9, :cond_11

    goto :goto_5

    .line 345
    :cond_11
    iget-object v7, v3, Lru/stalker/soc/ModDownload$Part;->title:Ljava/lang/String;

    .line 348
    :try_start_0
    iget-object v8, v0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v8, v8, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/soc/ModDownload;->mod:Lru/stalker/soc/ModDownload$Mod;

    iget-object v9, v9, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v10, v3, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v19

    new-instance v12, Lru/stalker/soc/ModDownload$1;

    invoke-direct {v12, v0, v7}, Lru/stalker/soc/ModDownload$1;-><init>(Lru/stalker/soc/ModDownload;Ljava/lang/String;)V

    iget-object v7, v0, Lru/stalker/soc/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v21, v7

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    move-object/from16 v18, v10

    move-object/from16 v20, v12

    invoke-static/range {v16 .. v21}, Lru/stalker/hub/P2p;->modPart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    move-result v7
    :try_end_0
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_d

    .line 357
    iget-object v3, v3, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12
    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/soc/ModDownload$FileEntry;

    invoke-interface {v4, v7}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    iget-wide v7, v7, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    sub-long/2addr v5, v7

    goto :goto_7

    .line 355
    :catch_0
    new-instance v1, Lru/stalker/soc/GameDownload$Cancelled;

    invoke-direct {v1}, Lru/stalker/soc/GameDownload$Cancelled;-><init>()V

    throw v1

    .line 360
    :cond_13
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const-wide/16 v3, 0x0

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ModDownload$FileEntry;

    .line 361
    invoke-direct {v0}, Lru/stalker/soc/ModDownload;->check()V

    .line 362
    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/ModDownload;->fetchOne(Ljava/io/File;Lru/stalker/soc/ModDownload$FileEntry;JJ)V

    move-wide/from16 v22, v5

    move-object v6, v1

    move-wide/from16 v0, v22

    .line 363
    iget-wide v9, v2, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    add-long/2addr v3, v9

    .line 364
    iget-object v2, v2, Lru/stalker/soc/ModDownload$FileEntry;->name:Ljava/lang/String;

    move-object v1, v2

    move-wide v2, v3

    move-wide/from16 v4, v22

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ModDownload;->progress(Ljava/lang/String;JJ)V

    move-object v1, v6

    move-wide v5, v4

    move-wide v3, v2

    goto :goto_8

    :cond_14
    move-object v6, v1

    .line 366
    invoke-direct {v0, v6, v7}, Lru/stalker/soc/ModDownload;->writeMarker(Ljava/io/File;Z)V

    return-void

    .line 336
    :cond_15
    new-instance v1, Lru/stalker/soc/GameDownload$Fatal;

    invoke-static {v12, v13}, Lru/stalker/soc/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3}, Lru/stalker/soc/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430: \u043d\u0443\u0436\u043d\u043e "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u0413\u0411, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0413\u0411."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1
.end method
