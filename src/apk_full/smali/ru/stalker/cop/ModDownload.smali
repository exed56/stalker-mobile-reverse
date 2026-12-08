.class final Lru/stalker/cop/ModDownload;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/ModDownload$Mod;,
        Lru/stalker/cop/ModDownload$DownloadLink;,
        Lru/stalker/cop/ModDownload$Shot;,
        Lru/stalker/cop/ModDownload$Part;,
        Lru/stalker/cop/ModDownload$FileEntry;,
        Lru/stalker/cop/ModDownload$Installed;
    }
.end annotation


# static fields
.field static final MANIFEST:Ljava/lang/String; = "https://stalker-mobile.ru/files/mods/manifest.json"

.field static final MARKER:Ljava/lang/String; = ".mod.json"

.field private static final MAX_RETRIES:I = 0x28

.field static volatile fallbackNote:Ljava/lang/String;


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

.field private final mod:Lru/stalker/cop/ModDownload$Mod;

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

.field private final ui:Lru/stalker/cop/GameDownload$Listener;


# direct methods
.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/cop/ModDownload;)Lru/stalker/cop/GameDownload$Listener;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/ModDownload;->ui:Lru/stalker/cop/GameDownload$Listener;

    return-object p0
.end method

.method constructor <init>(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Ljava/util/Set;Lru/stalker/cop/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lru/stalker/cop/ModDownload$Mod;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lru/stalker/cop/GameDownload$Listener;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")V"
        }
    .end annotation

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 505
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/ModDownload;->crcCache:Ljava/util/Set;

    .line 335
    iput-object p1, p0, Lru/stalker/cop/ModDownload;->gameDir:Ljava/io/File;

    .line 336
    iput-object p2, p0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    .line 337
    iput-object p3, p0, Lru/stalker/cop/ModDownload;->parts:Ljava/util/Set;

    .line 338
    iput-object p4, p0, Lru/stalker/cop/ModDownload;->ui:Lru/stalker/cop/GameDownload$Listener;

    .line 339
    iput-object p5, p0, Lru/stalker/cop/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method static bytesToGet(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Ljava/util/Set;)J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lru/stalker/cop/ModDownload$Mod;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    .line 294
    invoke-static {p0, p1}, Lru/stalker/cop/ModDownload;->modDir(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)Ljava/io/File;

    move-result-object p0

    .line 296
    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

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

    check-cast v2, Lru/stalker/cop/ModDownload$Part;

    .line 297
    iget-object v3, v2, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 298
    :cond_1
    iget-object v2, v2, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/ModDownload$FileEntry;

    invoke-static {p0, v3}, Lru/stalker/cop/ModDownload;->ready(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-wide v3, v3, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    add-long/2addr v0, v3

    goto :goto_1

    :cond_3
    return-wide v0
.end method

.method private check()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/cop/GameDownload$Cancelled;
        }
    .end annotation

    .line 574
    iget-object v0, p0, Lru/stalker/cop/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lru/stalker/cop/GameDownload$Cancelled;

    invoke-direct {v0}, Lru/stalker/cop/GameDownload$Cancelled;-><init>()V

    throw v0
.end method

