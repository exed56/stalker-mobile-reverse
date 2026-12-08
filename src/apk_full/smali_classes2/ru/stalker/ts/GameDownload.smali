.class final Lru/stalker/ts/GameDownload;
.super Ljava/lang/Object;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/ts/GameDownload$Listener;,
        Lru/stalker/ts/GameDownload$Fatal;,
        Lru/stalker/ts/GameDownload$Item;,
        Lru/stalker/ts/GameDownload$Cancelled;,
        Lru/stalker/ts/GameDownload$HttpError;,
        Lru/stalker/ts/GameDownload$ZipStream;,
        Lru/stalker/ts/GameDownload$Entry;
    }
.end annotation


# static fields
.field private static final DIRECT_FILES:[Ljava/lang/String;

.field private static final DIRECT_OPTIONAL:[Ljava/lang/String;

.field private static final GAME_BYTES:J = 0x8351dfeccL

.field private static final GAME_DIRS:[Ljava/lang/String;

.field private static final MAX_RETRIES:I = 0x28

.field private static final NO_SPACE:Ljava/lang/String; = "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

.field static final PART_PREFIX:Ljava/lang/String; = ".download_"

.field private static final YA:Ljava/lang/String; = "https://cloud-api.yandex.net/v1/disk/public/resources"


# instance fields
.field private volatile active:Ljava/net/HttpURLConnection;

.field private final dir:Ljava/io/File;

.field private lastReport:J

.field private final link:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final ui:Lru/stalker/ts/GameDownload$Listener;

.field private yandexKey:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smle64([BI)J
    .locals 0

    invoke-static {p0, p1}, Lru/stalker/ts/GameDownload;->le64([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static constructor <clinit>()V
    .locals 66

    .line 54
    const-string v64, "content/resources/textures.db9"

    const-string v65, "content/resources/xlocalization.db"

    const-string v1, "content/language/language_eng.db"

    const-string v2, "content/language/language_rus.db"

    const-string v3, "content/language/language_ukr.db"

    const-string v4, "content/patches/xpatch_ts_05.db0"

    const-string v5, "content/patches/xpatch_ts_05.db1"

    const-string v6, "content/patches/xpatch_ts_05.db2"

    const-string v7, "content/patches/xpatch_ts_05.db3"

    const-string v8, "content/resources/ai.db"

    const-string v9, "content/resources/anims.db"

    const-string v10, "content/resources/configs.db"

    const-string v11, "content/resources/levels.db0"

    const-string v12, "content/resources/levels.db1"

    const-string v13, "content/resources/levels.db2"

    const-string v14, "content/resources/levels.db3"

    const-string v15, "content/resources/levels.db4"

    const-string v16, "content/resources/levels.db5"

    const-string v17, "content/resources/meshes.db0"

    const-string v18, "content/resources/meshes.db1"

    const-string v19, "content/resources/meshes.db10"

    const-string v20, "content/resources/meshes.db11"

    const-string v21, "content/resources/meshes.db12"

    const-string v22, "content/resources/meshes.db13"

    const-string v23, "content/resources/meshes.db14"

    const-string v24, "content/resources/meshes.db15"

    const-string v25, "content/resources/meshes.db16"

    const-string v26, "content/resources/meshes.db17"

    const-string v27, "content/resources/meshes.db18"

    const-string v28, "content/resources/meshes.db2"

    const-string v29, "content/resources/meshes.db3"

    const-string v30, "content/resources/meshes.db4"

    const-string v31, "content/resources/meshes.db5"

    const-string v32, "content/resources/meshes.db6"

    const-string v33, "content/resources/meshes.db7"

    const-string v34, "content/resources/meshes.db8"

    const-string v35, "content/resources/meshes.db9"

    const-string v36, "content/resources/root.db"

    const-string v37, "content/resources/scripts.db"

    const-string v38, "content/resources/shaders.db"

    const-string v39, "content/resources/sounds.db0"

    const-string v40, "content/resources/sounds.db1"

    const-string v41, "content/resources/spawns.db"

    const-string v42, "content/resources/textures.db0"

    const-string v43, "content/resources/textures.db1"

    const-string v44, "content/resources/textures.db10"

    const-string v45, "content/resources/textures.db11"

    const-string v46, "content/resources/textures.db12"

    const-string v47, "content/resources/textures.db13"

    const-string v48, "content/resources/textures.db14"

    const-string v49, "content/resources/textures.db15"

    const-string v50, "content/resources/textures.db16"

    const-string v51, "content/resources/textures.db17"

    const-string v52, "content/resources/textures.db18"

    const-string v53, "content/resources/textures.db19"

    const-string v54, "content/resources/textures.db2"

    const-string v55, "content/resources/textures.db20"

    const-string v56, "content/resources/textures.db21"

    const-string v57, "content/resources/textures.db22"

    const-string v58, "content/resources/textures.db3"

    const-string v59, "content/resources/textures.db4"

    const-string v60, "content/resources/textures.db5"

    const-string v61, "content/resources/textures.db6"

    const-string v62, "content/resources/textures.db7"

    const-string v63, "content/resources/textures.db8"

    filled-new-array/range {v1 .. v65}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameDownload;->DIRECT_FILES:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 78
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lru/stalker/ts/GameDownload;->DIRECT_OPTIONAL:[Ljava/lang/String;

    .line 79
    const-string v0, "content/patches"

    const-string v1, "content/language"

    const-string v2, "content/resources"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameDownload;->GAME_DIRS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/ts/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-object p1, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    .line 103
    invoke-static {p2}, Lru/stalker/ts/GameDownload;->normalizeLink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    .line 104
    iput-object p3, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    .line 105
    iput-object p4, p0, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    .line 106
    iput-object p5, p0, Lru/stalker/ts/GameDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private archiveBytes()J
    .locals 14

    .line 474
    sget-object v0, Lru/stalker/ts/GameDownload;->GAME_DIRS:[Ljava/lang/String;

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_2

    aget-object v6, v0, v5

    .line 475
    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 476
    array-length v8, v7

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_1

    aget-object v10, v7, v9

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lru/stalker/ts/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_0

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v2, v10

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-wide v2
.end method

.method private static busy(Ljava/io/IOException;)Z
    .locals 2

    .line 821
    instance-of v0, p0, Lru/stalker/ts/GameDownload$HttpError;

    if-eqz v0, :cond_1

    check-cast p0, Lru/stalker/ts/GameDownload$HttpError;

    iget v0, p0, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v1, 0x1f7

    if-eq v0, v1, :cond_0

    iget p0, p0, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v0, 0x1ad

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private busyWait(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/ts/GameDownload$Cancelled;
        }
    .end annotation

    mul-int/lit8 p1, p1, 0x5

    const/16 v0, 0x1e

    .line 825
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    add-int/2addr p1, v0

    :goto_0
    if-lez p1, :cond_0

    .line 827
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 828
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0435\u0440\u0432\u0435\u0440 \u0440\u0430\u0437\u0434\u0430\u0447\u0438 \u0437\u0430\u043d\u044f\u0442 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0438\u0433\u0440\u043e\u043a\u0430\u043c\u0438 \u2014 \u0436\u0434\u0451\u043c \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430, \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441\u0430\u043c\u0430 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0441)\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/ts/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 829
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :catch_0
    new-instance p1, Lru/stalker/ts/GameDownload$Cancelled;

    invoke-direct {p1}, Lru/stalker/ts/GameDownload$Cancelled;-><init>()V

    throw p1

    :cond_0
    return-void
.end method

.method private check()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/ts/GameDownload$Cancelled;
        }
    .end annotation

    .line 859
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lru/stalker/ts/GameDownload$Cancelled;

    invoke-direct {v0}, Lru/stalker/ts/GameDownload$Cancelled;-><init>()V

    throw v0
.end method

.method private checkSpace(J)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/ts/GameDownload$Fatal;
        }
    .end annotation

    .line 878
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_1

    const-wide/32 v2, 0xc800000

    add-long/2addr v2, p1

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    goto :goto_0

    .line 880
    :cond_0
    new-instance v2, Lru/stalker/ts/GameDownload$Fatal;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p1, v4

    .line 881
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    long-to-double v0, v0

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 880
    const-string p2, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430: \u043d\u0443\u0436\u043d\u043e \u0435\u0449\u0451 %.1f \u0413\u0411, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e %.1f \u0413\u0411"

    invoke-static {v3, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2e

    const/16 v0, 0x2c

    .line 881
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0441\u043d\u043e\u0432\u0430."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    return-void
.end method

.method private downloadFile(Lru/stalker/ts/GameDownload$Item;Ljava/io/File;JJ)J
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 402
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 403
    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 405
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    move-wide v1, v5

    .line 408
    :cond_0
    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    return-wide v1

    .line 409
    :cond_1
    invoke-direct/range {p0 .. p1}, Lru/stalker/ts/GameDownload;->urlFor(Lru/stalker/ts/GameDownload$Item;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v7, p0

    invoke-direct {v7, v3, v1, v2}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v3

    cmp-long v4, v1, v5

    const/4 v13, 0x0

    if-lez v4, :cond_2

    .line 410
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v8, 0xce

    if-ne v4, v8, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    move v4, v13

    :goto_0
    sub-long v14, p3, v1

    if-nez v4, :cond_3

    move-wide v1, v5

    .line 413
    :cond_3
    const-string v8, "Content-Type"

    invoke-static {v3, v8}, Lru/stalker/ts/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "text/html"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    const/high16 v8, 0x40000

    .line 417
    new-array v8, v8, [B

    .line 418
    :try_start_0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    new-instance v10, Ljava/io/FileOutputStream;

    move-object/from16 v11, p2

    invoke-direct {v10, v11, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 420
    :goto_1
    :try_start_2
    invoke-virtual {v9, v8}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    .line 421
    invoke-virtual {v10, v8, v13, v4}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v11, v4

    add-long/2addr v1, v11

    move-object v4, v8

    .line 423
    iget-object v8, v0, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v11, v9

    move-object v12, v10

    add-long v9, v14, v1

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-wide/from16 v11, p5

    :try_start_3
    invoke-direct/range {v7 .. v12}, Lru/stalker/ts/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 424
    invoke-direct/range {p0 .. p0}, Lru/stalker/ts/GameDownload;->check()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v7, p0

    move-object v8, v4

    move-object/from16 v9, v16

    move-object/from16 v10, v17

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_4
    move-object/from16 v16, v9

    move-object/from16 v17, v10

    .line 426
    :try_start_4
    invoke-virtual/range {v17 .. v17}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v16, :cond_5

    :try_start_5
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 427
    :cond_5
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 429
    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_7

    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    new-instance v3, Ljava/io/IOException;

    iget-wide v4, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "\u0444\u0430\u0439\u043b \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f \u043d\u0430 "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0438\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0431\u0430\u0439\u0442"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_7
    :goto_2
    return-wide v1

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    :goto_3
    move-object v1, v0

    .line 418
    :try_start_6
    invoke-virtual/range {v17 .. v17}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    :try_start_7
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_4
    move-exception v0

    move-object/from16 v16, v9

    :goto_5
    move-object v1, v0

    if-eqz v16, :cond_8

    :try_start_8
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    :try_start_9
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_6
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :catchall_6
    move-exception v0

    .line 427
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 428
    throw v0

    .line 414
    :cond_9
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 415
    new-instance v1, Lru/stalker/ts/GameDownload$Fatal;

    iget-object v0, v0, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0412\u043c\u0435\u0441\u0442\u043e "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0434\u0430\u043b \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u0434\u043b\u044f \u0432\u0441\u0435\u0445."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private downloadFolder(Ljava/util/List;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/ts/GameDownload$Item;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 363
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v2, 0x0

    move-wide v4, v2

    move-wide v6, v4

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/ts/GameDownload$Item;

    .line 364
    iget-wide v9, v8, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v9, v9, v2

    if-lez v9, :cond_0

    iget-wide v9, v8, Lru/stalker/ts/GameDownload$Item;->size:J

    add-long/2addr v6, v9

    .line 365
    :cond_0
    iget-object v9, v8, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    invoke-direct {v1, v9}, Lru/stalker/ts/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 366
    invoke-static {v8, v9}, Lru/stalker/ts/GameDownload;->ready(Lru/stalker/ts/GameDownload$Item;Ljava/io/File;)Z

    move-result v10

    if-eqz v10, :cond_1

    iget-wide v8, v8, Lru/stalker/ts/GameDownload$Item;->size:J

    goto :goto_1

    .line 367
    :cond_1
    invoke-static {v9}, Lru/stalker/ts/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    :goto_1
    add-long/2addr v4, v8

    goto :goto_0

    :cond_2
    cmp-long v0, v6, v2

    if-lez v0, :cond_3

    sub-long v2, v6, v4

    .line 369
    invoke-direct {v1, v2, v3}, Lru/stalker/ts/GameDownload;->checkSpace(J)V

    .line 370
    :cond_3
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lru/stalker/ts/GameDownload$Item;

    .line 371
    iget-object v0, v2, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    invoke-direct {v1, v0}, Lru/stalker/ts/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 372
    invoke-static {v2, v9}, Lru/stalker/ts/GameDownload;->ready(Lru/stalker/ts/GameDownload$Item;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    .line 373
    :cond_4
    invoke-static {v9}, Lru/stalker/ts/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const/4 v10, 0x0

    move v11, v10

    move v12, v11

    move v13, v12

    .line 376
    :goto_3
    invoke-direct {v1}, Lru/stalker/ts/GameDownload;->check()V

    .line 377
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v14

    .line 379
    :try_start_0
    invoke-direct/range {v1 .. v7}, Lru/stalker/ts/GameDownload;->downloadFile(Lru/stalker/ts/GameDownload$Item;Ljava/io/File;JJ)J

    move-result-wide v10
    :try_end_0
    .catch Lru/stalker/ts/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/ts/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v10, v14

    add-long/2addr v4, v10

    .line 395
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_4

    :cond_5
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 396
    :cond_6
    :goto_4
    invoke-virtual {v3, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_7
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    .line 384
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v16

    if-nez v16, :cond_c

    .line 385
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v16

    sub-long v16, v16, v14

    add-long v4, v4, v16

    .line 387
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->busy(Ljava/io/IOException;)Z

    move-result v14

    if-eqz v14, :cond_8

    add-int/lit8 v0, v11, 0x1

    invoke-direct {v1, v11}, Lru/stalker/ts/GameDownload;->busyWait(I)V

    move v11, v0

    goto :goto_3

    :cond_8
    const-wide/32 v14, 0x100000

    cmp-long v11, v16, v14

    if-lez v11, :cond_9

    move v12, v10

    move v13, v12

    .line 391
    :cond_9
    instance-of v11, v0, Lru/stalker/ts/GameDownload$HttpError;

    if-eqz v11, :cond_b

    move-object v11, v0

    check-cast v11, Lru/stalker/ts/GameDownload$HttpError;

    iget v14, v11, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v15, 0x1f4

    if-lt v14, v15, :cond_b

    add-int/lit8 v12, v12, 0x1

    const/16 v14, 0x8

    if-ge v12, v14, :cond_a

    goto :goto_5

    :cond_a
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    iget v2, v11, Lru/stalker/ts/GameDownload$HttpError;->code:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0414\u0438\u0441\u043a \u0440\u0430\u0437 \u0437\u0430 \u0440\u0430\u0437\u043e\u043c \u043e\u0442\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441 \u043e\u0434\u043d\u043e\u0433\u043e \u0438 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430 (\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "). \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0439\u0442\u0435 \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0437\u0430\u043d\u043e\u0432\u043e \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0441\u0441\u044b\u043b\u043a\u0443."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    :goto_5
    add-int/lit8 v11, v13, 0x1

    .line 392
    invoke-direct {v1, v13, v0}, Lru/stalker/ts/GameDownload;->retryPause(ILjava/io/IOException;)V

    move v13, v11

    move v11, v10

    goto/16 :goto_3

    .line 384
    :cond_c
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    const-string v2, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

    invoke-direct {v0, v2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1
    move-exception v0

    goto :goto_6

    :catch_2
    move-exception v0

    .line 382
    :goto_6
    throw v0

    :cond_d
    return-void
.end method

.method private downloadZip(Lru/stalker/ts/GameDownload$Item;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 436
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dl_zip_offset_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 437
    iget-object v1, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v2, 0x0

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 439
    iget-wide v6, p1, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v1, v6, v2

    const-string v6, "_size"

    if-lez v1, :cond_0

    iget-object v1, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-wide v8, p1, Lru/stalker/ts/GameDownload$Item;->size:J

    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iget-wide v9, p1, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v1, v7, v9

    if-eqz v1, :cond_0

    move-wide v4, v2

    .line 440
    :cond_0
    iget-wide v7, p1, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v1, v7, v2

    if-lez v1, :cond_2

    .line 441
    iget-object v1, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-wide v8, p1, Lru/stalker/ts/GameDownload$Item;->size:J

    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 443
    iget-wide v7, p1, Lru/stalker/ts/GameDownload$Item;->size:J

    sub-long/2addr v7, v4

    cmp-long v1, v4, v2

    if-nez v1, :cond_1

    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->archiveBytes()J

    move-result-wide v9

    goto :goto_0

    :cond_1
    move-wide v9, v2

    :goto_0
    sub-long/2addr v7, v9

    const-wide v9, 0x8351dfeccL

    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->archiveBytes()J

    move-result-wide v11

    sub-long/2addr v9, v11

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    invoke-direct {p0, v7, v8}, Lru/stalker/ts/GameDownload;->checkSpace(J)V

    :cond_2
    const/4 v1, 0x0

    move v7, v1

    move v8, v7

    .line 447
    :goto_1
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 449
    :try_start_0
    invoke-direct {p0, p1, v4, v5, v0}, Lru/stalker/ts/GameDownload;->streamZip(Lru/stalker/ts/GameDownload$Item;JLjava/lang/String;)V

    cmp-long v9, v4, v2

    if-lez v9, :cond_3

    .line 450
    iget-object v9, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-static {v9}, Lru/stalker/ts/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    sget v10, Lru/stalker/ts/GameFiles;->FULL_ARCHIVES:I

    if-ge v9, v10, :cond_3

    .line 452
    iget-object v9, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-wide v4, v2

    goto :goto_1

    .line 456
    :cond_3
    iget-object v9, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Lru/stalker/ts/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/ts/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v9

    .line 461
    invoke-static {v9}, Lru/stalker/ts/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 462
    iget-object v10, p0, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v10, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v4, v10, v4

    if-lez v4, :cond_4

    move v7, v1

    move v8, v7

    .line 465
    :cond_4
    instance-of v4, v9, Lru/stalker/ts/GameDownload$HttpError;

    if-eqz v4, :cond_6

    move-object v4, v9

    check-cast v4, Lru/stalker/ts/GameDownload$HttpError;

    iget v5, v4, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v12, 0x1f4

    if-lt v5, v12, :cond_6

    add-int/lit8 v8, v8, 0x1

    const/16 v5, 0x8

    if-ge v8, v5, :cond_5

    goto :goto_2

    :cond_5
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    iget v0, v4, Lru/stalker/ts/GameDownload$HttpError;->code:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u0438\u0441\u043a \u0440\u0430\u0437 \u0437\u0430 \u0440\u0430\u0437\u043e\u043c \u043e\u0442\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441 \u043e\u0434\u043d\u043e\u0433\u043e \u0438 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430 (\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "). \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0439\u0442\u0435 \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0437\u0430\u043d\u043e\u0432\u043e \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0441\u0441\u044b\u043b\u043a\u0443."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_2
    add-int/lit8 v4, v7, 0x1

    .line 466
    invoke-direct {p0, v7, v9}, Lru/stalker/ts/GameDownload;->retryPause(ILjava/io/IOException;)V

    move v7, v4

    move-wide v4, v10

    goto/16 :goto_1

    .line 461
    :cond_7
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_1
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    .line 459
    :goto_3
    throw p1
.end method

.method private static enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 904
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method private entryData(Lru/stalker/ts/GameDownload$Entry;Lru/stalker/ts/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/high16 v4, 0x20000

    .line 605
    new-array v5, v4, [B

    .line 607
    iget v6, v0, Lru/stalker/ts/GameDownload$Entry;->method:I

    const-wide/16 v7, 0x0

    if-nez v6, :cond_0

    iget-wide v9, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    cmp-long v6, v9, v7

    if-gez v6, :cond_0

    invoke-direct/range {p0 .. p7}, Lru/stalker/ts/GameDownload;->storedUntilDescriptor(Lru/stalker/ts/GameDownload$Entry;Lru/stalker/ts/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0

    .line 608
    :cond_0
    iget v6, v0, Lru/stalker/ts/GameDownload$Entry;->method:I

    const-string v9, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    const/4 v10, 0x0

    if-nez v6, :cond_4

    .line 609
    iget-wide v11, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    move-wide v13, v7

    :goto_0
    cmp-long v0, v11, v7

    if-lez v0, :cond_3

    move-wide v15, v7

    int-to-long v7, v4

    .line 611
    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v0, v6

    invoke-virtual {v1, v5, v10, v0}, Lru/stalker/ts/GameDownload$ZipStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_2

    if-eqz v2, :cond_1

    .line 613
    invoke-virtual {v2, v5, v10, v0}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v5, v10, v0}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_1
    int-to-long v6, v0

    sub-long/2addr v11, v6

    add-long/2addr v13, v6

    .line 616
    iget-wide v6, v1, Lru/stalker/ts/GameDownload$ZipStream;->pos:J

    move-object/from16 v17, p0

    move-object/from16 v18, p5

    move-wide/from16 v21, p6

    move-wide/from16 v19, v6

    invoke-direct/range {v17 .. v22}, Lru/stalker/ts/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 617
    invoke-direct/range {p0 .. p0}, Lru/stalker/ts/GameDownload;->check()V

    move-wide v7, v15

    goto :goto_0

    .line 612
    :cond_2
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    return-wide v13

    :cond_4
    move-wide v15, v7

    .line 621
    new-instance v4, Ljava/util/zip/Inflater;

    const/4 v6, 0x1

    invoke-direct {v4, v6}, Ljava/util/zip/Inflater;-><init>(Z)V

    const/high16 v6, 0x10000

    .line 622
    new-array v7, v6, [B

    move v8, v10

    move-wide v11, v15

    move-wide v13, v11

    .line 626
    :goto_1
    :try_start_0
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result v17

    if-nez v17, :cond_c

    .line 627
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v17

    if-eqz v17, :cond_8

    move-wide/from16 v17, v11

    .line 628
    iget-wide v10, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    cmp-long v8, v10, v15

    if-ltz v8, :cond_5

    int-to-long v10, v6

    move-object/from16 v23, v7

    iget-wide v6, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    sub-long v6, v6, v17

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    goto :goto_2

    :cond_5
    move-object/from16 v23, v7

    const/high16 v6, 0x10000

    :goto_2
    if-lez v6, :cond_7

    move-object/from16 v7, v23

    const/4 v8, 0x0

    .line 630
    invoke-virtual {v1, v7, v8, v6}, Lru/stalker/ts/GameDownload$ZipStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_6

    int-to-long v10, v6

    add-long v10, v17, v10

    .line 634
    invoke-virtual {v4, v7, v8, v6}, Ljava/util/zip/Inflater;->setInput([BII)V

    move v8, v6

    goto :goto_3

    .line 631
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 629
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0441\u0436\u0430\u0442\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u043a\u043e\u043d\u0447\u0438\u043b\u0438\u0441\u044c \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    move-wide/from16 v17, v11

    move-wide/from16 v10, v17

    .line 638
    :goto_3
    :try_start_1
    invoke-virtual {v4, v5}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v6
    :try_end_1
    .catch Ljava/util/zip/DataFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v6, :cond_9

    if-eqz v2, :cond_9

    const/4 v12, 0x0

    .line 642
    :try_start_2
    invoke-virtual {v2, v5, v12, v6}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v5, v12, v6}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_9
    move-wide/from16 v17, v13

    int-to-long v12, v6

    add-long v13, v17, v12

    if-nez v6, :cond_b

    .line 644
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v6

    if-nez v6, :cond_a

    goto :goto_4

    :cond_a
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    const-string v1, "\u0410\u0440\u0445\u0438\u0432 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d: \u043d\u0443\u0436\u0435\u043d \u0441\u043b\u043e\u0432\u0430\u0440\u044c"

    invoke-direct {v0, v1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 645
    :cond_b
    :goto_4
    iget-wide v2, v1, Lru/stalker/ts/GameDownload$ZipStream;->pos:J

    move-object/from16 v17, p0

    move-object/from16 v18, p5

    move-wide/from16 v21, p6

    move-wide/from16 v19, v2

    invoke-direct/range {v17 .. v22}, Lru/stalker/ts/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 646
    invoke-direct/range {p0 .. p0}, Lru/stalker/ts/GameDownload;->check()V

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-wide v11, v10

    const/high16 v6, 0x10000

    const/4 v10, 0x0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 640
    new-instance v1, Lru/stalker/ts/GameDownload$Fatal;

    invoke-virtual {v0}, Ljava/util/zip/DataFormatException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0410\u0440\u0445\u0438\u0432 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c
    move-wide/from16 v17, v13

    .line 649
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v2

    if-lez v2, :cond_d

    sub-int/2addr v8, v2

    .line 650
    invoke-virtual {v1, v7, v8, v2}, Lru/stalker/ts/GameDownload$ZipStream;->unread([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 652
    :cond_d
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 654
    iget v2, v0, Lru/stalker/ts/GameDownload$Entry;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_10

    .line 655
    invoke-virtual {v1}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    move-result-wide v2

    const-wide/32 v4, 0x8074b50

    cmp-long v4, v2, v4

    if-nez v4, :cond_e

    .line 656
    invoke-virtual {v1}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    move-result-wide v2

    .line 657
    :cond_e
    iget-boolean v4, v0, Lru/stalker/ts/GameDownload$Entry;->zip64:Z

    if-eqz v4, :cond_f

    invoke-virtual {v1}, Lru/stalker/ts/GameDownload$ZipStream;->u64()J

    invoke-virtual {v1}, Lru/stalker/ts/GameDownload$ZipStream;->u64()J

    goto :goto_5

    :cond_f
    invoke-virtual {v1}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    invoke-virtual {v1}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    .line 658
    :goto_5
    iput-wide v2, v0, Lru/stalker/ts/GameDownload$Entry;->crc:J

    move-wide/from16 v13, v17

    .line 659
    iput-wide v13, v0, Lru/stalker/ts/GameDownload$Entry;->usize:J

    return-wide v13

    :cond_10
    move-wide/from16 v13, v17

    return-wide v13

    :catchall_0
    move-exception v0

    .line 652
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 653
    throw v0
.end method

.method private static header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 893
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 894
    const-string p0, ""

    return-object p0

    :cond_0
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static lastSegment(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x2f

    .line 898
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 899
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static le32([BI)J
    .locals 7

    .line 707
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static le64([BI)J
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x7

    :goto_0
    if-ltz v2, :cond_0

    const/16 v3, 0x8

    shl-long/2addr v0, v3

    add-int v3, p1, v2

    .line 912
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private static noSpace(Ljava/io/IOException;)Z
    .locals 1

    .line 873
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 874
    const-string v0, "ENOSPC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "No space left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method static normalizeLink(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 179
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 180
    :goto_0
    const-string v0, "(?i)https?://\\S+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/ts/GameDownload;->trimLinkTail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 182
    :cond_1
    const-string v0, "(?i)(?:^|\\s)((?:www\\.)?[a-z0-9-]+(?:\\.[a-z0-9-]+)*\\.[a-z]{2,}/\\S*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/ts/GameDownload;->trimLinkTail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 751
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bytes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "-"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-direct {p0, p1, p2}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    return-object p1
.end method

.method private open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_a

    .line 757
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 758
    invoke-static {p1}, Lru/stalker/ts/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v2

    .line 759
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v3, 0x4e20

    .line 760
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v3, 0xea60

    .line 761
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 762
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android) StalkerMobile"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 763
    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 764
    const-string v3, "Range"

    invoke-virtual {v2, v3, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 765
    :cond_0
    iput-object v2, p0, Lru/stalker/ts/GameDownload;->active:Ljava/net/HttpURLConnection;

    .line 768
    :try_start_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v4, 0x12c

    const/16 v5, 0x190

    if-lt v3, v4, :cond_2

    if-ge v3, v5, :cond_2

    const/16 v4, 0x130

    if-eq v3, v4, :cond_2

    .line 774
    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 775
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v3, :cond_1

    .line 777
    new-instance v2, Ljava/net/URL;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v4, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 776
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043f\u0435\u0440\u0435\u0430\u0434\u0440\u0435\u0441\u0430\u0446\u0438\u044f \u0431\u0435\u0437 \u0430\u0434\u0440\u0435\u0441\u0430"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    const/16 v4, 0x1a0

    if-ne v3, v4, :cond_3

    if-eqz p2, :cond_3

    .line 781
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 p2, 0x0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-lt v3, v5, :cond_9

    .line 786
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 p2, 0x1ad

    if-ne v3, p2, :cond_5

    .line 787
    const-string p2, "https://cloud-api.yandex.net/v1/disk/public/resources"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_2

    .line 788
    :cond_4
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string p2, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0438\u0441\u0447\u0435\u0440\u043f\u0430\u043b \u043b\u0438\u043c\u0438\u0442 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0439 \u043f\u043e \u044d\u0442\u043e\u0439 \u0441\u0441\u044b\u043b\u043a\u0435 \u043d\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0437\u0430\u0432\u0442\u0440\u0430 \u0438\u043b\u0438 \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0439\u0442\u0435 \u043a\u043e\u043f\u0438\u044e \u0437\u0430\u043d\u043e\u0432\u043e (\u043d\u043e\u0432\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430)."

    invoke-direct {p1, p2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    :goto_2
    const/16 p2, 0x194

    if-eq v3, p2, :cond_7

    const/16 p2, 0x193

    if-eq v3, p2, :cond_7

    const/16 p2, 0x191

    if-eq v3, p2, :cond_7

    const/16 p2, 0x19a

    if-ne v3, p2, :cond_6

    goto :goto_3

    .line 796
    :cond_6
    new-instance p2, Lru/stalker/ts/GameDownload$HttpError;

    invoke-direct {p2, v3, p1}, Lru/stalker/ts/GameDownload$HttpError;-><init>(ILjava/lang/String;)V

    throw p2

    .line 792
    :cond_7
    :goto_3
    new-instance p2, Lru/stalker/ts/GameDownload$HttpError;

    invoke-direct {p2, v3, p1}, Lru/stalker/ts/GameDownload$HttpError;-><init>(ILjava/lang/String;)V

    .line 793
    iget-object p1, p0, Lru/stalker/ts/GameDownload;->yandexKey:Ljava/lang/String;

    if-nez p1, :cond_8

    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u0424\u0430\u0439\u043b \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 (\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 794
    :cond_8
    throw p2

    :cond_9
    return-object v2

    :catch_0
    move-exception p1

    .line 770
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 771
    throw p1

    .line 800
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0441\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u0435\u0440\u0435\u0430\u0434\u0440\u0435\u0441\u0430\u0446\u0438\u0439"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private optionalSize(Ljava/lang/String;)J
    .locals 6

    const-wide/16 v0, -0x1

    const/4 v2, 0x0

    .line 337
    :try_start_0
    const-string v3, "bytes=0-0"

    invoke-direct {p0, p1, v3}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v2

    .line 338
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0xc8

    const/16 v4, 0xce

    if-eq p1, v3, :cond_1

    if-eq p1, v4, :cond_1

    if-eqz v2, :cond_0

    .line 345
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-wide v0

    .line 340
    :cond_1
    :try_start_1
    const-string v3, "Content-Type"

    invoke-static {v2, v3}, Lru/stalker/ts/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "text/html"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_3

    if-eqz v2, :cond_2

    .line 345
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-wide v0

    :cond_3
    if-ne p1, v4, :cond_4

    const-wide/16 v3, 0x0

    .line 341
    :try_start_2
    invoke-static {v2, v3, v4}, Lru/stalker/ts/GameDownload;->totalLength(Ljava/net/HttpURLConnection;J)J

    move-result-wide v0

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    if-eqz v2, :cond_5

    .line 345
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-wide v0

    :catchall_0
    move-exception p1

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 346
    :cond_6
    throw p1

    :catch_0
    if-eqz v2, :cond_7

    .line 345
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-wide v0
.end method

.method private static partOf(Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 141
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".download_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private progress(Ljava/lang/String;JJ)V
    .locals 9

    .line 886
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 887
    iget-wide v2, p0, Lru/stalker/ts/GameDownload;->lastReport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 888
    :cond_0
    iput-wide v0, p0, Lru/stalker/ts/GameDownload;->lastReport:J

    .line 889
    iget-object v3, p0, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-interface/range {v3 .. v8}, Lru/stalker/ts/GameDownload$Listener;->onProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 917
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 918
    new-array v1, v1, [B

    .line 920
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 921
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readLocalHeader(Lru/stalker/ts/GameDownload$ZipStream;)Lru/stalker/ts/GameDownload$Entry;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 563
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    move-result-wide v0

    const-wide/32 v2, 0x2014b50    # 1.6619997E-316

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    const-wide/32 v4, 0x6054b50

    cmp-long v2, v0, v4

    if-eqz v2, :cond_a

    const-wide/32 v4, 0x6064b50

    cmp-long v2, v0, v4

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const-wide/32 v4, 0x4034b50

    cmp-long v0, v0, v4

    if-nez v0, :cond_9

    .line 566
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u16()I

    .line 567
    new-instance v0, Lru/stalker/ts/GameDownload$Entry;

    invoke-direct {v0, v3}, Lru/stalker/ts/GameDownload$Entry;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 568
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u16()I

    move-result v1

    iput v1, v0, Lru/stalker/ts/GameDownload$Entry;->flags:I

    .line 569
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u16()I

    move-result v1

    iput v1, v0, Lru/stalker/ts/GameDownload$Entry;->method:I

    .line 570
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    .line 571
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/ts/GameDownload$Entry;->crc:J

    .line 572
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    .line 573
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u32()J

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/ts/GameDownload$Entry;->usize:J

    .line 574
    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u16()I

    move-result v1

    invoke-virtual {p0}, Lru/stalker/ts/GameDownload$ZipStream;->u16()I

    move-result v2

    .line 575
    invoke-virtual {p0, v1}, Lru/stalker/ts/GameDownload$ZipStream;->bytes(I)[B

    move-result-object v1

    .line 576
    new-instance v3, Ljava/lang/String;

    iget v4, v0, Lru/stalker/ts/GameDownload$Entry;->flags:I

    and-int/lit16 v4, v4, 0x800

    if-eqz v4, :cond_1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    goto :goto_0

    :cond_1
    sget-object v4, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    :goto_0
    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 v1, 0x5c

    const/16 v4, 0x2f

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/ts/GameDownload$Entry;->name:Ljava/lang/String;

    .line 577
    invoke-virtual {p0, v2}, Lru/stalker/ts/GameDownload$ZipStream;->bytes(I)[B

    move-result-object p0

    const/4 v1, 0x0

    :goto_1
    add-int/lit8 v2, v1, 0x4

    .line 578
    array-length v3, p0

    const/4 v4, 0x1

    const/16 v5, 0x8

    if-gt v2, v3, :cond_4

    .line 579
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v6, v1, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v5

    or-int/2addr v3, v6

    add-int/lit8 v6, v1, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v1, 0x3

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v5, v7, 0x8

    or-int/2addr v5, v6

    if-ne v3, v4, :cond_3

    .line 581
    iput-boolean v4, v0, Lru/stalker/ts/GameDownload$Entry;->zip64:Z

    .line 583
    iget-wide v3, v0, Lru/stalker/ts/GameDownload$Entry;->usize:J

    const-wide v6, 0xffffffffL

    cmp-long v3, v3, v6

    if-nez v3, :cond_2

    add-int/lit8 v3, v1, 0xc

    add-int v4, v2, v5

    if-gt v3, v4, :cond_2

    invoke-static {p0, v2}, Lru/stalker/ts/GameDownload;->le64([BI)J

    move-result-wide v8

    iput-wide v8, v0, Lru/stalker/ts/GameDownload$Entry;->usize:J

    goto :goto_2

    :cond_2
    move v3, v2

    .line 584
    :goto_2
    iget-wide v8, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    cmp-long v4, v8, v6

    if-nez v4, :cond_3

    add-int/lit8 v4, v3, 0x8

    add-int/2addr v2, v5

    if-gt v4, v2, :cond_3

    invoke-static {p0, v3}, Lru/stalker/ts/GameDownload;->le64([BI)J

    move-result-wide v2

    iput-wide v2, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    :cond_3
    add-int/lit8 v5, v5, 0x4

    add-int/2addr v1, v5

    goto :goto_1

    .line 588
    :cond_4
    iget p0, v0, Lru/stalker/ts/GameDownload$Entry;->flags:I

    and-int/2addr p0, v4

    if-nez p0, :cond_8

    .line 589
    iget p0, v0, Lru/stalker/ts/GameDownload$Entry;->method:I

    if-eqz p0, :cond_6

    iget p0, v0, Lru/stalker/ts/GameDownload$Entry;->method:I

    if-ne p0, v5, :cond_5

    goto :goto_3

    .line 590
    :cond_5
    new-instance p0, Lru/stalker/ts/GameDownload$Fatal;

    iget v0, v0, Lru/stalker/ts/GameDownload$Entry;->method:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0410\u0440\u0445\u0438\u0432 \u0441\u0436\u0430\u0442 \u043d\u0435\u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u043c\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "). \u041f\u0435\u0440\u0435\u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0433\u043e \u043a\u0430\u043a \u043e\u0431\u044b\u0447\u043d\u044b\u0439 zip (\u0432 7-Zip: \u0444\u043e\u0440\u043c\u0430\u0442 zip, \u043c\u0435\u0442\u043e\u0434 Deflate)."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0

    .line 593
    :cond_6
    :goto_3
    iget p0, v0, Lru/stalker/ts/GameDownload$Entry;->flags:I

    and-int/2addr p0, v5

    if-eqz p0, :cond_7

    const-wide/16 v1, -0x1

    .line 596
    iput-wide v1, v0, Lru/stalker/ts/GameDownload$Entry;->csize:J

    .line 597
    iput-wide v1, v0, Lru/stalker/ts/GameDownload$Entry;->usize:J

    const-wide/16 v1, 0x0

    .line 598
    iput-wide v1, v0, Lru/stalker/ts/GameDownload$Entry;->crc:J

    :cond_7
    return-object v0

    .line 588
    :cond_8
    new-instance p0, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u0410\u0440\u0445\u0438\u0432 \u0441 \u043f\u0430\u0440\u043e\u043b\u0435\u043c \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442. \u041d\u0443\u0436\u0435\u043d \u043e\u0431\u044b\u0447\u043d\u044b\u0439 zip \u0431\u0435\u0437 \u043f\u0430\u0440\u043e\u043b\u044f."

    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0

    .line 565
    :cond_9
    new-instance p0, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u042d\u0442\u043e \u043d\u0435 zip-\u0430\u0440\u0445\u0438\u0432 (\u0438\u043b\u0438 \u043e\u043d \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d). \u041d\u0443\u0436\u0435\u043d \u043e\u0431\u044b\u0447\u043d\u044b\u0439 zip."

    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    :goto_4
    return-object v3
.end method

.method private static ready(Lru/stalker/ts/GameDownload$Item;Ljava/io/File;)Z
    .locals 6

    .line 356
    iget-wide v0, p0, Lru/stalker/ts/GameDownload$Item;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-lez v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long p0, v2, v4

    if-eqz p0, :cond_0

    goto :goto_1

    .line 357
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 358
    const-string v0, ".*\\.db[0-9a-z]?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Lru/stalker/ts/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v1
.end method

.method private remoteSize(Ljava/lang/String;)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 807
    :goto_0
    :try_start_0
    invoke-direct {p0, p1}, Lru/stalker/ts/GameDownload;->remoteSizeOnce(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception v1

    .line 809
    invoke-static {v1}, Lru/stalker/ts/GameDownload;->busy(Ljava/io/IOException;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 810
    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload;->busyWait(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 809
    :cond_0
    throw v1
.end method

.method private remoteSizeOnce(Ljava/lang/String;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "\u041f\u043e \u0430\u0434\u0440\u0435\u0441\u0443 "

    .line 834
    const-string v1, "bytes=0-0"

    invoke-direct {p0, p1, v1}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 836
    :try_start_0
    const-string v2, "Content-Type"

    invoke-static {v1, v2}, Lru/stalker/ts/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "text/html"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 837
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0xce

    if-ne p1, v0, :cond_0

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lru/stalker/ts/GameDownload;->totalLength(Ljava/net/HttpURLConnection;J)J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 840
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-wide v2

    .line 838
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 840
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-wide v2

    .line 836
    :cond_1
    :try_start_2
    new-instance v2, Lru/stalker/ts/GameDownload$Fatal;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u0430\u0440\u0445\u0438\u0432\u0430 (\u043f\u0440\u0438\u0448\u043b\u0430 \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430)."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    .line 840
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 841
    throw p1
.end method

.method private resolve(Ljava/util/List;)Lru/stalker/ts/GameDownload$Item;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/ts/GameDownload$Item;",
            ">;)",
            "Lru/stalker/ts/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 196
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 197
    :goto_0
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 198
    :goto_1
    const-string v3, "https"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "http"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u041d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430, \u043a\u043e\u0442\u043e\u0440\u0430\u044f \u043d\u0430\u0447\u0438\u043d\u0430\u0435\u0442\u0441\u044f \u0441 https://"

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 200
    :cond_3
    :goto_2
    const-string v1, "stalker-mobile.ru"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, ".stalker-mobile.ru"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "64.188.91.228"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "87.120.93.168"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 201
    :cond_4
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "/files/truestalker/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 204
    :cond_5
    const-string v1, "disk.yandex."

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "yadi.sk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, ".yadi.sk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_4

    .line 205
    :cond_6
    const-string v1, "drive.google.com"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "docs.google.com"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "drive.usercontent.google.com"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_3

    .line 207
    :cond_7
    invoke-direct {p0, v0, p1}, Lru/stalker/ts/GameDownload;->resolveDirect(Landroid/net/Uri;Ljava/util/List;)Lru/stalker/ts/GameDownload$Item;

    move-result-object p1

    return-object p1

    .line 206
    :cond_8
    :goto_3
    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload;->resolveGoogle(Landroid/net/Uri;)Lru/stalker/ts/GameDownload$Item;

    move-result-object p1

    return-object p1

    .line 204
    :cond_9
    :goto_4
    invoke-direct {p0, p1}, Lru/stalker/ts/GameDownload;->resolveYandex(Ljava/util/List;)Lru/stalker/ts/GameDownload$Item;

    move-result-object p1

    return-object p1

    .line 202
    :cond_a
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u042d\u0442\u043e \u0430\u0434\u0440\u0435\u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0430\u0439\u0442\u0430, \u0430 \u043d\u0435 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b. \u0421\u0430\u0439\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442: \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u0438\u043b\u0438 zip-\u0430\u0440\u0445\u0438\u0432 \u0441\u043e \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0435\u0439 \u00abTrue Stalker\u00bb \u2014 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435, \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0435 \u0438\u043b\u0438 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private resolveDirect(Landroid/net/Uri;Ljava/util/List;)Lru/stalker/ts/GameDownload$Item;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lru/stalker/ts/GameDownload$Item;",
            ">;)",
            "Lru/stalker/ts/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object p1, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 291
    :goto_0
    new-instance v0, Lru/stalker/ts/GameDownload$Item;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 292
    const-string v3, "game.zip"

    iput-object v3, v0, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 293
    iget-object v3, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    iput-object v3, v0, Lru/stalker/ts/GameDownload$Item;->url:Ljava/lang/String;

    .line 294
    const-string v3, ".zip"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_7

    .line 297
    :cond_1
    :try_start_0
    iget-object v4, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    const-string v5, "bytes=0-0"

    invoke-direct {p0, v4, v5}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4

    .line 298
    const-string v5, "Content-Type"

    invoke-static {v4, v5}, Lru/stalker/ts/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Lru/stalker/ts/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 299
    :try_start_1
    const-string v6, "Content-Disposition"

    invoke-static {v4, v6}, Lru/stalker/ts/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Lru/stalker/ts/GameDownload$Cancelled; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-object v4, v1

    move-object v1, v5

    goto :goto_1

    :catch_1
    move-object v4, v1

    :goto_1
    move-object v5, v1

    move-object v1, v4

    .line 306
    :goto_2
    const-string v4, "zip"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_7

    .line 307
    :cond_2
    invoke-static {p1}, Lru/stalker/ts/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    .line 310
    iget-object p1, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    goto :goto_3

    :cond_3
    iget-object p1, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 311
    :goto_3
    sget-object v0, Lru/stalker/ts/GameDownload;->DIRECT_FILES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_4
    if-ge v4, v1, :cond_4

    aget-object v5, v0, v4

    .line 312
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 313
    iget-object v6, p0, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\u2026"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Lru/stalker/ts/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 314
    new-instance v6, Lru/stalker/ts/GameDownload$Item;

    invoke-direct {v6, v2}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 315
    iput-object v5, v6, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 316
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lru/stalker/ts/GameDownload$Item;->url:Ljava/lang/String;

    .line 317
    iget-object v5, v6, Lru/stalker/ts/GameDownload$Item;->url:Ljava/lang/String;

    invoke-direct {p0, v5}, Lru/stalker/ts/GameDownload;->remoteSize(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v6, Lru/stalker/ts/GameDownload$Item;->size:J

    .line 318
    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 320
    :cond_4
    sget-object v0, Lru/stalker/ts/GameDownload;->DIRECT_OPTIONAL:[Ljava/lang/String;

    array-length v1, v0

    :goto_5
    if-ge v3, v1, :cond_6

    aget-object v4, v0, v3

    .line 321
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 322
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lru/stalker/ts/GameDownload;->optionalSize(Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-gtz v7, :cond_5

    goto :goto_6

    .line 324
    :cond_5
    new-instance v7, Lru/stalker/ts/GameDownload$Item;

    invoke-direct {v7, v2}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 325
    iput-object v4, v7, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 326
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Lru/stalker/ts/GameDownload$Item;->url:Ljava/lang/String;

    .line 327
    iput-wide v5, v7, Lru/stalker/ts/GameDownload$Item;->size:J

    .line 328
    invoke-interface {p2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_6
    return-object v2

    .line 308
    :cond_7
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string p2, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u043e\u0434\u0438\u043d \u0430\u0440\u0445\u0438\u0432. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b (\u0433\u0434\u0435 \u043b\u0435\u0436\u0438\u0442 content) \u0438\u043b\u0438 \u043d\u0430 zip \u0441 \u043d\u0435\u0439."

    invoke-direct {p1, p2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    :goto_7
    return-object v0

    :catch_2
    move-exception p1

    .line 302
    throw p1
.end method

.method private resolveGoogle(Landroid/net/Uri;)Lru/stalker/ts/GameDownload$Item;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 272
    :goto_0
    const-string v1, "/folders/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 276
    const-string v0, "id"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 277
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    :goto_1
    if-nez v0, :cond_2

    add-int/lit8 v2, v1, 0x1

    .line 278
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 279
    const-string v3, "d"

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 281
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 282
    new-instance p1, Lru/stalker/ts/GameDownload$Item;

    const/4 v1, 0x0

    invoke-direct {p1, v1}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 283
    const-string v1, "google-drive.zip"

    iput-object v1, p1, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 285
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://drive.usercontent.google.com/download?id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&export=download&confirm=t"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lru/stalker/ts/GameDownload$Item;->url:Ljava/lang/String;

    return-object p1

    .line 281
    :cond_3
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043d\u044f\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0430: \u043d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0444\u0430\u0439\u043b."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 273
    :cond_4
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u041f\u0430\u043f\u043a\u0443 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0430 \u0442\u0430\u043a \u043d\u0435 \u0441\u043a\u0430\u0447\u0430\u0442\u044c. \u0423\u043f\u0430\u043a\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 content \u0432 \u043e\u0434\u0438\u043d zip, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043a \u043d\u0435\u043c\u0443 \u0434\u043e\u0441\u0442\u0443\u043f \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u044d\u0442\u043e\u0442 zip."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private resolveYandex(Ljava/util/List;)Lru/stalker/ts/GameDownload$Item;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/ts/GameDownload$Item;",
            ">;)",
            "Lru/stalker/ts/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->link:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/ts/GameDownload;->yandexKey:Ljava/lang/String;

    .line 212
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload;->yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 213
    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "file"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 214
    const-string p1, "name"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 215
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, ".zip"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 219
    new-instance v1, Lru/stalker/ts/GameDownload$Item;

    invoke-direct {v1, v2}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 220
    iput-object p1, v1, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 221
    const-string p1, "size"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, p1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v1, Lru/stalker/ts/GameDownload$Item;->size:J

    .line 222
    const-string p1, ""

    iput-object p1, v1, Lru/stalker/ts/GameDownload$Item;->path:Ljava/lang/String;

    return-object v1

    .line 216
    :cond_0
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u043e\u0434\u0438\u043d \u0444\u0430\u0439\u043b ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "). \u041d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u0441 \u043a\u043e\u043f\u0438\u0435\u0439 \u00abTrue Stalker\u00bb \u0438\u043b\u0438 \u043d\u0430 zip-\u0430\u0440\u0445\u0438\u0432 \u0441 \u043d\u0435\u0439."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v1, 0x0

    .line 225
    invoke-direct {p0, v0, p1, v1}, Lru/stalker/ts/GameDownload;->yandexDir(Lorg/json/JSONObject;Ljava/util/List;I)Lru/stalker/ts/GameDownload$Item;

    move-result-object v0

    .line 226
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    goto :goto_0

    .line 227
    :cond_2
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u0444\u0430\u0439\u043b\u043e\u0432 \u00abTrue Stalker\u00bb (content) \u0438 zip-\u0430\u0440\u0445\u0438\u0432\u0430 \u0441 \u043d\u0438\u043c\u0438."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 228
    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return-object v0

    :cond_4
    return-object v2
.end method

.method private retryPause(ILjava/io/IOException;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    if-ge p1, v0, :cond_1

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x2

    const/16 v0, 0x1e

    .line 864
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_0
    if-lez p1, :cond_0

    .line 866
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 867
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0432\u044f\u0437\u044c \u043f\u0440\u0435\u0440\u0432\u0430\u043b\u0430\u0441\u044c ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "), \u043f\u043e\u0432\u0442\u043e\u0440 \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0441\u2026"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/ts/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 868
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :catch_0
    new-instance p1, Lru/stalker/ts/GameDownload$Cancelled;

    invoke-direct {p1}, Lru/stalker/ts/GameDownload$Cancelled;-><init>()V

    throw p1

    :cond_0
    return-void

    .line 863
    :cond_1
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0430\u0435\u0442\u0441\u044f \u0441\u043a\u0430\u0447\u0430\u0442\u044c: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private storedUntilDescriptor(Lru/stalker/ts/GameDownload$Entry;Lru/stalker/ts/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 670
    iget-boolean v4, v0, Lru/stalker/ts/GameDownload$Entry;->zip64:Z

    if-eqz v4, :cond_0

    const/16 v4, 0x18

    goto :goto_0

    :cond_0
    const/16 v4, 0x10

    :goto_0
    const/high16 v5, 0x20000

    add-int/2addr v5, v4

    .line 671
    new-array v6, v5, [B

    const-wide/16 v7, 0x0

    move-wide v11, v7

    const/4 v10, 0x0

    :goto_1
    sub-int v13, v5, v10

    .line 675
    invoke-virtual {v1, v6, v10, v13}, Lru/stalker/ts/GameDownload$ZipStream;->read([BII)I

    move-result v13

    if-gtz v13, :cond_2

    cmp-long v0, p6, v7

    if-lez v0, :cond_1

    .line 677
    iget-wide v0, v1, Lru/stalker/ts/GameDownload$ZipStream;->pos:J

    cmp-long v0, v0, p6

    if-ltz v0, :cond_1

    .line 678
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    const-string v1, "\u0412 zip \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u043a\u043e\u043d\u0446\u0430 \u043d\u0435\u0441\u0436\u0430\u0442\u043e\u0433\u043e \u0444\u0430\u0439\u043b\u0430 (\u0430\u0440\u0445\u0438\u0432 \u0437\u0430\u043f\u0438\u0441\u0430\u043d \u0431\u0435\u0437 \u043f\u043e\u0434\u043f\u0438\u0441\u0435\u0439). \u041f\u0435\u0440\u0435\u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0433\u043e \u0432 7-Zip \u0438\u043b\u0438 \u0432\u044b\u043b\u043e\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0430\u0440\u0445\u0438\u0432\u0430\u043c\u0438."

    invoke-direct {v0, v1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 681
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    add-int/2addr v10, v13

    const/4 v13, 0x0

    :goto_2
    add-int v14, v13, v4

    if-gt v14, v10, :cond_8

    .line 685
    aget-byte v15, v6, v13

    const/16 v7, 0x50

    if-ne v15, v7, :cond_7

    add-int/lit8 v7, v13, 0x1

    aget-byte v7, v6, v7

    const/16 v8, 0x4b

    if-ne v7, v8, :cond_7

    add-int/lit8 v7, v13, 0x2

    aget-byte v7, v6, v7

    const/4 v8, 0x7

    if-ne v7, v8, :cond_7

    add-int/lit8 v7, v13, 0x3

    aget-byte v7, v6, v7

    const/16 v8, 0x8

    if-eq v7, v8, :cond_3

    goto :goto_4

    .line 686
    :cond_3
    iget-boolean v7, v0, Lru/stalker/ts/GameDownload$Entry;->zip64:Z

    if-eqz v7, :cond_4

    add-int/lit8 v7, v13, 0x8

    invoke-static {v6, v7}, Lru/stalker/ts/GameDownload;->le64([BI)J

    move-result-wide v7

    goto :goto_3

    :cond_4
    add-int/lit8 v7, v13, 0x8

    invoke-static {v6, v7}, Lru/stalker/ts/GameDownload;->le32([BI)J

    move-result-wide v7

    :goto_3
    move/from16 v16, v10

    int-to-long v9, v13

    add-long/2addr v9, v11

    cmp-long v7, v7, v9

    if-eqz v7, :cond_5

    goto :goto_5

    :cond_5
    if-eqz v2, :cond_6

    const/4 v15, 0x0

    .line 688
    invoke-virtual {v2, v6, v15, v13}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v6, v15, v13}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_6
    add-int/lit8 v2, v13, 0x4

    .line 690
    invoke-static {v6, v2}, Lru/stalker/ts/GameDownload;->le32([BI)J

    move-result-wide v2

    iput-wide v2, v0, Lru/stalker/ts/GameDownload$Entry;->crc:J

    .line 691
    iput-wide v9, v0, Lru/stalker/ts/GameDownload$Entry;->usize:J

    sub-int v0, v16, v13

    sub-int/2addr v0, v4

    .line 692
    invoke-virtual {v1, v6, v14, v0}, Lru/stalker/ts/GameDownload$ZipStream;->unread([BII)V

    return-wide v9

    :cond_7
    :goto_4
    move/from16 v16, v10

    :goto_5
    add-int/lit8 v13, v13, 0x1

    move/from16 v10, v16

    const-wide/16 v7, 0x0

    goto :goto_2

    :cond_8
    move/from16 v16, v10

    add-int/lit8 v7, v4, -0x1

    .line 695
    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    sub-int/2addr v10, v7

    const/4 v15, 0x0

    if-eqz v2, :cond_9

    .line 697
    invoke-virtual {v2, v6, v15, v10}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v6, v15, v10}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_9
    int-to-long v8, v10

    add-long/2addr v11, v8

    .line 699
    invoke-static {v6, v10, v6, v15, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 701
    iget-wide v8, v1, Lru/stalker/ts/GameDownload$ZipStream;->pos:J

    move-object/from16 v16, p0

    move-object/from16 v17, p5

    move-wide/from16 v20, p6

    move-wide/from16 v18, v8

    invoke-direct/range {v16 .. v21}, Lru/stalker/ts/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 702
    invoke-direct/range {p0 .. p0}, Lru/stalker/ts/GameDownload;->check()V

    move v10, v7

    const-wide/16 v7, 0x0

    goto/16 :goto_1
.end method

.method private streamZip(Lru/stalker/ts/GameDownload$Item;JLjava/lang/String;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move-object/from16 v9, p4

    .line 483
    invoke-direct/range {p0 .. p1}, Lru/stalker/ts/GameDownload;->urlFor(Lru/stalker/ts/GameDownload$Item;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v2, v3}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v10

    const-wide/16 v11, 0x0

    cmp-long v4, v2, v11

    if-lez v4, :cond_0

    .line 484
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xce

    if-eq v4, v5, :cond_0

    move-wide v13, v11

    goto :goto_0

    :cond_0
    move-wide v13, v2

    .line 487
    :goto_0
    const-string v2, "Content-Type"

    invoke-static {v10, v2}, Lru/stalker/ts/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "text/html"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 492
    invoke-static {v10, v13, v14}, Lru/stalker/ts/GameDownload;->totalLength(Ljava/net/HttpURLConnection;J)J

    move-result-wide v2

    cmp-long v4, v2, v11

    if-gtz v4, :cond_1

    .line 493
    iget-wide v4, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v4, v4, v11

    if-lez v4, :cond_1

    iget-wide v2, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    :cond_1
    move-wide v7, v2

    .line 494
    iget-wide v2, v0, Lru/stalker/ts/GameDownload$Item;->size:J

    cmp-long v0, v2, v11

    const-string v15, "\u0430\u0440\u0445\u0438\u0432 \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u0438\u0437\u043c\u0435\u043d\u0438\u043b\u0441\u044f \u2014 \u043d\u0430\u0447\u0438\u043d\u0430\u044e \u0441\u043d\u0430\u0447\u0430\u043b\u0430"

    if-gtz v0, :cond_4

    cmp-long v0, v7, v11

    if-lez v0, :cond_4

    .line 495
    iget-object v0, v1, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_size"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v7

    if-eqz v0, :cond_3

    cmp-long v0, v13, v11

    if-gtz v0, :cond_2

    goto :goto_1

    .line 496
    :cond_2
    iget-object v0, v1, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 497
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 498
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 500
    :cond_3
    :goto_1
    iget-object v0, v1, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    cmp-long v0, v13, v11

    if-nez v0, :cond_4

    const-wide v2, 0x8351dfeccL

    .line 501
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-direct {v1}, Lru/stalker/ts/GameDownload;->archiveBytes()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Lru/stalker/ts/GameDownload;->checkSpace(J)V

    .line 504
    :cond_4
    :try_start_0
    new-instance v3, Lru/stalker/ts/GameDownload$ZipStream;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v3, v0, v13, v14}, Lru/stalker/ts/GameDownload$ZipStream;-><init>(Ljava/io/InputStream;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 506
    :goto_2
    :try_start_1
    invoke-direct {v1}, Lru/stalker/ts/GameDownload;->check()V

    .line 507
    iget-wide v4, v3, Lru/stalker/ts/GameDownload$ZipStream;->pos:J

    .line 508
    iget-object v0, v1, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 511
    :try_start_2
    invoke-static {v3}, Lru/stalker/ts/GameDownload;->readLocalHeader(Lru/stalker/ts/GameDownload$ZipStream;)Lru/stalker/ts/GameDownload$Entry;

    move-result-object v2
    :try_end_2
    .catch Lru/stalker/ts/GameDownload$Fatal; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    if-nez v2, :cond_5

    .line 550
    :try_start_3
    invoke-virtual {v3}, Lru/stalker/ts/GameDownload$ZipStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    .line 551
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    .line 519
    :cond_5
    :try_start_4
    iget-object v0, v2, Lru/stalker/ts/GameDownload$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/ts/GameDownload;->lastSegment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 520
    iget-object v4, v2, Lru/stalker/ts/GameDownload$Entry;->name:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/ts/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    if-eqz v4, :cond_6

    const/4 v6, 0x1

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    const/16 v16, 0x0

    if-eqz v6, :cond_7

    .line 522
    :try_start_5
    invoke-direct {v1, v4}, Lru/stalker/ts/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    goto/16 :goto_15

    :cond_7
    move-object/from16 v4, v16

    :goto_4
    if-eqz v6, :cond_8

    move/from16 p2, v6

    .line 523
    iget-wide v5, v2, Lru/stalker/ts/GameDownload$Entry;->usize:J

    cmp-long v5, v5, v11

    if-ltz v5, :cond_9

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    move-wide/from16 v17, v11

    iget-wide v11, v2, Lru/stalker/ts/GameDownload$Entry;->usize:J

    cmp-long v5, v5, v11

    if-nez v5, :cond_a

    const/4 v11, 0x0

    goto :goto_5

    :cond_8
    move/from16 p2, v6

    :cond_9
    move-wide/from16 v17, v11

    :cond_a
    move/from16 v11, p2

    :goto_5
    if-eqz v11, :cond_b

    .line 524
    iget-object v5, v1, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v0

    const-string v0, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u044e "

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lru/stalker/ts/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    goto :goto_6

    :cond_b
    move-object/from16 p1, v0

    :goto_6
    if-eqz v11, :cond_c

    .line 525
    invoke-static {v4}, Lru/stalker/ts/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    move-object v12, v0

    goto :goto_7

    :cond_c
    move-object/from16 v12, v16

    :goto_7
    if-eqz v11, :cond_d

    .line 526
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v20, v4

    move-object v4, v0

    move-object/from16 v0, v20

    goto :goto_8

    :cond_d
    move-object v0, v4

    move-object/from16 v4, v16

    .line 527
    :goto_8
    :try_start_6
    new-instance v5, Ljava/util/zip/CRC32;

    invoke-direct {v5}, Ljava/util/zip/CRC32;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-nez v0, :cond_e

    move-object/from16 v6, p1

    goto :goto_9

    .line 530
    :cond_e
    :try_start_7
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :goto_9
    move-object/from16 v19, v10

    move/from16 p1, v11

    :try_start_8
    invoke-direct/range {v1 .. v8}, Lru/stalker/ts/GameDownload;->entryData(Lru/stalker/ts/GameDownload$Entry;Lru/stalker/ts/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J

    move-result-wide v10
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v4, :cond_f

    .line 539
    :try_start_9
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 p1, v3

    goto/16 :goto_15

    :cond_f
    :goto_a
    if-eqz p1, :cond_17

    move-object/from16 p1, v3

    .line 542
    :try_start_a
    iget-wide v3, v2, Lru/stalker/ts/GameDownload$Entry;->usize:J

    cmp-long v3, v3, v17

    if-ltz v3, :cond_11

    iget-wide v3, v2, Lru/stalker/ts/GameDownload$Entry;->usize:J

    cmp-long v3, v10, v3

    if-nez v3, :cond_10

    goto :goto_b

    .line 543
    :cond_10
    new-instance v3, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iget-wide v4, v2, Lru/stalker/ts/GameDownload$Entry;->usize:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u0431\u0430\u0439\u0442 \u0432\u043c\u0435\u0441\u0442\u043e "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 544
    :cond_11
    :goto_b
    iget-wide v3, v2, Lru/stalker/ts/GameDownload$Entry;->crc:J

    cmp-long v3, v3, v17

    if-eqz v3, :cond_13

    invoke-virtual {v5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    iget-wide v5, v2, Lru/stalker/ts/GameDownload$Entry;->crc:J

    cmp-long v2, v3, v5

    if-nez v2, :cond_12

    goto :goto_c

    .line 545
    :cond_12
    new-instance v2, Lru/stalker/ts/GameDownload$Fatal;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0432 \u0430\u0440\u0445\u0438\u0432\u0435 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d (\u043d\u0435 \u0441\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u0430\u044f \u0441\u0443\u043c\u043c\u0430). \u041f\u0435\u0440\u0435\u0437\u0430\u043b\u0435\u0439\u0442\u0435 zip."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 546
    :cond_13
    :goto_c
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_14

    goto :goto_d

    :cond_14
    new-instance v2, Lru/stalker/ts/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 547
    :cond_15
    :goto_d
    invoke-virtual {v12, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_e

    :cond_16
    new-instance v2, Lru/stalker/ts/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :cond_17
    move-object/from16 p1, v3

    :goto_e
    move-object/from16 v3, p1

    move-wide/from16 v11, v17

    move-object/from16 v10, v19

    goto/16 :goto_2

    :catchall_2
    move-exception v0

    move-object/from16 p1, v3

    goto :goto_f

    :catch_0
    move-exception v0

    goto :goto_10

    :catchall_3
    move-exception v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    :goto_f
    move-object/from16 v16, v4

    goto :goto_12

    :catch_1
    move-exception v0

    move-object/from16 v19, v10

    :goto_10
    move-object/from16 p1, v3

    if-eqz v4, :cond_18

    .line 532
    :try_start_b
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_11

    :catchall_4
    move-exception v0

    goto :goto_f

    :cond_18
    :goto_11
    if-eqz v12, :cond_19

    .line 535
    :try_start_c
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 536
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 537
    :cond_19
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v0

    :goto_12
    if-eqz v16, :cond_1a

    .line 539
    :try_start_d
    invoke-virtual/range {v16 .. v16}, Ljava/io/OutputStream;->close()V

    .line 540
    :cond_1a
    throw v0

    :catch_2
    move-exception v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    move-wide/from16 v17, v11

    cmp-long v2, v4, v13

    if-nez v2, :cond_1c

    cmp-long v2, v13, v17

    if-nez v2, :cond_1b

    goto :goto_13

    .line 515
    :cond_1b
    iget-object v0, v1, Lru/stalker/ts/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 516
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 513
    :cond_1c
    :goto_13
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_14

    :catchall_7
    move-exception v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    :goto_14
    move-object v2, v0

    .line 504
    :goto_15
    :try_start_e
    invoke-virtual/range {p1 .. p1}, Lru/stalker/ts/GameDownload$ZipStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_16

    :catchall_8
    move-exception v0

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_17

    :catchall_a
    move-exception v0

    move-object/from16 v19, v10

    .line 551
    :goto_17
    invoke-virtual/range {v19 .. v19}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 552
    throw v0

    :cond_1d
    move-object/from16 v19, v10

    .line 488
    invoke-virtual/range {v19 .. v19}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 489
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    const-string v2, "\u0412\u043c\u0435\u0441\u0442\u043e \u0430\u0440\u0445\u0438\u0432\u0430 \u043f\u0440\u0438\u0448\u043b\u0430 \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430. \u0414\u043b\u044f \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0430 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u00ab\u0412\u0441\u0435\u043c, \u0443 \u043a\u043e\u0433\u043e \u0435\u0441\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0430\u00bb; \u0435\u0441\u043b\u0438 \u0434\u043e\u0441\u0442\u0443\u043f \u043e\u0442\u043a\u0440\u044b\u0442, \u0413\u0443\u0433\u043b \u043c\u043e\u0433 \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0438\u0442\u044c \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a."

    invoke-direct {v0, v2}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private target(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 133
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 134
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 135
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 136
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method static targetOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 117
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 118
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 119
    :cond_0
    const-string v1, "content/(resources|patches|language)/[^/]+\\.db[0-9a-z]?"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 120
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 121
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    aget-object v0, p0, v0

    .line 122
    array-length v3, p0

    if-le v3, v1, :cond_2

    array-length v1, p0

    add-int/lit8 v1, v1, -0x2

    aget-object p0, p0, v1

    goto :goto_0

    :cond_2
    const-string p0, ""

    .line 123
    :goto_0
    const-string v1, "configs.db"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "resources\\.db\\d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_3

    .line 124
    :cond_3
    const-string v1, "levels\\.db\\d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "levels/"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :cond_4
    const-string v1, ".db"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    return-object v2

    .line 126
    :cond_5
    const-string v1, "patches"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "xpatch_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    .line 127
    :cond_6
    const-string v1, "localization"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "base_sounds.db"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "xefis_movies.db"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "x"

    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_1

    :cond_7
    return-object v2

    :cond_8
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "localization/"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 126
    :cond_9
    :goto_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "patches/"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_a
    :goto_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "resources/"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static totalLength(Ljava/net/HttpURLConnection;J)J
    .locals 6

    .line 845
    const-string v0, "Content-Range"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/16 v2, 0x2f

    .line 847
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 849
    :try_start_0
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    .line 852
    :catch_0
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_2

    .line 853
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-wide p1, v3

    :goto_0
    add-long/2addr v1, p1

    goto :goto_1

    :cond_2
    const-wide/16 v1, -0x1

    :goto_1
    return-wide v1
.end method

.method private static trimLinkTail(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 188
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    if-lez v0, :cond_0

    add-int/lit8 v1, v0, -0x1

    .line 189
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const-string v2, ".,;:!?)]}\u00bb\"\'"

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 190
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private urlFor(Lru/stalker/ts/GameDownload$Item;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 713
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->yandexKey:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object p1, p1, Lru/stalker/ts/GameDownload$Item;->url:Ljava/lang/String;

    return-object p1

    .line 714
    :cond_0
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/ts/GameDownload$Item;->path:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lru/stalker/ts/GameDownload$Item;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p1, Lru/stalker/ts/GameDownload$Item;->path:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/ts/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "&path="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    :goto_0
    const-string p1, ""

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://cloud-api.yandex.net/v1/disk/public/resources/download?public_key="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 715
    invoke-direct {p0, p1}, Lru/stalker/ts/GameDownload;->yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "href"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 716
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    return-object p1

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u043d\u0435 \u0432\u044b\u0434\u0430\u043b \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0444\u0430\u0439\u043b"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private yandexDir(Lorg/json/JSONObject;Ljava/util/List;I)Lru/stalker/ts/GameDownload$Item;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lru/stalker/ts/GameDownload$Item;",
            ">;I)",
            "Lru/stalker/ts/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 232
    const-string v0, "_embedded"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 233
    :cond_0
    const-string v1, "items"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_1

    return-object v0

    .line 236
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move-object v3, v0

    .line 237
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_6

    .line 238
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_2

    goto/16 :goto_2

    .line 240
    :cond_2
    const-string v5, "name"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "type"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "path"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 241
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 242
    const-string v9, "dir"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 243
    const-string v4, "bin"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "mp"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "_appdata_"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "openxray"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "openxray_gs"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 246
    :cond_3
    const-string v6, "^disk:"

    const-string v9, ""

    invoke-virtual {v7, v6, v9}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/ts/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide/16 v9, -0x1

    .line 247
    const-string v11, "size"

    if-eqz v6, :cond_4

    .line 248
    new-instance v5, Lru/stalker/ts/GameDownload$Item;

    invoke-direct {v5, v0}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 249
    iput-object v6, v5, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 250
    invoke-virtual {v4, v11, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v5, Lru/stalker/ts/GameDownload$Item;->size:J

    .line 251
    iput-object v7, v5, Lru/stalker/ts/GameDownload$Item;->path:Ljava/lang/String;

    .line 252
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    if-nez v3, :cond_5

    .line 253
    const-string v6, ".zip"

    invoke-virtual {v8, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 254
    new-instance v3, Lru/stalker/ts/GameDownload$Item;

    invoke-direct {v3, v0}, Lru/stalker/ts/GameDownload$Item;-><init>(Lru/stalker/ts/GameDownload-IA;)V

    .line 255
    iput-object v5, v3, Lru/stalker/ts/GameDownload$Item;->name:Ljava/lang/String;

    .line 256
    invoke-virtual {v4, v11, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v3, Lru/stalker/ts/GameDownload$Item;->size:J

    .line 257
    iput-object v7, v3, Lru/stalker/ts/GameDownload$Item;->path:Ljava/lang/String;

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_6
    const/4 p1, 0x3

    if-ge p3, p1, :cond_8

    .line 261
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 262
    iget-object v1, p0, Lru/stalker/ts/GameDownload;->yandexKey:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/ts/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lru/stalker/ts/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&path="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload;->yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    add-int/lit8 v1, p3, 0x1

    .line 263
    invoke-direct {p0, v0, p2, v1}, Lru/stalker/ts/GameDownload;->yandexDir(Lorg/json/JSONObject;Ljava/util/List;I)Lru/stalker/ts/GameDownload$Item;

    move-result-object v0

    if-nez v3, :cond_7

    move-object v3, v0

    goto :goto_3

    :cond_8
    return-object v3
.end method

.method private yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 723
    :try_start_0
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/ts/GameDownload;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object p1
    :try_end_0
    .catch Lru/stalker/ts/GameDownload$HttpError; {:try_start_0 .. :try_end_0} :catch_1

    .line 731
    :try_start_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 732
    :try_start_2
    invoke-static {v0}, Lru/stalker/ts/GameDownload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 733
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_0

    .line 734
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 737
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v2

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 731
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    goto :goto_1

    .line 735
    :catch_0
    :try_start_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435\u043f\u043e\u043d\u044f\u0442\u043d\u044b\u0439 \u043e\u0442\u0432\u0435\u0442 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 737
    :goto_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 738
    throw v0

    :catch_1
    move-exception p1

    .line 725
    iget v0, p1, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v1, 0x194

    if-eq v0, v1, :cond_5

    .line 726
    iget v0, p1, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v1, 0x190

    if-eq v0, v1, :cond_4

    .line 728
    iget v0, p1, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v1, 0x193

    if-eq v0, v1, :cond_3

    iget v0, p1, Lru/stalker/ts/GameDownload$HttpError;->code:I

    const/16 v1, 0x19a

    if-ne v0, v1, :cond_2

    goto :goto_2

    .line 729
    :cond_2
    throw p1

    .line 728
    :cond_3
    :goto_2
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    iget p1, p1, Lru/stalker/ts/GameDownload$HttpError;->code:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0437\u0430\u043a\u0440\u044b\u043b \u0434\u043e\u0441\u0442\u0443\u043f \u043a \u0441\u0441\u044b\u043b\u043a\u0435 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 726
    :cond_4
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0432\u0430\u0448 \u043b\u0438\u0447\u043d\u044b\u0439 \u0414\u0438\u0441\u043a, \u0430 \u043d\u0435 \u043f\u0443\u0431\u043b\u0438\u0447\u043d\u0430\u044f. \u0412 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0430\u043f\u043a\u0435 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb \u2192 \u00ab\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443\u00bb \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0435\u0451 \u0441\u044e\u0434\u0430."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 725
    :cond_5
    new-instance p1, Lru/stalker/ts/GameDownload$Fatal;

    const-string v0, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u043d\u0435 \u043d\u0430\u0448\u0451\u043b \u0444\u0430\u0439\u043b \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043f\u0443\u0431\u043b\u0438\u0447\u043d\u0430\u044f \u0438 \u043d\u0435 \u0443\u0434\u0430\u043b\u0435\u043d\u0430."

    invoke-direct {p1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 111
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 112
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->active:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 113
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void
.end method

.method run()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lru/stalker/ts/GameDownload$Fatal;

    iget-object v1, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 146
    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->ui:Lru/stalker/ts/GameDownload$Listener;

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    invoke-interface {v0, v1}, Lru/stalker/ts/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 150
    :goto_1
    invoke-direct {p0}, Lru/stalker/ts/GameDownload;->check()V

    .line 152
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 153
    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload;->resolve(Ljava/util/List;)Lru/stalker/ts/GameDownload$Item;

    move-result-object v1
    :try_end_0
    .catch Lru/stalker/ts/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/ts/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    .line 163
    invoke-direct {p0, v1}, Lru/stalker/ts/GameDownload;->downloadZip(Lru/stalker/ts/GameDownload$Item;)V

    goto :goto_2

    .line 164
    :cond_2
    invoke-direct {p0, v0}, Lru/stalker/ts/GameDownload;->downloadFolder(Ljava/util/List;)V

    .line 165
    :goto_2
    iget-object v0, p0, Lru/stalker/ts/GameDownload;->dir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/ts/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    .line 167
    :cond_3
    new-instance v1, Lru/stalker/ts/GameDownload$Fatal;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0430\u0441\u044c, \u043d\u043e \u043d\u0430\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u043e\u0432 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u0439. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u043b\u0435\u0436\u0438\u0442 \u0432\u0441\u044f \u043a\u043e\u043f\u0438\u044f \u0438\u0433\u0440\u044b: \u043f\u0430\u043f\u043a\u0443 content.\n\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/ts/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_0
    move-exception v2

    const/4 v3, 0x4

    if-ge v1, v3, :cond_4

    add-int/lit8 v3, v1, 0x1

    .line 160
    invoke-direct {p0, v1, v2}, Lru/stalker/ts/GameDownload;->retryPause(ILjava/io/IOException;)V

    move v1, v3

    goto :goto_1

    .line 159
    :cond_4
    throw v2

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    .line 156
    :goto_3
    throw v0
.end method