.method private crcOk(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/cop/GameDownload$Cancelled;
        }
    .end annotation

    .line 509
    iget-object v0, p2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/cop/ModDownload;->crcCache:Ljava/util/Set;

    iget-object v2, p2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-wide v3, p2, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    iget-object v5, p2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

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

    goto/16 :goto_2

    .line 510
    :cond_0
    invoke-static {p1, p2}, Lru/stalker/cop/ModDownload;->markerHas(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 511
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/ModDownload;->ui:Lru/stalker/cop/GameDownload$Listener;

    iget-object v1, p2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/cop/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 512
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v1, 0x40000

    .line 513
    new-array v1, v1, [B

    const/4 v3, 0x0

    .line 514
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-static {p1, p2}, Lru/stalker/cop/ModDownload;->targetFile(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 516
    :goto_0
    :try_start_1
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I

    move-result p1

    if-lez p1, :cond_2

    .line 517
    invoke-virtual {v0, v1, v3, p1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 518
    invoke-direct {p0}, Lru/stalker/cop/ModDownload;->check()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 520
    :cond_2
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 525
    iget-object p1, p2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "%08x"

    invoke-static {v1, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 526
    iget-object v0, p0, Lru/stalker/cop/ModDownload;->crcCache:Ljava/util/Set;

    iget-object v1, p2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-wide v3, p2, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    iget-object p2, p2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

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
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return v3

    :catch_1
    move-exception p1

    .line 521
    throw p1

    :cond_4
    :goto_2
    return v1
.end method

.method private downloadGz(Lru/stalker/cop/ModDownload$FileEntry;Ljava/io/File;JJ)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v2, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    const-string v3, "\u041d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u0430 "

    .line 473
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 474
    iget-wide v6, v0, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    cmp-long v6, v4, v6

    const-wide/16 v7, 0x0

    if-lez v6, :cond_0

    .line 476
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    move-wide v4, v7

    .line 479
    :cond_0
    iget-object v6, p0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v6, v6, Lru/stalker/cop/ModDownload$Mod;->base:Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/cop/ModDownload$FileEntry;->path:Ljava/lang/String;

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
    invoke-static {v6, v11}, Lru/stalker/cop/ModDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v11

    .line 480
    iput-object v11, p0, Lru/stalker/cop/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 482
    :try_start_0
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v12, 0x194

    if-eq v6, v12, :cond_9

    .line 484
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

    .line 487
    new-array v9, v3, [B

    .line 488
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

    .line 490
    :goto_3
    :try_start_2
    invoke-virtual {v13, v9}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_4

    .line 491
    invoke-virtual {v14, v9, v12, v2}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v2, v2

    add-long/2addr v7, v2

    .line 493
    iget-object v2, v0, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    add-long v3, p3, v7

    move-object v1, p0

    move-wide/from16 v5, p5

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/ModDownload;->progress(Ljava/lang/String;JJ)V

    .line 494
    invoke-direct {p0}, Lru/stalker/cop/ModDownload;->check()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 496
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

    .line 498
    :cond_5
    iput-object v10, p0, Lru/stalker/cop/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 499
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 501
    iget-wide v2, v0, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    cmp-long v2, v7, v2

    if-nez v2, :cond_6

    return-void

    :cond_6
    new-instance v2, Ljava/io/IOException;

    iget-wide v3, v0, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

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

    .line 488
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

    .line 484
    :cond_8
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 483
    :cond_9
    new-instance v2, Lru/stalker/cop/GameDownload$Fatal;

    iget-object v0, v0, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u041e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    .line 498
    iput-object v10, p0, Lru/stalker/cop/ModDownload;->active:Ljava/net/HttpURLConnection;

    .line 499
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 500
    throw v0
.end method

.method static fetch(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/cop/ModDownload$Mod;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p1

    .line 130
    const-string v2, "size"

    const-string v3, "about"

    const-string v4, "game"

    const-string v5, ".mods_catalog.json"

    const-string v6, "mods"

    const-string v7, "title"

    .line 0
    const-string v0, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    const/4 v8, 0x0

    .line 130
    sput-object v8, Lru/stalker/cop/ModDownload;->fallbackNote:Ljava/lang/String;

    .line 131
    invoke-static {v1}, Lru/stalker/cop/ModDownload;->manifestUrl(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    .line 132
    invoke-static {v9, v8}, Lru/stalker/cop/ModDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v10

    .line 134
    :try_start_0
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 137
    :try_start_1
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12

    .line 138
    div-int/lit8 v13, v12, 0x64

    const/4 v14, 0x2

    if-ne v13, v14, :cond_1

    .line 139
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    invoke-static {v12}, Lru/stalker/cop/ModDownload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v12

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v12, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 140
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-eqz v1, :cond_0

    .line 142
    :try_start_2
    new-instance v11, Ljava/io/FileOutputStream;

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v11, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 143
    :try_start_3
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 144
    :try_start_4
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v13, v0

    .line 142
    :try_start_5
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v13
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :catch_0
    move-exception v0

    move-object v11, v12

    goto :goto_2

    :catch_1
    :cond_0
    :goto_1
    move-object v1, v8

    goto :goto_4

    .line 138
    :cond_1
    :try_start_7
    new-instance v13, Ljava/io/IOException;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v13
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    :catch_2
    move-exception v0

    :goto_2
    if-nez v1, :cond_2

    move-object v12, v8

    goto :goto_3

    .line 148
    :cond_2
    :try_start_8
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_3
    if-eqz v12, :cond_3

    .line 149
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v1
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    if-eqz v1, :cond_3

    .line 151
    :try_start_9
    new-instance v1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v12

    invoke-static {v12}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v12

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v12, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    move-object v12, v1

    goto :goto_1

    :catch_3
    :cond_3
    move-object v1, v0

    move-object v12, v11

    .line 156
    :goto_4
    :try_start_a
    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_4

    .line 157
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v12, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    move-object v5, v0

    const/4 v0, 0x0

    const/4 v13, 0x0

    .line 159
    :goto_5
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v14
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_6
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    const-string v15, "downloads"

    const-string v8, "manual"

    const-string v11, "id"

    move-object/from16 v16, v1

    const-string v1, "coc"

    const/16 v17, 0x1

    if-ge v0, v14, :cond_7

    .line 160
    :try_start_b
    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_6

    .line 161
    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 162
    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_5

    move/from16 v13, v17

    goto :goto_6

    .line 163
    :cond_5
    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    add-int/lit8 v0, v0, -0x1

    :cond_6
    :goto_6
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, v16

    const/4 v8, 0x0

    goto :goto_5

    :cond_7
    if-nez v13, :cond_9

    .line 167
    :try_start_c
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v13, "cop/coc/manifest.json"

    invoke-virtual {v0, v13}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v13
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_4
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_6
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 168
    :try_start_d
    new-instance v0, Lorg/json/JSONObject;

    new-instance v14, Ljava/lang/String;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    move-object/from16 v18, v10

    :try_start_e
    invoke-static {v13}, Lru/stalker/cop/ModDownload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v10
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    move-object/from16 p0, v13

    :try_start_f
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v14, v10, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v14}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 169
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    if-eqz p0, :cond_a

    .line 170
    :try_start_10
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_5
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_7
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_a

    :catchall_2
    move-exception v0

    goto :goto_8

    :catchall_3
    move-exception v0

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object/from16 v18, v10

    :goto_7
    move-object/from16 p0, v13

    :goto_8
    move-object v10, v0

    if-eqz p0, :cond_8

    .line 167
    :try_start_11
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    :try_start_12
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_9
    throw v10
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_5
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_7
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    :catch_4
    :cond_9
    move-object/from16 v18, v10

    .line 172
    :catch_5
    :cond_a
    :goto_a
    :try_start_13
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_c

    if-nez v16, :cond_b

    goto :goto_b

    :cond_b
    throw v16

    :cond_c
    :goto_b
    if-eqz v16, :cond_e

    .line 173
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_d
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0421\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u0441 \u0441\u0430\u0439\u0442\u0430 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u0441\u044f ("

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") \u2014 \u043f\u043e\u043a\u0430 \u0432\u0438\u0434\u043d\u0430 \u0442\u043e\u043b\u044c\u043a\u043e CoC. \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb, \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb \u0438 \u0434\u0440\u0443\u0433\u0438\u0435 \u043c\u043e\u0434\u044b \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f, \u043a\u043e\u0433\u0434\u0430 \u0441\u043f\u0438\u0441\u043e\u043a \u043f\u0440\u0438\u0434\u0451\u0442: \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438\u043b\u0438 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435 \u00ab\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2192 \u0427\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441\u00bb \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c\u00bb."

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/ModDownload;->fallbackNote:Ljava/lang/String;

    :cond_e
    const/16 v0, 0x2f

    .line 176
    invoke-virtual {v9, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/4 v10, 0x0

    invoke-virtual {v9, v10, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 177
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 178
    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    move v9, v10

    :goto_d
    if-eqz v6, :cond_22

    .line 179
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v9, v12, :cond_22

    .line 180
    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 181
    const-string v13, "cop"

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_f

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_f

    move-object/from16 v21, v0

    move-object/from16 v16, v1

    move-object/from16 v19, v4

    move-object/from16 p0, v6

    move-object/from16 v20, v8

    :goto_e
    move v6, v9

    goto/16 :goto_1b

    .line 182
    :cond_f
    new-instance v13, Lru/stalker/cop/ModDownload$Mod;

    invoke-direct {v13}, Lru/stalker/cop/ModDownload$Mod;-><init>()V

    .line 183
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    .line 184
    iget-object v14, v13, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v12, v7, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    .line 185
    const-string v14, "version"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    .line 186
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lru/stalker/cop/ModDownload$Mod;->about:Ljava/lang/String;

    .line 187
    const-string v14, "dir"

    iget-object v10, v13, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v12, v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v13, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    .line 188
    iput-object v0, v13, Lru/stalker/cop/ModDownload$Mod;->base:Ljava/lang/String;

    .line 189
    iget-object v10, v13, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_11

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_10

    goto :goto_f

    :cond_10
    const/4 v10, 0x0

    goto :goto_10

    :cond_11
    :goto_f
    move/from16 v10, v17

    :goto_10
    iput-boolean v10, v13, Lru/stalker/cop/ModDownload$Mod;->manual:Z

    .line 190
    const-string v10, "verification"

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v13, Lru/stalker/cop/ModDownload$Mod;->verification:Ljava/lang/String;

    .line 191
    const-string v10, "installation"

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    iget-object v14, v13, Lru/stalker/cop/ModDownload$Mod;->installation:Ljava/util/List;

    invoke-static {v10, v14}, Lru/stalker/cop/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 192
    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_13 .. :try_end_13} :catch_7
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    move-object/from16 v16, v1

    const/4 v14, 0x0

    .line 193
    :goto_11
    const-string v1, "https://"

    move-object/from16 v19, v4

    const-string v4, "url"

    if-eqz v10, :cond_14

    move-object/from16 p0, v6

    :try_start_14
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v14, v6, :cond_15

    .line 194
    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_13

    move-object/from16 v20, v8

    .line 195
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_12

    .line 196
    :cond_12
    new-instance v1, Lru/stalker/cop/ModDownload$DownloadLink;

    invoke-direct {v1}, Lru/stalker/cop/ModDownload$DownloadLink;-><init>()V

    .line 197
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lru/stalker/cop/ModDownload$DownloadLink;->title:Ljava/lang/String;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lru/stalker/cop/ModDownload$DownloadLink;->url:Ljava/lang/String;

    .line 198
    iget-object v4, v13, Lru/stalker/cop/ModDownload$Mod;->downloads:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_13
    move-object/from16 v20, v8

    :goto_12
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v6, p0

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    goto :goto_11

    :cond_14
    move-object/from16 p0, v6

    :cond_15
    move-object/from16 v20, v8

    .line 200
    iget-object v6, v13, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    const-string v8, "[a-z0-9_]+"

    invoke-virtual {v6, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_16

    move-object/from16 v21, v0

    goto/16 :goto_e

    .line 201
    :cond_16
    const-string v6, "tagline"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v13, Lru/stalker/cop/ModDownload$Mod;->tagline:Ljava/lang/String;

    .line 202
    const-string v6, "authors"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v13, Lru/stalker/cop/ModDownload$Mod;->authors:Ljava/lang/String;

    .line 203
    const-string v6, "port"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v13, Lru/stalker/cop/ModDownload$Mod;->port:Ljava/lang/String;

    move v6, v9

    .line 204
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v13, Lru/stalker/cop/ModDownload$Mod;->size:J

    .line 205
    const-string v8, "cover"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lru/stalker/cop/ModDownload;->media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v13, Lru/stalker/cop/ModDownload$Mod;->cover:Ljava/lang/String;

    .line 206
    const-string v8, "description"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    iget-object v9, v13, Lru/stalker/cop/ModDownload$Mod;->description:Ljava/util/List;

    invoke-static {v8, v9}, Lru/stalker/cop/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 207
    const-string v8, "tags"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    iget-object v9, v13, Lru/stalker/cop/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-static {v8, v9}, Lru/stalker/cop/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 208
    const-string v8, "requirements"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    iget-object v9, v13, Lru/stalker/cop/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-static {v8, v9}, Lru/stalker/cop/ModDownload;->strings(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 209
    const-string v8, "source"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_17

    .line 210
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 211
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v13, Lru/stalker/cop/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    .line 212
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v13, Lru/stalker/cop/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    .line 214
    :cond_17
    const-string v1, "features"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v10, 0x0

    :goto_13
    if-eqz v1, :cond_19

    .line 215
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v10, v4, :cond_19

    .line 216
    invoke-virtual {v1, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_18

    .line 217
    iget-object v8, v13, Lru/stalker/cop/ModDownload$Mod;->features:Ljava/util/List;

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v14, "text"

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v9, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_18
    add-int/lit8 v10, v10, 0x1

    goto :goto_13

    .line 219
    :cond_19
    const-string v1, "gallery"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v10, 0x0

    :goto_14
    if-eqz v1, :cond_1c

    .line 220
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v10, v4, :cond_1c

    .line 221
    invoke-virtual {v1, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1a

    const/4 v8, 0x0

    goto :goto_15

    .line 222
    :cond_1a
    const-string v8, "img"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lru/stalker/cop/ModDownload;->media(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_15
    if-nez v8, :cond_1b

    goto :goto_16

    .line 224
    :cond_1b
    new-instance v9, Lru/stalker/cop/ModDownload$Shot;

    invoke-direct {v9}, Lru/stalker/cop/ModDownload$Shot;-><init>()V

    .line 225
    iput-object v8, v9, Lru/stalker/cop/ModDownload$Shot;->url:Ljava/lang/String;

    .line 226
    const-string v8, "caption"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lru/stalker/cop/ModDownload$Shot;->caption:Ljava/lang/String;

    .line 227
    const-string v8, "art"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v9, Lru/stalker/cop/ModDownload$Shot;->art:Z

    .line 228
    iget-object v4, v13, Lru/stalker/cop/ModDownload$Mod;->gallery:Ljava/util/List;

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_16
    add-int/lit8 v10, v10, 0x1

    goto :goto_14

    .line 230
    :cond_1c
    iget-boolean v1, v13, Lru/stalker/cop/ModDownload$Mod;->manual:Z

    if-eqz v1, :cond_1d

    const/4 v1, 0x0

    goto :goto_17

    :cond_1d
    const-string v1, "parts"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_17
    const/4 v10, 0x0

    :goto_18
    if-eqz v1, :cond_21

    .line 231
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v10, v4, :cond_21

    .line 232
    invoke-virtual {v1, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 233
    new-instance v8, Lru/stalker/cop/ModDownload$Part;

    invoke-direct {v8}, Lru/stalker/cop/ModDownload$Part;-><init>()V

    .line 234
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    .line 235
    iget-object v9, v8, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v4, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lru/stalker/cop/ModDownload$Part;->title:Ljava/lang/String;

    .line 236
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lru/stalker/cop/ModDownload$Part;->about:Ljava/lang/String;

    .line 237
    const-string v9, "required"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    iput-boolean v9, v8, Lru/stalker/cop/ModDownload$Part;->required:Z

    .line 238
    const-string v9, "default"

    iget-boolean v12, v8, Lru/stalker/cop/ModDownload$Part;->required:Z

    invoke-virtual {v4, v9, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, v8, Lru/stalker/cop/ModDownload$Part;->def:Z

    .line 239
    const-string v9, "files"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v9, 0x0

    :goto_19
    if-eqz v4, :cond_20

    .line 240
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v9, v12, :cond_20

    .line 241
    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 242
    new-instance v14, Lru/stalker/cop/ModDownload$FileEntry;

    invoke-direct {v14}, Lru/stalker/cop/ModDownload$FileEntry;-><init>()V

    move-object/from16 v21, v0

    .line 243
    const-string v0, "name"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    .line 244
    const-string v0, "path"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->path:Ljava/lang/String;

    move-object/from16 v22, v1

    .line 245
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    .line 246
    const-string v0, "gz"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    .line 247
    const-string v0, "crc"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    .line 248
    iget-object v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    const-string v1, "[A-Za-z0-9_.\\-]+\\.db[0-9a-z]?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, v14, Lru/stalker/cop/ModDownload$FileEntry;->path:Ljava/lang/String;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_1a

    .line 249
    :cond_1e
    iget-object v0, v8, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1f
    :goto_1a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    goto :goto_19

    :cond_20
    move-object/from16 v21, v0

    move-object/from16 v22, v1

    .line 251
    iget-object v0, v13, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    goto/16 :goto_18

    :cond_21
    move-object/from16 v21, v0

    .line 253
    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_14
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_14} :catch_7
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    :goto_1b
    add-int/lit8 v9, v6, 0x1

    move-object/from16 v6, p0

    move-object/from16 v1, v16

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    const/4 v10, 0x0

    goto/16 :goto_d

    .line 259
    :cond_22
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v5

    :catchall_6
    move-exception v0

    move-object/from16 v18, v10

    goto :goto_1c

    :catch_6
    move-object/from16 v18, v10

    .line 257
    :catch_7
    :try_start_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    :catchall_7
    move-exception v0

    .line 259
    :goto_1c
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 260
    throw v0
.end method

.method private fetchOne(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;JJ)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v2, p2

    .line 413
    const-string v9, "\u0430\u0440\u0445\u0438\u0432 "

    new-instance v3, Ljava/io/File;

    iget-object v0, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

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

    .line 416
    :goto_0
    invoke-direct/range {p0 .. p0}, Lru/stalker/cop/ModDownload;->check()V

    .line 418
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v4, v2, Lru/stalker/cop/ModDownload$FileEntry;->gz:J
    :try_end_0
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_7
    .catch Lru/stalker/cop/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5

    cmp-long v0, v0, v4

    if-eqz v0, :cond_0

    move-object/from16 v1, p0

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    :try_start_1
    invoke-direct/range {v1 .. v7}, Lru/stalker/cop/ModDownload;->downloadGz(Lru/stalker/cop/ModDownload$FileEntry;Ljava/io/File;JJ)V
    :try_end_1
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lru/stalker/cop/GameDownload$Fatal; {:try_start_1 .. :try_end_1} :catch_1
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

    .line 430
    :goto_1
    iget-object v0, v1, Lru/stalker/cop/ModDownload;->ui:Lru/stalker/cop/GameDownload$Listener;

    iget-object v4, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Lru/stalker/cop/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 431
    new-instance v4, Ljava/io/File;

    iget-object v0, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".part"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v8, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 432
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v5, 0x40000

    .line 434
    new-array v6, v5, [B

    .line 435
    :try_start_2
    new-instance v7, Ljava/util/zip/GZIPInputStream;

    new-instance v10, Ljava/io/BufferedInputStream;

    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v10, v12, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    const/high16 v5, 0x10000

    invoke-direct {v7, v10, v5}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_2
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 436
    :try_start_3
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-wide/16 v12, 0x0

    .line 438
    :goto_2
    :try_start_4
    invoke-virtual {v7, v6}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_1

    .line 439
    invoke-virtual {v5, v6, v11, v10}, Ljava/io/OutputStream;->write([BII)V

    .line 440
    invoke-virtual {v0, v6, v11, v10}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long v14, v10

    add-long/2addr v12, v14

    .line 442
    invoke-direct {v1}, Lru/stalker/cop/ModDownload;->check()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 444
    :cond_1
    :try_start_5
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 456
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

    .line 457
    iget-wide v5, v2, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    cmp-long v5, v12, v5

    if-nez v5, :cond_6

    iget-object v5, v2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, v2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 464
    :cond_2
    invoke-static/range {p1 .. p2}, Lru/stalker/cop/ModDownload;->targetFile(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    new-instance v2, Lru/stalker/cop/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 466
    :cond_4
    :goto_3
    invoke-virtual {v4, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 468
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 469
    iget-object v0, v1, Lru/stalker/cop/ModDownload;->crcCache:Ljava/util/Set;

    iget-object v3, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-wide v4, v2, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    iget-object v2, v2, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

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

    .line 466
    :cond_5
    new-instance v2, Lru/stalker/cop/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 459
    :cond_6
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 461
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 462
    new-instance v0, Ljava/io/IOException;

    iget-object v2, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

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

    .line 435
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
    .catch Lru/stalker/cop/GameDownload$Cancelled; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3

    :catch_3
    move-exception v0

    .line 451
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 453
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 454
    new-instance v3, Ljava/io/IOException;

    iget-object v2, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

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

    .line 446
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 447
    throw v0

    :catch_5
    move-exception v0

    move-object/from16 v1, p0

    .line 423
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

    .line 424
    :cond_7
    new-instance v0, Lru/stalker/cop/GameDownload$Fatal;

    const-string v2, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e."

    invoke-direct {v0, v2}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_7
    add-int/lit8 v12, v12, 0x1

    const/16 v4, 0x28

    if-gt v12, v4, :cond_9

    .line 426
    iget-object v0, v1, Lru/stalker/cop/ModDownload;->ui:Lru/stalker/cop/GameDownload$Listener;

    const-string v4, "\u0421\u0432\u044f\u0437\u044c \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0430\u0441\u044c, \u043f\u043e\u0432\u0442\u043e\u0440 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434\u2026"

    invoke-interface {v0, v4}, Lru/stalker/cop/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    mul-int/lit8 v0, v12, 0x2

    add-int/lit8 v0, v0, 0x2

    const/16 v4, 0x1e

    .line 427
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-direct {v1, v4, v5}, Lru/stalker/cop/ModDownload;->sleep(J)V

    goto/16 :goto_0

    .line 425
    :cond_9
    throw v0

    :catch_6
    move-exception v0

    goto :goto_8

    :catch_7
    move-exception v0

    :goto_8
    move-object/from16 v1, p0

    .line 421
    :goto_9
    throw v0
.end method

.method static gb(J)Ljava/lang/String;
    .locals 3

    .line 606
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

.method static installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;
    .locals 6

    .line 270
    invoke-static {p0, p1}, Lru/stalker/cop/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 272
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, ".mod.json"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 273
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 275
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 276
    new-instance v2, Lru/stalker/cop/ModDownload$Installed;

    invoke-direct {v2}, Lru/stalker/cop/ModDownload$Installed;-><init>()V

    .line 277
    const-string v3, "version"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    .line 278
    const-string v3, "parts"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v3, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 279
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    iget-object v4, v2, Lru/stalker/cop/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v2

    .line 283
    :catch_0
    :cond_2
    const-string v0, "coc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-static {p0}, Lru/stalker/cop/CocFiles;->installed(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    const-string v0, "gunslinger"

    .line 284
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {p0}, Lru/stalker/cop/GameFiles;->gunslingerStatus(Ljava/io/File;)I

    move-result p0

    if-ne p0, v2, :cond_5

    .line 285
    :cond_4
    new-instance p0, Lru/stalker/cop/ModDownload$Installed;

    invoke-direct {p0}, Lru/stalker/cop/ModDownload$Installed;-><init>()V

    .line 286
    iput-boolean v2, p0, Lru/stalker/cop/ModDownload$Installed;->manual:Z

    return-object p0

    :cond_5
    return-object v1
.end method

.method static manifestUrl(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 94
    const-string v0, "/"

    if-eqz p0, :cond_3

    invoke-static {}, Lru/stalker/cop/ShopApi;->devDevice()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 95
    new-instance v1, Ljava/io/File;

    const-string v2, "mods_base"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 98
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

    .line 99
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

    .line 100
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

    .line 101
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

    .line 105
    :catch_0
    :cond_3
    const-string p0, "https://stalker-mobile.ru/files/mods/manifest.json"

    return-object p0
.end method

.method private static markerHas(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z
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
    iget-object v0, p1, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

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

    .line 110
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

    .line 112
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

.method static modDir(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)Ljava/io/File;
    .locals 1

    .line 264
    iget-object v0, p1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p0, v0}, Lru/stalker/cop/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 265
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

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

    .line 586
    invoke-static {p0}, Lru/stalker/cop/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 v0, 0x3a98

    .line 587
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x7530

    .line 588
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 589
    const-string v0, "User-Agent"

    const-string v1, "StalkerMobile-cop"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    const-string v0, "Accept-Encoding"

    const-string v1, "identity"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 591
    const-string v0, "Range"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method private progress(Ljava/lang/String;JJ)V
    .locals 9

    .line 567
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 568
    iget-wide v2, p0, Lru/stalker/cop/ModDownload;->lastReport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    cmp-long v2, p2, p4

    if-gez v2, :cond_0

    return-void

    .line 569
    :cond_0
    iput-wide v0, p0, Lru/stalker/cop/ModDownload;->lastReport:J

    .line 570
    iget-object v3, p0, Lru/stalker/cop/ModDownload;->ui:Lru/stalker/cop/GameDownload$Listener;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-interface/range {v3 .. v8}, Lru/stalker/cop/GameDownload$Listener;->onProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 597
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 598
    new-array v1, v1, [B

    .line 600
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 601
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    .line 602
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_2

    .line 596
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

.method private static ready(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z
    .locals 2

    .line 312
    invoke-static {p0, p1}, Lru/stalker/cop/ModDownload;->targetFile(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Ljava/io/File;

    move-result-object p0

    .line 313
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide p0, p1, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    cmp-long p0, v0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static remove(Ljava/io/File;Ljava/lang/String;)Z
    .locals 7

    .line 317
    const-string v0, "coc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lru/stalker/cop/CocFiles;->remove(Ljava/io/File;)Z

    move-result p0

    return p0

    .line 318
    :cond_0
    invoke-static {p0, p1}, Lru/stalker/cop/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 p1, 0x1

    if-nez p0, :cond_1

    return p1

    .line 321
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 322
    array-length v2, v0

    move v4, p1

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v5, v0, v3

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v5

    if-nez v5, :cond_2

    move v4, v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move v4, p1

    .line 323
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_5

    if-eqz v4, :cond_5

    return p1

    :cond_5
    return v1
.end method

.method private sleep(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/cop/GameDownload$Cancelled;
        }
    .end annotation

    .line 578
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 579
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    .line 580
    invoke-direct {p0}, Lru/stalker/cop/ModDownload;->check()V

    const-wide/16 p1, 0xc8

    .line 581
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p1, Lru/stalker/cop/GameDownload$Cancelled;

    invoke-direct {p1}, Lru/stalker/cop/GameDownload$Cancelled;-><init>()V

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

    .line 116
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 117
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    .line 118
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

.method private static targetFile(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Ljava/io/File;
    .locals 2

    .line 304
    const-string v0, "coc"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 305
    iget-object v0, p1, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-static {p0, v0}, Lru/stalker/cop/CocFiles;->archive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 308
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private writeMarker(Ljava/io/File;Z)V
    .locals 7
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

    iget-object v2, p0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 547
    const-string v1, "version"

    iget-object v2, p0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 548
    const-string v1, "complete"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 549
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 550
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 551
    iget-object v3, p0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v3, v3, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/ModDownload$Part;

    .line 552
    iget-boolean v5, v4, Lru/stalker/cop/ModDownload$Part;->required:Z

    if-nez v5, :cond_1

    iget-object v5, p0, Lru/stalker/cop/ModDownload;->parts:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 553
    :cond_1
    iget-object v5, v4, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    if-eqz p2, :cond_0

    .line 554
    iget-object v4, v4, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/ModDownload$FileEntry;

    iget-object v6, v5, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    iget-object v5, v5, Lru/stalker/cop/ModDownload$FileEntry;->crc:Ljava/lang/String;

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 556
    :cond_2
    const-string p2, "parts"

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 557
    const-string p2, "files"

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 558
    new-instance p2, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, ".mod.json"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 559
    :try_start_1
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 560
    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p1

    .line 558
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

    .line 562
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 343
    iget-object v0, p0, Lru/stalker/cop/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 344
    iget-object v0, p0, Lru/stalker/cop/ModDownload;->active:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 345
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

    .line 349
    iget-object v1, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-boolean v1, v1, Lru/stalker/cop/ModDownload$Mod;->manual:Z

    if-nez v1, :cond_13

    iget-object v1, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v1, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    const-string v2, "coc"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 351
    iget-object v1, v0, Lru/stalker/cop/ModDownload;->gameDir:Ljava/io/File;

    iget-object v2, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    invoke-static {v1, v2}, Lru/stalker/cop/ModDownload;->modDir(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)Ljava/io/File;

    move-result-object v1

    .line 352
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lru/stalker/cop/GameDownload$Fatal;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 354
    :cond_1
    :goto_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 355
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 357
    iget-object v5, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v5, v5, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v8, 0x0

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/cop/ModDownload$Part;

    .line 358
    iget-object v11, v10, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_3
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lru/stalker/cop/ModDownload$FileEntry;

    .line 359
    iget-object v13, v12, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 360
    iget-boolean v13, v10, Lru/stalker/cop/ModDownload$Part;->required:Z

    if-nez v13, :cond_4

    iget-object v13, v0, Lru/stalker/cop/ModDownload;->parts:Ljava/util/Set;

    iget-object v14, v10, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v13, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    goto :goto_1

    .line 361
    :cond_4
    iget-object v13, v12, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 362
    invoke-static {v1, v12}, Lru/stalker/cop/ModDownload;->ready(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-direct {v0, v1, v12}, Lru/stalker/cop/ModDownload;->crcOk(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;)Z

    move-result v13

    if-nez v13, :cond_3

    .line 363
    :cond_5
    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 364
    iget-wide v12, v12, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    add-long/2addr v8, v12

    goto :goto_1

    .line 368
    :cond_6
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    const/4 v10, 0x0

    if-eqz v5, :cond_8

    .line 369
    array-length v11, v5

    move v12, v10

    :goto_2
    if-ge v12, v11, :cond_8

    aget-object v13, v5, v12

    .line 370
    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    .line 371
    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v3, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v2, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_7

    .line 372
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    :cond_7
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 376
    :cond_8
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/ModDownload$FileEntry;

    iget-wide v6, v3, Lru/stalker/cop/ModDownload$FileEntry;->size:J

    add-long/2addr v11, v6

    iget-wide v5, v3, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    goto :goto_3

    .line 377
    :cond_9
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    add-long/2addr v11, v13

    cmp-long v5, v11, v2

    if-gtz v5, :cond_12

    .line 380
    invoke-direct {v0, v1, v10}, Lru/stalker/cop/ModDownload;->writeMarker(Ljava/io/File;Z)V

    .line 383
    iget-object v2, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-wide v5, v8

    :cond_a
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v7, 0x1

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/ModDownload$Part;

    .line 384
    iget-boolean v8, v3, Lru/stalker/cop/ModDownload$Part;->required:Z

    if-nez v8, :cond_b

    iget-object v8, v0, Lru/stalker/cop/ModDownload;->parts:Ljava/util/Set;

    iget-object v9, v3, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_4

    .line 386
    :cond_b
    iget-object v8, v3, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v10

    :cond_c
    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lru/stalker/cop/ModDownload$FileEntry;

    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    move v9, v7

    goto :goto_5

    :cond_d
    if-nez v9, :cond_e

    goto :goto_4

    .line 388
    :cond_e
    iget-object v7, v3, Lru/stalker/cop/ModDownload$Part;->title:Ljava/lang/String;

    .line 391
    :try_start_0
    iget-object v8, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v8, v8, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/cop/ModDownload;->mod:Lru/stalker/cop/ModDownload$Mod;

    iget-object v9, v9, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v11, v3, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v19

    new-instance v12, Lru/stalker/cop/ModDownload$1;

    invoke-direct {v12, v0, v7}, Lru/stalker/cop/ModDownload$1;-><init>(Lru/stalker/cop/ModDownload;Ljava/lang/String;)V

    iget-object v7, v0, Lru/stalker/cop/ModDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v21, v7

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    move-object/from16 v18, v11

    move-object/from16 v20, v12

    invoke-static/range {v16 .. v21}, Lru/stalker/hub/P2p;->modPart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Z

    move-result v7
    :try_end_0
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_a

    .line 400
    iget-object v3, v3, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/ModDownload$FileEntry;

    invoke-interface {v4, v7}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    iget-wide v7, v7, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    sub-long/2addr v5, v7

    goto :goto_6

    .line 398
    :catch_0
    new-instance v1, Lru/stalker/cop/GameDownload$Cancelled;

    invoke-direct {v1}, Lru/stalker/cop/GameDownload$Cancelled;-><init>()V

    throw v1

    .line 403
    :cond_10
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const-wide/16 v3, 0x0

    :goto_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ModDownload$FileEntry;

    .line 404
    invoke-direct {v0}, Lru/stalker/cop/ModDownload;->check()V

    .line 405
    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/ModDownload;->fetchOne(Ljava/io/File;Lru/stalker/cop/ModDownload$FileEntry;JJ)V

    move-wide/from16 v22, v5

    move-object v6, v1

    move-wide/from16 v0, v22

    .line 406
    iget-wide v9, v2, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    add-long/2addr v3, v9

    .line 407
    iget-object v2, v2, Lru/stalker/cop/ModDownload$FileEntry;->name:Ljava/lang/String;

    move-object v1, v2

    move-wide v2, v3

    move-wide/from16 v4, v22

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/ModDownload;->progress(Ljava/lang/String;JJ)V

    move-object v1, v6

    move-wide v5, v4

    move-wide v3, v2

    goto :goto_7

    :cond_11
    move-object v6, v1

    .line 409
    invoke-direct {v0, v6, v7}, Lru/stalker/cop/ModDownload;->writeMarker(Ljava/io/File;Z)V

    return-void

    .line 379
    :cond_12
    new-instance v1, Lru/stalker/cop/GameDownload$Fatal;

    invoke-static {v11, v12}, Lru/stalker/cop/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3}, Lru/stalker/cop/ModDownload;->gb(J)Ljava/lang/String;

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

    invoke-direct {v1, v2}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    .line 350
    :cond_13
    new-instance v1, Ljava/io/IOException;

    const-string v2, "CoC \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u0435\u0442\u0441\u044f \u0441 ModDB. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u043d\u0441\u0442\u0440\u0443\u043a\u0446\u0438\u044e \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
