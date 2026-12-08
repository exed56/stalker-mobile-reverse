.class public final Lru/stalker/hub/NsGithub;
.super Ljava/lang/Object;
.source "NsGithub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/NsGithub$Piece;,
        Lru/stalker/hub/NsGithub$Listener;,
        Lru/stalker/hub/NsGithub$Fatal;
    }
.end annotation


# static fields
.field private static final BASE_SHA:[Ljava/lang/String;

.field static final BASE_SIZE:J = 0x797ba9000L

.field static final CHUNK:J = 0x77359400L

.field public static final EXTRA:J = 0xee6b2800L

.field static final FAST:J = 0xf4240L

.field public static final FILES:[Ljava/lang/String;

.field static final GH:Ljava/lang/String; = "https://github.com/D1m0n93/NS_OGSR_Resourses/releases/download/latest/"

.field static final MIRRORS:[Ljava/lang/String;

.field static final PART:Ljava/lang/String; = ".download_"

.field static final PROBE_MS:J = 0xafc8L

.field static final REPO:Ljava/lang/String; = "D1m0n93/NS_OGSR_Resourses"

.field public static final RESERVE:J = 0x12c00000L

.field public static final SIZES:[J

.field static final STATE:Ljava/lang/String; = ".download_ns_github.json"

.field static final THREADS:I = 0x4

.field public static final TOTAL:J = 0x7dd342000L


# instance fields
.field private volatile current:Ljava/lang/String;

.field private final dir:Ljava/io/File;

.field private final done:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile fatal:Ljava/lang/String;

.field private final gen:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final listener:Lru/stalker/hub/NsGithub$Listener;

.field private final mirror:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mirrorRate:[J

.field private final ok:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final open:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/HttpURLConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final pos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private probeAt:J

.field private probeDone:J

.field private probed:I

.field private settled:Z

.field private speed:J

.field private speedAt:J

.field private speedDone:J

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final verify:Z


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 48
    const-string v0, "https://ghproxy.net/"

    const-string v1, "https://gh.llkk.cc/"

    const-string v2, ""

    const-string v3, "https://ghfast.top/"

    const-string v4, "https://gh-proxy.com/"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/NsGithub;->MIRRORS:[Ljava/lang/String;

    .line 80
    const-string v16, "3bdd046125e52de355d12f6142a9b1deb1afdf87e4f4d7bd40528c170685f771"

    const-string v17, "feed375199dc8134868340c9ec351bf2ceafe9635bbda894838e586fe00048b6"

    const-string v1, "7fdd62f1fd6db6272d913c81d069da8e260b2a63b5a0d2357fe80ed54d514a0b"

    const-string v2, "c561f1640e2a2263062a3baeb115e90e3fd38936a959657c4749ac8bce3fcb71"

    const-string v3, "26bc98fca4011437ebdd31cedfe5e336c42bac7f9ee3eaba8e484141ab486cc6"

    const-string v4, "fa1d461957bd8511994f45ee5f64b5b0359da6f7838d525f1ba8fa2e8a88e122"

    const-string v5, "b9ad1dbd10d8bb4300410675809d6c2b07cead2ca7f72657db30e126d46deb51"

    const-string v6, "e20c81f5f5f1c816fcd26b2be735af381641b3ce2f78ba03600f4bcf8531a66d"

    const-string v7, "c83060aa2a441fcc73039a7867e2c5d2dd2023ed472452714d8e9dfdc7b08f7f"

    const-string v8, "d45baba63bb119faccd597c1d05fd6086b1ba57ade7b7959dbfa45f8c7b2acd8"

    const-string v9, "fd3a2165c1131041814d5474c146a5a7ab27137e5c48ed5031b9557bc207c47c"

    const-string v10, "b4af8ef902a0adb23d8e419dcfd2d1ec33e311c952defa81a61a5f8c02e67769"

    const-string v11, "272be3075ec2ec592c95c730594144bdcc874a7080c892f4f700efe598f666fd"

    const-string v12, "d82275423a085ef67d1d5b8aa1e085af262a1f0b4ace1933f17f1062057c5c62"

    const-string v13, "719ae62e38d256983850b4c6546036c65a8126279a5810838469b6ae4ba281e1"

    const-string v14, "006283e4da15e1aadb7974c7a33b188e84ea01807ec657d1b01742ce10efa46a"

    const-string v15, "a2793fd324107e706a901e52b1fde941546b8f2553d1cad2d64926d632928907"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/NsGithub;->BASE_SHA:[Ljava/lang/String;

    .line 102
    const-string v0, "gamedata.sq_patch"

    const-string v1, "gamedata.sq_patch_2"

    const-string v2, "gamedata.sq_base"

    const-string v3, "gamedata.sq_base_configs"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    const/4 v0, 0x4

    .line 103
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/hub/NsGithub;->SIZES:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x797ba9000L
        0x1008000
        0x26826000
        0x1df6b000
    .end array-data
.end method

.method public constructor <init>(Ljava/io/File;ZLru/stalker/hub/NsGithub$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    .line 129
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    .line 130
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    .line 131
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    .line 132
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->mirror:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 134
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->current:Ljava/lang/String;

    .line 138
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->gen:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 139
    sget-object v0, Lru/stalker/hub/NsGithub;->MIRRORS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lru/stalker/hub/NsGithub;->mirrorRate:[J

    .line 149
    iput-object p1, p0, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    .line 150
    iput-boolean p2, p0, Lru/stalker/hub/NsGithub;->verify:Z

    .line 151
    iput-object p3, p0, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    .line 152
    iput-object p4, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private acceptVerifiedCopy(Ljava/io/File;Ljava/io/File;JLjava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "J",
            "Ljava/util/List<",
            "Lru/stalker/hub/NsGithub$Piece;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 458
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    .line 459
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 462
    invoke-static {v0}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 463
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ?\\(\\d+\\)|"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ?\\(\\d+\\)"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    .line 461
    invoke-static {v1, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 465
    iget-object v2, p0, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    new-instance v4, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda0;

    move-wide/from16 v5, p3

    invoke-direct {v4, v5, v6, v0, v1}, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda0;-><init>(JLjava/lang/String;Ljava/util/regex/Pattern;)V

    invoke-virtual {v2, v4}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 468
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 469
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/hub/NsGithub$Piece;

    iget-object v6, v5, Lru/stalker/hub/NsGithub$Piece;->file:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 470
    :cond_2
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 471
    array-length v0, v1

    move v4, v3

    :goto_1
    if-ge v4, v0, :cond_9

    aget-object v6, v1, v4

    .line 472
    iget-object v5, p0, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u043a\u043e\u043f\u0438\u044e \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Lru/stalker/hub/NsGithub$Listener;->onStatus(Ljava/lang/String;)V

    .line 474
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v7, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    if-eqz v5, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/hub/NsGithub$Piece;

    .line 475
    iget-object v8, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-nez v8, :cond_3

    .line 476
    iget-object v13, v5, Lru/stalker/hub/NsGithub$Piece;->sha:Ljava/lang/String;

    iget-wide v7, v5, Lru/stalker/hub/NsGithub$Piece;->offset:J

    iget-wide v9, v5, Lru/stalker/hub/NsGithub$Piece;->size:J

    const/4 v11, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lru/stalker/hub/NsGithub;->hashRange(Ljava/io/File;JJZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_2

    .line 475
    :cond_3
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 480
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_8

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_4

    .line 481
    :cond_5
    iget-object p1, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_7

    .line 482
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-array v1, v3, [Ljava/nio/file/CopyOption;

    invoke-static {p1, v0, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 483
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/hub/NsGithub$Piece;

    .line 484
    iget-object v1, p0, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v2, v0, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 485
    iget-object v1, p0, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v0, v0, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 487
    :cond_6
    invoke-direct {p0}, Lru/stalker/hub/NsGithub;->saveState()V

    return-void

    .line 481
    :cond_7
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_9
    :goto_5
    return-void
.end method

.method public static allocated(Ljava/io/File;)J
    .locals 6

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2

    .line 199
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 202
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p0

    iget-wide v4, p0, Landroid/system/StructStat;->st_blocks:J

    cmp-long p0, v4, v0

    if-lez p0, :cond_1

    const-wide/16 v0, 0x200

    mul-long/2addr v4, v0

    .line 203
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    :cond_1
    return-wide v2

    :cond_2
    :goto_0
    return-wide v0
.end method

.method public static complete(Ljava/io/File;)Z
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    .line 168
    :goto_0
    sget-object v2, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 169
    new-instance v3, Ljava/io/File;

    aget-object v2, v2, v1

    invoke-direct {v3, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    sget-object v2, Lru/stalker/hub/NsGithub;->SIZES:[J

    aget-wide v6, v2, v1

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    invoke-static {v3}, Lru/stalker/hub/NsGithub;->holes(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method static diskError(Ljava/lang/Throwable;)Z
    .locals 1

    .line 252
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 253
    const-string v0, "enospc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "no space left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "erofs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "read-only file system"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "eacces"

    .line 254
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "permission denied"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "eio"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "i/o error"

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

.method public static explain(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 3

    .line 262
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 263
    :goto_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 264
    const-string v2, "enospc"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    const-string v2, "no space left"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_9

    .line 267
    :cond_1
    const-string v2, "erofs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "read-only file system"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_8

    .line 270
    :cond_2
    const-string v2, "eacces"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_11

    const-string v2, "permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_7

    .line 273
    :cond_3
    const-string v2, "eio"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "i/o error"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_6

    .line 275
    :cond_4
    instance-of v2, p0, Ljava/net/UnknownHostException;

    if-nez v2, :cond_f

    const-string v2, "unable to resolve host"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_5

    .line 278
    :cond_5
    instance-of v2, p0, Ljava/net/SocketTimeoutException;

    if-nez v2, :cond_e

    const-string v2, "timeout"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "timed out"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_4

    .line 281
    :cond_6
    instance-of v2, p0, Ljavax/net/ssl/SSLException;

    if-nez v2, :cond_d

    const-string v2, "certificate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "handshake"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_3

    .line 284
    :cond_7
    const-string v2, "\u043e\u0442\u0432\u0435\u0442 403"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "\u043e\u0442\u0432\u0435\u0442 429"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_2

    .line 286
    :cond_8
    const-string v2, "\u043e\u0442\u0432\u0435\u0442 404"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 287
    const-string p0, "\u0423 \u0430\u0432\u0442\u043e\u0440\u0430 \u0441\u0431\u043e\u0440\u043a\u0438 \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u043d\u0443\u0436\u043d\u043e\u0433\u043e \u0444\u0430\u0439\u043b\u0430 \u2014 \u0432\u0435\u0440\u043e\u044f\u0442\u043d\u043e, \u0432\u044b\u0448\u043b\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0441\u0431\u043e\u0440\u043a\u0438. \u041d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443 \u043d\u0430 \u0441\u0430\u0439\u0442\u0435."

    return-object p0

    .line 288
    :cond_9
    instance-of p0, p0, Ljava/net/ConnectException;

    if-nez p0, :cond_b

    const-string p0, "connection reset"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_b

    const-string p0, "\u043e\u0431\u043e\u0440\u0432\u0430\u043b\u043e\u0441\u044c"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_b

    const-string p0, "broken pipe"

    .line 289
    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_b

    const-string p0, "unexpected end of stream"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_b

    const-string p0, "connection abort"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_1

    :cond_a
    return-object v0

    .line 290
    :cond_b
    :goto_1
    const-string p0, "\u0421\u0432\u044f\u0437\u044c \u0432\u0441\u0451 \u0432\u0440\u0435\u043c\u044f \u043e\u0431\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442, \u043b\u0443\u0447\u0448\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0435\u0441\u044c \u043a Wi-Fi \u0438 \u043d\u0435 \u0434\u0430\u0432\u0430\u0439\u0442\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0443 \u044d\u043a\u043e\u043d\u043e\u043c\u0438\u0442\u044c \u0437\u0430\u0440\u044f\u0434 \u043d\u0430 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    return-object p0

    .line 285
    :cond_c
    :goto_2
    const-string p0, "GitHub \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0438\u043b \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0441 \u0432\u0430\u0448\u0435\u0433\u043e \u0430\u0434\u0440\u0435\u0441\u0430. \u041f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u0447\u0430\u0441 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    return-object p0

    .line 282
    :cond_d
    :goto_3
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0437\u0430\u0449\u0438\u0449\u0451\u043d\u043d\u043e\u0435 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u0434\u0430\u0442\u0430 \u0438 \u0432\u0440\u0435\u043c\u044f \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0432\u0435\u0440\u043d\u044b\u0435; \u0435\u0441\u043b\u0438 \u043d\u0435 \u043f\u043e\u043c\u043e\u0433\u043b\u043e \u2014 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0435\u0441\u044c \u0447\u0435\u0440\u0435\u0437 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0435\u0442\u044c \u0438\u043b\u0438 VPN."

    return-object p0

    .line 279
    :cond_e
    :goto_4
    const-string p0, "\u0421\u0435\u0440\u0432\u0435\u0440 \u0434\u043e\u043b\u0433\u043e \u043d\u0435 \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442 \u2014 \u0441\u0435\u0442\u044c \u0441\u043b\u0430\u0431\u0430\u044f \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0433\u0440\u0443\u0436\u0435\u043d\u0430. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437, \u043b\u0443\u0447\u0448\u0435 \u043f\u043e Wi-Fi; \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    return-object p0

    .line 276
    :cond_f
    :goto_5
    const-string p0, "\u041d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0438\u043b\u0438 \u0443 \u043f\u0440\u043e\u0432\u0430\u0439\u0434\u0435\u0440\u0430 \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0430\u0434\u0440\u0435\u0441 GitHub. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0441\u0435\u0442\u044c; \u0435\u0441\u043b\u0438 \u0441\u0430\u0439\u0442\u044b \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442\u0441\u044f, \u0430 GitHub \u043d\u0435\u0442 \u2014 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 VPN \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u0435\u0441\u044c \u043c\u0435\u0436\u0434\u0443 Wi-Fi \u0438 \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u044b\u043c \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u043e\u043c. \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    return-object p0

    .line 274
    :cond_10
    :goto_6
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0447\u0442\u0435\u043d\u0438\u044f \u0438\u043b\u0438 \u0437\u0430\u043f\u0438\u0441\u0438 \u043d\u043e\u0441\u0438\u0442\u0435\u043b\u044f ("

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043d\u0430 \u043a\u0430\u0440\u0442\u0435 \u043f\u0430\u043c\u044f\u0442\u0438 \u2014 \u043a\u0430\u0440\u0442\u0430 \u0441\u0431\u043e\u0438\u0442: \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 271
    :cond_11
    :goto_7
    const-string p0, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043f\u0430\u043f\u043a\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438. \u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0443 \u0434\u043e\u0441\u0442\u0443\u043f \u043a\u043e \u0432\u0441\u0435\u043c \u0444\u0430\u0439\u043b\u0430\u043c (\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u2192 \u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u2192 \u044d\u0442\u043e\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u2192 \u0420\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u2192 \u0424\u0430\u0439\u043b\u044b) \u0438\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u043f\u0430\u043f\u043a\u0443 (\u00ab\u041f\u0430\u043f\u043a\u0430 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f\u00bb)."

    return-object p0

    .line 268
    :cond_12
    :goto_8
    const-string p0, "\u041d\u043e\u0441\u0438\u0442\u0435\u043b\u044c \u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f \u2014 \u043a\u0430\u0440\u0442\u0430 \u043f\u0430\u043c\u044f\u0442\u0438 \u0438\u0437\u0432\u043b\u0435\u0447\u0435\u043d\u0430, \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u0430 \u0438\u043b\u0438 \u0437\u0430\u0449\u0438\u0449\u0435\u043d\u0430 \u043e\u0442 \u0437\u0430\u043f\u0438\u0441\u0438. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0435\u0451 \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 (\u00ab\u041f\u0430\u043f\u043a\u0430 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f\u00bb)."

    return-object p0

    :cond_13
    :goto_9
    const-wide v0, 0x7dd342000L

    .line 265
    invoke-static {v0, v1}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u0430\u043c\u044f\u0442\u044c \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0430\u0441\u044c \u0432\u043e \u0432\u0440\u0435\u043c\u044f \u0437\u0430\u043f\u0438\u0441\u0438. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e (\u043d\u0443\u0436\u043d\u043e \u043e\u043a\u043e\u043b\u043e "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411 \u043f\u043e\u0434 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b) \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0435 \u043d\u0435 \u043f\u0440\u043e\u043f\u0430\u0434\u0451\u0442."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fetch(Lru/stalker/hub/NsGithub$Piece;Ljava/io/File;Ljava/security/MessageDigest;[J)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "\u0437\u0435\u0440\u043a\u0430\u043b\u043e "

    const-string v3, " ("

    const-string v4, "\u043e\u0442\u0432\u0435\u0442 "

    .line 555
    iget-object v5, v0, Lru/stalker/hub/NsGithub$Piece;->asset:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "https://github.com/D1m0n93/NS_OGSR_Resourses/releases/download/latest/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 556
    iget-object v6, v1, Lru/stalker/hub/NsGithub;->mirror:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    sget-object v7, Lru/stalker/hub/NsGithub;->MIRRORS:[Ljava/lang/String;

    array-length v8, v7

    invoke-static {v6, v8}, Ljava/lang/Math;->floorMod(II)I

    move-result v6

    .line 557
    aget-object v8, v7, v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 558
    iget-object v8, v0, Lru/stalker/hub/NsGithub$Piece;->asset:Ljava/lang/String;

    const-string v9, ""

    if-nez v6, :cond_0

    move-object v10, v9

    goto :goto_0

    :cond_0
    aget-object v10, v7, v6

    invoke-static {v10}, Lru/stalker/hub/NsGithub;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, " \u00b7 \u0437\u0435\u0440\u043a\u0430\u043b\u043e "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lru/stalker/hub/NsGithub;->current:Ljava/lang/String;

    const/4 v8, 0x0

    .line 559
    aget-wide v10, p4, v8

    invoke-static {v5, v10, v11}, Lru/stalker/hub/NsGithub;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v5

    .line 560
    iget-object v10, v1, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    invoke-interface {v10, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 562
    :try_start_0
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    const/16 v11, 0x1a0

    if-ne v10, v11, :cond_1

    .line 563
    aget-wide v11, p4, v8

    iget-wide v13, v0, Lru/stalker/hub/NsGithub$Piece;->size:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    cmp-long v11, v11, v13

    if-ltz v11, :cond_1

    .line 594
    :goto_1
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    invoke-interface {v0, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 595
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :cond_1
    const/16 v11, 0xc8

    if-eq v10, v11, :cond_3

    const/16 v12, 0xce

    if-eq v10, v12, :cond_3

    .line 564
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    if-nez v6, :cond_2

    goto :goto_2

    :cond_2
    aget-object v2, v7, v6

    invoke-static {v2}, Lru/stalker/hub/NsGithub;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    if-ne v10, v11, :cond_4

    .line 565
    aget-wide v3, p4, v8

    const-wide/16 v9, 0x0

    cmp-long v11, v3, v9

    if-lez v11, :cond_4

    .line 567
    iget-object v11, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    neg-long v3, v3

    invoke-virtual {v11, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 568
    aput-wide v9, p4, v8

    .line 569
    invoke-virtual/range {p3 .. p3}, Ljava/security/MessageDigest;->reset()V

    :cond_4
    if-lez v6, :cond_6

    .line 571
    invoke-static {v5}, Lru/stalker/hub/NsGithub;->looksLikePage(Ljava/net/HttpURLConnection;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/io/IOException;

    aget-object v3, v7, v6

    invoke-static {v3}, Lru/stalker/hub/NsGithub;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0432\u0435\u0440\u043d\u0443\u043b\u043e \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443 \u0432\u043c\u0435\u0441\u0442\u043e \u0444\u0430\u0439\u043b\u0430"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_3
    const/high16 v2, 0x100000

    .line 572
    new-array v3, v2, [B

    .line 573
    aget-wide v6, p4, v8

    .line 574
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    new-instance v9, Ljava/io/RandomAccessFile;

    const-string v10, "rw"

    move-object/from16 v11, p2

    invoke-direct {v9, v11, v10}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 575
    :try_start_3
    iget-wide v10, v0, Lru/stalker/hub/NsGithub$Piece;->offset:J

    aget-wide v12, p4, v8

    add-long/2addr v10, v12

    invoke-virtual {v9, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 577
    :cond_7
    :goto_4
    aget-wide v10, p4, v8

    iget-wide v12, v0, Lru/stalker/hub/NsGithub$Piece;->size:J

    cmp-long v10, v10, v12

    if-gez v10, :cond_9

    int-to-long v10, v2

    iget-wide v12, v0, Lru/stalker/hub/NsGithub$Piece;->size:J

    aget-wide v14, p4, v8

    sub-long/2addr v12, v14

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    invoke-virtual {v4, v3, v8, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v10

    if-lez v10, :cond_9

    .line 578
    iget-object v11, v1, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11

    if-nez v11, :cond_8

    .line 579
    invoke-virtual {v9, v3, v8, v10}, Ljava/io/RandomAccessFile;->write([BII)V

    move-object/from16 v11, p3

    .line 580
    invoke-virtual {v11, v3, v8, v10}, Ljava/security/MessageDigest;->update([BII)V

    .line 581
    aget-wide v12, p4, v8

    int-to-long v14, v10

    add-long/2addr v12, v14

    aput-wide v12, p4, v8

    .line 582
    iget-object v10, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10, v14, v15}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 583
    aget-wide v12, p4, v8

    sub-long/2addr v12, v6

    const-wide/32 v14, 0x4000000

    cmp-long v10, v12, v14

    if-ltz v10, :cond_7

    .line 584
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V

    .line 585
    aget-wide v6, p4, v8

    .line 586
    iget-object v10, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v12, v0, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aget-wide v13, p4, v8

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v10, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 587
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->saveState()V

    goto :goto_4

    .line 578
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 590
    :cond_9
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 591
    :try_start_4
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v4, :cond_a

    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 592
    :cond_a
    aget-wide v2, p4, v8

    iget-wide v6, v0, Lru/stalker/hub/NsGithub$Piece;->size:J

    cmp-long v0, v2, v6

    if-ltz v0, :cond_b

    goto/16 :goto_1

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u043e\u0441\u044c"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 574
    :try_start_6
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v4, :cond_c

    :try_start_8
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    :try_start_9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_6
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception v0

    .line 594
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    invoke-interface {v2, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 595
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 596
    throw v0
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 761
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide v1, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private hashInto(Ljava/security/MessageDigest;Ljava/io/File;JJZ)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x100000

    .line 676
    new-array v1, v0, [B

    .line 677
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    invoke-direct {v2, p2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 678
    :try_start_0
    invoke-virtual {v2, p3, p4}, Ljava/io/RandomAccessFile;->seek(J)V

    :cond_0
    :goto_0
    const-wide/16 p2, 0x0

    cmp-long p2, p5, p2

    if-lez p2, :cond_3

    .line 681
    iget-object p2, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_2

    int-to-long p2, v0

    .line 682
    invoke-static {p2, p3, p5, p6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    long-to-int p2, p2

    const/4 p3, 0x0

    invoke-virtual {v2, v1, p3, p2}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p2

    if-ltz p2, :cond_1

    .line 684
    invoke-virtual {p1, v1, p3, p2}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v3, p2

    sub-long/2addr p5, v3

    if-eqz p7, :cond_0

    .line 687
    iget-object p2, p0, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 688
    invoke-direct {p0, p3}, Lru/stalker/hub/NsGithub;->progress(Z)V

    goto :goto_0

    .line 683
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0444\u0430\u0439\u043b \u043a\u043e\u0440\u043e\u0447\u0435 \u043e\u0436\u0438\u0434\u0430\u0435\u043c\u043e\u0433\u043e"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 681
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 691
    :cond_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 677
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method

.method private hashRange(Ljava/io/File;JJZ)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 669
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    move-object v1, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    move v8, p6

    .line 670
    invoke-direct/range {v1 .. v8}, Lru/stalker/hub/NsGithub;->hashInto(Ljava/security/MessageDigest;Ljava/io/File;JJZ)V

    .line 671
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/NsGithub;->hex([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6

    .line 755
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 756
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

    .line 757
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static holes(Ljava/io/File;)Z
    .locals 7

    const/4 v0, 0x0

    .line 183
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x4000000

    cmp-long v3, v1, v3

    if-gez v3, :cond_0

    return v0

    .line 185
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p0

    iget-wide v3, p0, Landroid/system/StructStat;->st_blocks:J

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    if-lez p0, :cond_1

    const-wide/16 v5, 0x200

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x14

    .line 186
    div-long v5, v1, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v1, v5

    cmp-long p0, v3, v1

    if-gez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_1
    return v0
.end method

.method private static host(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 751
    const-string v0, "https://"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$acceptVerifiedCopy$2(JLjava/lang/String;Ljava/util/regex/Pattern;Ljava/io/File;)Z
    .locals 2

    .line 465
    invoke-virtual {p4}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p0, v0, p0

    if-nez p0, :cond_1

    .line 466
    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$sameSizeCopy$0(JLjava/util/regex/Pattern;Ljava/io/File;)Z
    .locals 2

    .line 246
    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p0, v0, p0

    if-nez p0, :cond_0

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private loadState()V
    .locals 7

    .line 708
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    const-string v2, ".download_ns_github.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 709
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 710
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10000

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    new-array v2, v1, [B

    .line 711
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    move v4, v0

    :goto_0
    if-ge v4, v1, :cond_1

    sub-int v5, v1, v4

    .line 713
    :try_start_1
    invoke-virtual {v3, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v5, :cond_1

    add-int/2addr v4, v5

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 711
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_3
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0

    .line 714
    :cond_1
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 715
    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 716
    sget-object v2, Lru/stalker/hub/NsGithub;->BASE_SHA:[Ljava/lang/String;

    aget-object v2, v2, v0

    const-string v3, "v"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_4

    .line 717
    :cond_2
    const-string v2, "ok"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 718
    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_3

    iget-object v3, p0, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 719
    :cond_3
    const-string v0, "pos"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 720
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 721
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 722
    iget-object v3, p0, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    .line 725
    :catch_0
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 726
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_4
    :goto_4
    return-void
.end method

.method private static looksLikePage(Ljava/net/HttpURLConnection;)Z
    .locals 1

    .line 642
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 643
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "text/html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private declared-synchronized nextMirror()V
    .locals 2

    monitor-enter p0

    .line 601
    :try_start_0
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->mirror:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 602
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/hub/NsGithub;->probeAt:J

    .line 603
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/hub/NsGithub;->probeDone:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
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

.method public static noSpaceText(JJLjava/io/File;)Ljava/lang/String;
    .locals 5

    const-wide/32 v0, 0x12c00000

    add-long/2addr v0, p0

    .line 230
    invoke-static {v0, v1}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x7dd342000L

    cmp-long p0, p0, v3

    if-gez p0, :cond_0

    .line 231
    const-string p0, " (\u0447\u0430\u0441\u0442\u044c \u0444\u0430\u0439\u043b\u043e\u0432 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u0430)"

    goto :goto_0

    :cond_0
    invoke-static {v3, v4}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, " (\u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u2014 "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411)"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 232
    :goto_0
    invoke-static {p2, p3}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    const-wide/16 v3, 0x0

    sub-long/2addr v0, p2

    .line 233
    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-static {p2, p3}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0xee6b2800L

    .line 235
    invoke-static {v0, v1}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430 \u0434\u043b\u044f \u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u043e\u0439 \u0441\u043e\u043b\u044f\u043d\u043a\u0438\u00bb: \u043d\u0443\u0436\u043d\u043e \u0435\u0449\u0451 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", \u0430 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411.\n\n\u041f\u0430\u043f\u043a\u0430: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\n\u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u0435\u0449\u0451 "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411 (\u0432\u0438\u0434\u0435\u043e, \u043a\u044d\u0448 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439, \u043d\u0435\u043d\u0443\u0436\u043d\u044b\u0435 \u0438\u0433\u0440\u044b) \u0438\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u043f\u0430\u043f\u043a\u0443 \u2014 \u00ab\u041f\u0430\u043f\u043a\u0430 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f\u00bb, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u0443 \u043f\u0430\u043c\u044f\u0442\u0438, \u2014 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb: \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430. \u0414\u043b\u044f \u0438\u0433\u0440\u044b \u043f\u043e\u0442\u043e\u043c \u043e\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0435\u0449\u0451 "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u044b\u043c\u0438 \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u2014 \u043f\u043e\u0434 \u043a\u044d\u0448 \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_3

    .line 648
    invoke-static {p0}, Lru/stalker/hub/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v2

    .line 649
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v3, 0x4e20

    .line 650
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v3, 0xafc8

    .line 651
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 652
    const-string v3, "User-Agent"

    const-string v4, "StalkerMobile-NS/1.0"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    const-string v3, "Accept"

    const-string v4, "application/octet-stream"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v3, 0x0

    cmp-long v3, p1, v3

    if-lez v3, :cond_0

    .line 654
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "bytes="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Range"

    invoke-virtual {v2, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    :cond_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x12c

    if-lt v3, v4, :cond_2

    const/16 v4, 0x190

    if-ge v3, v4, :cond_2

    .line 657
    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 658
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v3, :cond_1

    .line 660
    new-instance v2, Ljava/net/URL;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v4, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 659
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u043f\u0435\u0440\u0435\u0430\u0434\u0440\u0435\u0441\u0430\u0446\u0438\u044f \u0431\u0435\u0437 \u0430\u0434\u0440\u0435\u0441\u0430"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-object v2

    .line 665
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0441\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u0435\u0440\u0435\u0430\u0434\u0440\u0435\u0441\u0430\u0446\u0438\u0439"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private piece(Lru/stalker/hub/NsGithub$Piece;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    .line 494
    new-instance v3, Ljava/io/File;

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    iget-object v2, v9, Lru/stalker/hub/NsGithub$Piece;->file:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ".download_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-wide/16 v4, -0x1

    move-wide v12, v4

    const/4 v0, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 499
    :goto_0
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_b

    iget-object v2, v1, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    if-nez v2, :cond_b

    .line 500
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const-wide/16 v16, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    move-wide v6, v4

    goto :goto_1

    :cond_0
    move-wide/from16 v6, v16

    :goto_1
    if-eqz v0, :cond_1

    cmp-long v2, v6, v16

    if-lez v2, :cond_1

    cmp-long v2, v12, v6

    if-nez v2, :cond_1

    .line 502
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const/16 v18, 0x0

    iget-wide v10, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    add-long/2addr v10, v6

    cmp-long v2, v4, v10

    if-ltz v2, :cond_2

    move-object v2, v0

    goto :goto_2

    :cond_1
    const/16 v18, 0x0

    .line 505
    :cond_2
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    cmp-long v0, v6, v16

    if-lez v0, :cond_4

    .line 507
    iget-object v0, v9, Lru/stalker/hub/NsGithub$Piece;->asset:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u0441\u0432\u0435\u0440\u043a\u0430 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0433\u043e"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lru/stalker/hub/NsGithub;->current:Ljava/lang/String;

    .line 508
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-wide v10, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    add-long/2addr v10, v6

    cmp-long v0, v4, v10

    if-gez v0, :cond_3

    .line 509
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    neg-long v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-wide/from16 v6, v16

    goto :goto_2

    .line 512
    :cond_3
    iget-wide v4, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lru/stalker/hub/NsGithub;->hashInto(Ljava/security/MessageDigest;Ljava/io/File;JJZ)V

    :cond_4
    :goto_2
    const/4 v0, 0x1

    .line 517
    new-array v4, v0, [J

    aput-wide v6, v4, v18

    .line 518
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->gen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    .line 520
    :try_start_0
    invoke-direct {v1, v9, v3, v2, v4}, Lru/stalker/hub/NsGithub;->fetch(Lru/stalker/hub/NsGithub$Piece;Ljava/io/File;Ljava/security/MessageDigest;[J)V
    :try_end_0
    .catch Lru/stalker/hub/NsGithub$Fatal; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 538
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->hex([B)Ljava/lang/String;

    move-result-object v0

    .line 539
    iget-object v2, v9, Lru/stalker/hub/NsGithub$Piece;->sha:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 540
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v2, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 541
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v2, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->saveState()V

    return-void

    .line 545
    :cond_5
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v4, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    neg-long v4, v4

    invoke-virtual {v0, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 546
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v2, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 547
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->saveState()V

    add-int/lit8 v14, v14, 0x1

    const/4 v0, 0x3

    if-ge v14, v0, :cond_6

    move/from16 v15, v18

    const/4 v0, 0x0

    goto/16 :goto_0

    .line 548
    :cond_6
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    iget-object v2, v9, Lru/stalker/hub/NsGithub$Piece;->asset:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041a\u0443\u0441\u043e\u043a "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0443 \u0430\u0432\u0442\u043e\u0440\u0430 \u043d\u0435 \u0441\u043e\u0432\u043f\u0430\u0434\u0430\u0435\u0442 \u0441 \u043d\u0430\u0448\u0435\u0439 \u0432\u0435\u0440\u0441\u0438\u0435\u0439 \u0441\u0431\u043e\u0440\u043a\u0438 (\u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0430\u0441\u044c?) \u2014 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0442\u043e\u0440\u0440\u0435\u043d\u0442\u043e\u043c \u0438\u043b\u0438 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    .line 525
    iget-object v6, v1, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-eqz v6, :cond_7

    goto/16 :goto_4

    .line 526
    :cond_7
    iget-object v6, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v7, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget-wide v10, v4, v18

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->saveState()V

    .line 529
    aget-wide v12, v4, v18

    .line 531
    invoke-static {v0}, Lru/stalker/hub/NsGithub;->diskError(Ljava/lang/Throwable;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 532
    iget-object v4, v1, Lru/stalker/hub/NsGithub;->gen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-eq v5, v4, :cond_8

    :catch_1
    :goto_3
    move-object v0, v2

    goto/16 :goto_0

    :cond_8
    add-int/lit8 v15, v15, 0x1

    const/16 v4, 0x3c

    if-ge v15, v4, :cond_9

    .line 534
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->nextMirror()V

    const-wide/16 v4, 0x7d0

    int-to-long v6, v15

    mul-long/2addr v6, v4

    const-wide/16 v4, 0x7530

    .line 535
    :try_start_1
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 533
    :cond_9
    new-instance v2, Lru/stalker/hub/NsGithub$Fatal;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->explain(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0430\u0435\u0442\u0441\u044f \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0441 GitHub \u0430\u0432\u0442\u043e\u0440\u0430 \u0441\u0431\u043e\u0440\u043a\u0438 \u0438 \u0437\u0435\u0440\u043a\u0430\u043b. "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 531
    :cond_a
    new-instance v2, Lru/stalker/hub/NsGithub$Fatal;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->explain(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u041f\u0430\u043f\u043a\u0430: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_2
    move-exception v0

    .line 523
    throw v0

    :cond_b
    :goto_4
    return-void
.end method

.method static pieces()Ljava/util/List;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/hub/NsGithub$Piece;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v3, v1

    .line 108
    :goto_0
    sget-object v2, Lru/stalker/hub/NsGithub;->BASE_SHA:[Ljava/lang/String;

    array-length v4, v2

    if-ge v3, v4, :cond_0

    int-to-long v4, v3

    const-wide/32 v6, 0x77359400

    mul-long/2addr v4, v6

    move-object v8, v2

    .line 110
    new-instance v2, Lru/stalker/hub/NsGithub$Piece;

    sget-object v9, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    aget-object v9, v9, v1

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    add-int/lit8 v11, v3, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    const-string v13, "gamedata.sq_base.part_%03d"

    invoke-static {v10, v13, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-wide v12, 0x797ba9000L

    sub-long/2addr v12, v4

    .line 111
    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    aget-object v8, v8, v3

    move-object/from16 v22, v10

    move-object v10, v8

    move-wide/from16 v23, v4

    move-object v4, v9

    move-wide v8, v6

    move-object/from16 v5, v22

    move-wide/from16 v6, v23

    invoke-direct/range {v2 .. v10}, Lru/stalker/hub/NsGithub$Piece;-><init>(ILjava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V

    .line 110
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v11

    goto :goto_0

    .line 113
    :cond_0
    new-instance v12, Lru/stalker/hub/NsGithub$Piece;

    sget-object v1, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v14, v1, v2

    sget-object v3, Lru/stalker/hub/NsGithub;->SIZES:[J

    aget-wide v18, v3, v2

    const-string v20, "8e99e5f3854e53b184dce7f66a18b55a056c7b1ca3a5ba36e50f8a1bc93a73c9"

    const/16 v13, 0x11

    const-wide/16 v16, 0x0

    move-object v15, v14

    invoke-direct/range {v12 .. v20}, Lru/stalker/hub/NsGithub$Piece;-><init>(ILjava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v13, Lru/stalker/hub/NsGithub$Piece;

    const/4 v2, 0x2

    aget-object v15, v1, v2

    aget-wide v19, v3, v2

    const-string v21, "4d6d0a119eb97bddb96b33fb094acca5f079c65fe64bb7ab1775b6657548927a"

    const/16 v14, 0x12

    const-wide/16 v17, 0x0

    move-object/from16 v16, v15

    invoke-direct/range {v13 .. v21}, Lru/stalker/hub/NsGithub$Piece;-><init>(ILjava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    new-instance v4, Lru/stalker/hub/NsGithub$Piece;

    const/4 v2, 0x3

    aget-object v6, v1, v2

    aget-wide v10, v3, v2

    const-string v12, "a3213c044d2342db9b93a61e65b4af72df77330eb4d51cea497806ea888ab46d"

    const/16 v5, 0x13

    const-wide/16 v8, 0x0

    move-object v7, v6

    invoke-direct/range {v4 .. v12}, Lru/stalker/hub/NsGithub$Piece;-><init>(ILjava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private declared-synchronized probeSpeed()V
    .locals 12

    monitor-enter p0

    .line 613
    :try_start_0
    iget-boolean v0, p0, Lru/stalker/hub/NsGithub;->settled:Z

    if-nez v0, :cond_9

    iget-wide v0, p0, Lru/stalker/hub/NsGithub;->probeAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 614
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lru/stalker/hub/NsGithub;->probeAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    sub-long v4, v0, v4

    const-wide/32 v6, 0xafc8

    cmp-long v6, v4, v6

    if-gez v6, :cond_1

    .line 615
    monitor-exit p0

    return-void

    .line 616
    :cond_1
    :try_start_1
    iget-object v6, p0, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    iget-wide v8, p0, Lru/stalker/hub/NsGithub;->probeDone:J

    sub-long/2addr v6, v8

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    div-long/2addr v2, v4

    .line 617
    iget-object v4, p0, Lru/stalker/hub/NsGithub;->mirror:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    sget-object v5, Lru/stalker/hub/NsGithub;->MIRRORS:[Ljava/lang/String;

    array-length v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->floorMod(II)I

    move-result v4

    .line 618
    iget-object v6, p0, Lru/stalker/hub/NsGithub;->mirrorRate:[J

    aget-wide v7, v6, v4

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    aput-wide v7, v6, v4

    const-wide/32 v6, 0xf4240

    cmp-long v2, v2, v6

    const/4 v3, 0x1

    if-ltz v2, :cond_2

    .line 620
    iput-boolean v3, p0, Lru/stalker/hub/NsGithub;->settled:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 621
    monitor-exit p0

    return-void

    :cond_2
    add-int/lit8 v2, v4, 0x1

    .line 624
    :try_start_2
    iget v6, p0, Lru/stalker/hub/NsGithub;->probed:I

    add-int/2addr v6, v3

    iput v6, p0, Lru/stalker/hub/NsGithub;->probed:I

    array-length v5, v5

    if-lt v6, v5, :cond_7

    .line 625
    iput-boolean v3, p0, Lru/stalker/hub/NsGithub;->settled:Z

    const/4 v2, 0x0

    move v3, v4

    .line 627
    :goto_0
    sget-object v5, Lru/stalker/hub/NsGithub;->MIRRORS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v2, v6, :cond_4

    iget-object v5, p0, Lru/stalker/hub/NsGithub;->mirrorRate:[J

    aget-wide v6, v5, v2

    aget-wide v8, v5, v3

    cmp-long v5, v6, v8

    if-lez v5, :cond_3

    move v3, v2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 628
    :cond_4
    iget-object v2, p0, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    if-nez v3, :cond_5

    const-string v5, "GitHub \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e"

    goto :goto_1

    :cond_5
    aget-object v5, v5, v3

    invoke-static {v5}, Lru/stalker/hub/NsGithub;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0437\u0435\u0440\u043a\u0430\u043b\u043e "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "%.1f"

    iget-object v8, p0, Lru/stalker/hub/NsGithub;->mirrorRate:[J

    aget-wide v9, v8, v3

    long-to-double v8, v9

    const-wide v10, 0x412e848000000000L    # 1000000.0

    div-double/2addr v8, v10

    .line 629
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x2e

    const/16 v8, 0x2c

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0418\u0441\u0442\u043e\u0447\u043d\u0438\u043a\u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u044b, \u043a\u0430\u0447\u0430\u044e \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u2014 \u043e\u043d \u0431\u044b\u0441\u0442\u0440\u0435\u0435 \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0445 ("

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u041c\u0411/\u0441)"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 628
    invoke-interface {v2, v5}, Lru/stalker/hub/NsGithub$Listener;->onStatus(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne v3, v4, :cond_6

    .line 630
    monitor-exit p0

    return-void

    :cond_6
    move v2, v3

    .line 632
    :cond_7
    :try_start_3
    iget-object v3, p0, Lru/stalker/hub/NsGithub;->mirror:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 633
    iget-object v2, p0, Lru/stalker/hub/NsGithub;->gen:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 634
    iput-wide v0, p0, Lru/stalker/hub/NsGithub;->probeAt:J

    .line 635
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/hub/NsGithub;->probeDone:J

    .line 636
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 637
    :try_start_4
    iget-object v1, p0, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_0
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    .line 638
    :cond_8
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 639
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v1

    .line 638
    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 613
    :cond_9
    :goto_3
    monitor-exit p0

    return-void

    :catchall_2
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw v0
.end method

.method private declared-synchronized progress(Z)V
    .locals 14

    monitor-enter p0

    .line 695
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    if-nez p1, :cond_0

    .line 696
    iget-wide v4, p0, Lru/stalker/hub/NsGithub;->speedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v4, v0, v4

    const-wide/16 v6, 0x1f4

    cmp-long p1, v4, v6

    if-gez p1, :cond_0

    monitor-exit p0

    return-void

    .line 697
    :cond_0
    :try_start_1
    iget-wide v4, p0, Lru/stalker/hub/NsGithub;->speedAt:J

    sub-long v6, v0, v4

    const-wide/16 v8, 0x7d0

    cmp-long p1, v6, v8

    const-wide/16 v6, 0x0

    if-ltz p1, :cond_4

    .line 698
    iget-wide v8, p0, Lru/stalker/hub/NsGithub;->speedDone:J

    sub-long v8, v2, v8

    cmp-long p1, v4, v6

    if-eqz p1, :cond_3

    cmp-long p1, v8, v6

    if-gez p1, :cond_1

    goto :goto_0

    .line 699
    :cond_1
    iget-wide v10, p0, Lru/stalker/hub/NsGithub;->speed:J

    cmp-long p1, v10, v6

    const-wide/16 v12, 0x3e8

    mul-long/2addr v8, v12

    sub-long v4, v0, v4

    if-nez p1, :cond_2

    div-long/2addr v8, v4

    goto :goto_1

    :cond_2
    div-long/2addr v8, v4

    add-long/2addr v10, v8

    const-wide/16 v4, 0x2

    div-long v8, v10, v4

    goto :goto_1

    :cond_3
    :goto_0
    move-wide v8, v6

    :goto_1
    iput-wide v8, p0, Lru/stalker/hub/NsGithub;->speed:J

    .line 700
    iput-wide v0, p0, Lru/stalker/hub/NsGithub;->speedAt:J

    .line 701
    iput-wide v2, p0, Lru/stalker/hub/NsGithub;->speedDone:J

    .line 703
    :cond_4
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    iget-object v1, p0, Lru/stalker/hub/NsGithub;->current:Ljava/lang/String;

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iget-wide v6, p0, Lru/stalker/hub/NsGithub;->speed:J

    const-wide v4, 0x7dd342000L

    invoke-interface/range {v0 .. v7}, Lru/stalker/hub/NsGithub$Listener;->onProgress(Ljava/lang/String;JJJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 704
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private run0()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 344
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    iget-object v2, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". \u0415\u0441\u043b\u0438 \u044d\u0442\u043e \u043a\u0430\u0440\u0442\u0430 \u043f\u0430\u043c\u044f\u0442\u0438 \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u043e\u043d\u0430 \u0432\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u0430 \u0438 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u0434\u043b\u044f \u0437\u0430\u043f\u0438\u0441\u0438, \u0438\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 (\u00ab\u041f\u0430\u043f\u043a\u0430 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f\u00bb)."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 347
    :cond_1
    :goto_0
    iget-boolean v0, v1, Lru/stalker/hub/NsGithub;->verify:Z

    const-wide v8, 0x7dd342000L

    const/4 v10, 0x1

    if-nez v0, :cond_2

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->complete(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 348
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    const-string v2, "\u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u0430\u044f \u0441\u043e\u043b\u044f\u043d\u043a\u0430\u00bb \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u0430"

    invoke-interface {v0, v2}, Lru/stalker/hub/NsGithub$Listener;->onStatus(Ljava/lang/String;)V

    .line 349
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 350
    invoke-direct {v1, v10}, Lru/stalker/hub/NsGithub;->progress(Z)V

    return-void

    .line 354
    :cond_2
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->spaceNeeded(Ljava/io/File;)J

    move-result-wide v2

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->usable(Ljava/io/File;)J

    move-result-wide v4

    const-wide/16 v11, 0x0

    cmp-long v0, v2, v11

    if-lez v0, :cond_4

    cmp-long v0, v4, v11

    if-lez v0, :cond_4

    const-wide/32 v6, 0x12c00000

    add-long/2addr v6, v2

    cmp-long v0, v4, v6

    if-ltz v0, :cond_3

    goto :goto_1

    .line 355
    :cond_3
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    iget-object v6, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-static {v2, v3, v4, v5, v6}, Lru/stalker/hub/NsGithub;->noSpaceText(JJLjava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 356
    :cond_4
    :goto_1
    invoke-static {}, Lru/stalker/hub/NsGithub;->pieces()Ljava/util/List;

    move-result-object v6

    .line 358
    sget-object v0, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    array-length v2, v0

    const/4 v13, 0x0

    move v3, v13

    :goto_2
    if-ge v3, v2, :cond_7

    aget-object v4, v0, v3

    .line 359
    new-instance v5, Ljava/io/File;

    iget-object v7, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    invoke-direct {v5, v7, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/io/File;

    iget-object v14, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    move-wide/from16 v16, v8

    const-string v8, ".download_"

    invoke-direct {v15, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v14, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 360
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v5, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_3

    :cond_5
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0435\u0440\u0435\u0438\u043c\u0435\u043d\u043e\u0432\u0430\u0442\u044c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_3
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v8, v16

    goto :goto_2

    :cond_7
    move-wide/from16 v16, v8

    .line 362
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->loadState()V

    .line 363
    iget-boolean v0, v1, Lru/stalker/hub/NsGithub;->verify:Z

    if-eqz v0, :cond_8

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_8
    move v0, v13

    .line 365
    :goto_4
    sget-object v2, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_a

    move-object v3, v2

    .line 366
    new-instance v2, Ljava/io/File;

    iget-object v4, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    aget-object v5, v3, v0

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v3

    .line 367
    new-instance v3, Ljava/io/File;

    iget-object v5, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    aget-object v4, v4, v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, ".download_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 368
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_9

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_9

    sget-object v4, Lru/stalker/hub/NsGithub;->SIZES:[J

    aget-wide v7, v4, v0

    move-wide v4, v7

    invoke-direct/range {v1 .. v6}, Lru/stalker/hub/NsGithub;->acceptVerifiedCopy(Ljava/io/File;Ljava/io/File;JLjava/util/List;)V

    :cond_9
    move-object v8, v6

    add-int/lit8 v0, v0, 0x1

    move-object v6, v8

    goto :goto_4

    :cond_a
    move-object v8, v6

    .line 372
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    const-string v2, "\u0421\u0432\u0435\u0440\u044f\u044e \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0435 \u0441 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u044b\u043c\u0438 \u0441\u0443\u043c\u043c\u0430\u043c\u0438\u2026"

    invoke-interface {v0, v2}, Lru/stalker/hub/NsGithub$Listener;->onStatus(Ljava/lang/String;)V

    .line 373
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lru/stalker/hub/NsGithub$Piece;

    .line 374
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_10

    .line 375
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    iget-object v4, v9, Lru/stalker/hub/NsGithub$Piece;->file:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, ".download_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 376
    iget-object v3, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    iget-wide v14, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    add-long/2addr v5, v14

    cmp-long v3, v3, v5

    if-ltz v3, :cond_c

    .line 377
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v3, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto :goto_5

    .line 380
    :cond_c
    iget-object v3, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 381
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    iget-wide v14, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    add-long/2addr v5, v14

    cmp-long v3, v3, v5

    if-ltz v3, :cond_f

    iget-boolean v3, v1, Lru/stalker/hub/NsGithub;->verify:Z

    if-nez v3, :cond_d

    iget-object v3, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 382
    :cond_d
    iget-object v3, v9, Lru/stalker/hub/NsGithub$Piece;->asset:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 \u0441\u0432\u0435\u0440\u043a\u0430"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lru/stalker/hub/NsGithub;->current:Ljava/lang/String;

    .line 383
    iget-object v14, v9, Lru/stalker/hub/NsGithub$Piece;->sha:Ljava/lang/String;

    iget-wide v3, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    iget-wide v5, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    const/4 v7, 0x1

    invoke-direct/range {v1 .. v7}, Lru/stalker/hub/NsGithub;->hashRange(Ljava/io/File;JJZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 384
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v3, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 385
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v3, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->saveState()V

    goto/16 :goto_5

    .line 389
    :cond_e
    iget-object v3, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v4, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    neg-long v4, v4

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 390
    iget-object v3, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    :cond_f
    iget-object v3, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v4, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_b

    .line 394
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-wide v6, v9, Lru/stalker/hub/NsGithub$Piece;->offset:J

    sub-long/2addr v4, v6

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 395
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-wide v6, v9, Lru/stalker/hub/NsGithub$Piece;->size:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {v11, v12, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 396
    iget-object v4, v1, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    iget v5, v9, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    iget-object v4, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto/16 :goto_5

    .line 374
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 400
    :cond_11
    invoke-direct {v1, v10}, Lru/stalker/hub/NsGithub;->progress(Z)V

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 403
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/NsGithub$Piece;

    iget-object v4, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v5, v3, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 406
    :cond_13
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 407
    iget-object v2, v1, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    iget-object v3, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    sub-long v3, v16, v3

    invoke-static {v3, v4}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0441\u0442\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u043a\u043e\u043b\u043e "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0413\u0411"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lru/stalker/hub/NsGithub$Listener;->onStatus(Ljava/lang/String;)V

    .line 408
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    const/4 v3, 0x4

    .line 409
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    new-array v4, v3, [Ljava/lang/Thread;

    move v5, v13

    :goto_7
    if-ge v5, v3, :cond_14

    .line 411
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;

    invoke-direct {v7, v1, v2, v0}, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda1;-><init>(Lru/stalker/hub/NsGithub;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;)V

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "ns-github-"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v7, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    aput-object v6, v4, v5

    .line 420
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 422
    :cond_14
    monitor-enter p0

    .line 423
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v1, Lru/stalker/hub/NsGithub;->probeAt:J

    .line 424
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    iput-wide v5, v1, Lru/stalker/hub/NsGithub;->probeDone:J

    .line 425
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_15
    :goto_8
    move v0, v13

    move v2, v0

    :goto_9
    if-ge v0, v3, :cond_17

    .line 428
    aget-object v5, v4, v0

    invoke-virtual {v5}, Ljava/lang/Thread;->isAlive()Z

    move-result v5

    if-eqz v5, :cond_16

    move v2, v10

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_17
    if-nez v2, :cond_1b

    .line 435
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->saveState()V

    .line 436
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, v1, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    if-eqz v0, :cond_18

    goto :goto_a

    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 437
    :cond_19
    :goto_a
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    if-nez v0, :cond_1a

    goto :goto_b

    :cond_1a
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    iget-object v2, v1, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    invoke-direct {v0, v2}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 430
    :cond_1b
    invoke-direct {v1, v13}, Lru/stalker/hub/NsGithub;->progress(Z)V

    .line 431
    invoke-direct {v1}, Lru/stalker/hub/NsGithub;->probeSpeed()V

    const-wide/16 v5, 0x1f4

    .line 432
    :try_start_1
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 433
    :catch_0
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    if-eqz v0, :cond_15

    invoke-virtual {v1}, Lru/stalker/hub/NsGithub;->abort()V

    goto :goto_8

    :catchall_0
    move-exception v0

    .line 425
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 439
    :cond_1c
    :goto_b
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_22

    .line 440
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/hub/NsGithub$Piece;

    iget-object v3, v1, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    iget v2, v2, Lru/stalker/hub/NsGithub$Piece;->idx:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_c

    :cond_1d
    new-instance v0, Lru/stalker/hub/NsGithub$Fatal;

    const-string v2, "\u041d\u0435 \u0432\u0441\u0435 \u043a\u0443\u0441\u043a\u0438 \u0441\u043a\u0430\u0447\u0430\u043d\u044b \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {v0, v2}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 443
    :cond_1e
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->listener:Lru/stalker/hub/NsGithub$Listener;

    const-string v2, "\u0421\u043e\u0431\u0438\u0440\u0430\u044e \u043e\u0431\u0440\u0430\u0437\u044b \u0438\u0433\u0440\u044b\u2026"

    invoke-interface {v0, v2}, Lru/stalker/hub/NsGithub$Listener;->onStatus(Ljava/lang/String;)V

    .line 444
    :goto_d
    sget-object v0, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    array-length v2, v0

    if-ge v13, v2, :cond_21

    .line 445
    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    aget-object v4, v0, v13

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, ".download_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    aget-object v5, v0, v13

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 446
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    sget-object v6, Lru/stalker/hub/NsGithub;->SIZES:[J

    aget-wide v7, v6, v13

    cmp-long v4, v4, v7

    if-lez v4, :cond_1f

    new-instance v4, Ljava/io/RandomAccessFile;

    const-string v5, "rw"

    invoke-direct {v4, v2, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_3
    aget-wide v7, v6, v13

    invoke-virtual {v4, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_f

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_e

    :catchall_2
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v2

    .line 447
    :cond_1f
    :goto_f
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    aget-wide v7, v6, v13

    cmp-long v4, v4, v7

    if-nez v4, :cond_20

    .line 449
    :try_start_5
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_5} :catch_1

    add-int/lit8 v13, v13, 0x1

    goto :goto_d

    :catch_1
    move-exception v0

    .line 450
    new-instance v2, Lru/stalker/hub/NsGithub$Fatal;

    sget-object v3, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    aget-object v3, v3, v13

    invoke-virtual {v0}, Landroid/system/ErrnoException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043e\u0431\u0440\u0430\u0437 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 447
    :cond_20
    new-instance v2, Lru/stalker/hub/NsGithub$Fatal;

    aget-object v0, v0, v13

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0424\u0430\u0439\u043b "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0441\u043e\u0431\u0440\u0430\u043d \u043d\u0435 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 452
    :cond_21
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    const-string v3, ".download_ns_github.json"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 453
    iget-object v0, v1, Lru/stalker/hub/NsGithub;->done:Ljava/util/concurrent/atomic/AtomicLong;

    move-wide/from16 v2, v16

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 454
    invoke-direct {v1, v10}, Lru/stalker/hub/NsGithub;->progress(Z)V

    return-void

    .line 439
    :cond_22
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static sameSizeCopy(Ljava/io/File;Ljava/lang/String;J)Ljava/io/File;
    .locals 4

    const/16 v0, 0x2e

    .line 240
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 243
    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 244
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ?\\(\\d+\\)|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ?\\(\\d+\\)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    .line 242
    invoke-static {p1, v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 246
    :cond_0
    new-instance v1, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;

    invoke-direct {v1, p2, p3, p1}, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;-><init>(JLjava/util/regex/Pattern;)V

    invoke-virtual {p0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 247
    array-length p1, p0

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    aget-object p0, p0, v2

    return-object p0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private declared-synchronized saveState()V
    .locals 6

    monitor-enter p0

    .line 732
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 733
    const-string v1, "v"

    sget-object v2, Lru/stalker/hub/NsGithub;->BASE_SHA:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 734
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 735
    iget-object v2, p0, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    iget-object v3, p0, Lru/stalker/hub/NsGithub;->ok:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 736
    :try_start_2
    const-string v2, "ok"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 737
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 738
    iget-object v2, p0, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    monitor-enter v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    iget-object v3, p0, Lru/stalker/hub/NsGithub;->pos:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 739
    :try_start_4
    const-string v2, "pos"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 740
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    const-string v3, ".download_ns_github.json.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 741
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 742
    :try_start_5
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 743
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 744
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 745
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    const-string v3, ".download_ns_github.json"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 741
    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_2
    move-exception v0

    .line 738
    :try_start_9
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_3
    move-exception v0

    .line 735
    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :try_start_c
    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    throw v0

    .line 748
    :catch_0
    :goto_3
    monitor-exit p0

    return-void
.end method

.method public static spaceNeeded(Ljava/io/File;)J
    .locals 12

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v3, v0

    .line 212
    :goto_0
    sget-object v5, Lru/stalker/hub/NsGithub;->FILES:[Ljava/lang/String;

    array-length v6, v5

    if-ge v2, v6, :cond_1

    .line 213
    new-instance v6, Ljava/io/File;

    aget-object v7, v5, v2

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, ".download_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, p0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/hub/NsGithub;->allocated(Ljava/io/File;)J

    move-result-wide v6

    new-instance v8, Ljava/io/File;

    aget-object v9, v5, v2

    invoke-direct {v8, p0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8}, Lru/stalker/hub/NsGithub;->allocated(Ljava/io/File;)J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 215
    sget-object v8, Lru/stalker/hub/NsGithub;->SIZES:[J

    aget-wide v9, v8, v2

    cmp-long v11, v6, v9

    if-gez v11, :cond_0

    aget-object v5, v5, v2

    invoke-static {p0, v5, v9, v10}, Lru/stalker/hub/NsGithub;->sameSizeCopy(Ljava/io/File;Ljava/lang/String;J)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_0

    aget-wide v6, v8, v2

    .line 216
    :cond_0
    aget-wide v9, v8, v2

    sub-long/2addr v9, v6

    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-long/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-wide v3
.end method

.method public static usable(Ljava/io/File;)J
    .locals 2

    :goto_0
    if-eqz p0, :cond_1

    .line 224
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    return-wide v0

    .line 223
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static zeroHoles(Ljava/io/File;)Ljava/lang/String;
    .locals 20

    .line 303
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0x60

    .line 304
    :try_start_1
    new-array v0, v0, [B

    .line 305
    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v5, 0x0

    move v6, v5

    const-wide/16 v7, 0x0

    :goto_0
    const/16 v9, 0x8

    if-ge v6, v9, :cond_0

    add-int/lit8 v9, v6, 0x28

    .line 307
    aget-byte v9, v0, v9

    int-to-long v9, v9

    const-wide/16 v11, 0xff

    and-long/2addr v9, v11

    mul-int/lit8 v11, v6, 0x8

    shl-long/2addr v9, v11

    or-long/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 308
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/32 v8, 0x10000

    cmp-long v0, v6, v8

    const/4 v2, 0x0

    if-gtz v0, :cond_1

    .line 326
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v2

    .line 310
    :cond_1
    :try_start_3
    div-long v10, v6, v8

    const-wide/16 v12, 0x80

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    const-wide/16 v12, 0x2

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    long-to-int v0, v10

    const/high16 v10, 0x10000

    .line 311
    new-array v11, v10, [B

    const-wide/16 v12, -0x1

    move v14, v5

    move v15, v14

    :goto_1
    if-ge v14, v0, :cond_5

    sub-long v16, v6, v8

    move-object/from16 p0, v2

    const-wide/16 v18, 0x0

    int-to-long v2, v14

    mul-long v16, v16, v2

    add-int/lit8 v2, v0, -0x1

    int-to-long v2, v2

    .line 315
    div-long v16, v16, v2

    const-wide/16 v2, 0x1000

    .line 316
    rem-long v2, v16, v2

    sub-long v2, v16, v2

    .line 317
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 318
    invoke-virtual {v1, v11}, Ljava/io/RandomAccessFile;->readFully([B)V

    move v4, v5

    const/16 v17, 0x1

    :goto_2
    if-ge v4, v10, :cond_3

    if-eqz v17, :cond_3

    .line 320
    aget-byte v17, v11, v4

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x1

    aget-byte v17, v11, v17

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x2

    aget-byte v17, v11, v17

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x3

    aget-byte v17, v11, v17

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x4

    aget-byte v17, v11, v17

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x5

    aget-byte v17, v11, v17

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x6

    aget-byte v17, v11, v17

    if-nez v17, :cond_2

    add-int/lit8 v17, v4, 0x7

    aget-byte v17, v11, v17
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v17, :cond_2

    const/16 v17, 0x1

    goto :goto_3

    :cond_2
    move/from16 v17, v5

    :goto_3
    add-int/lit8 v4, v4, 0x8

    goto :goto_2

    :cond_3
    if-eqz v17, :cond_4

    add-int/lit8 v15, v15, 0x1

    cmp-long v4, v12, v18

    if-gez v4, :cond_4

    move-wide v12, v2

    :cond_4
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p0

    goto :goto_1

    :cond_5
    move-object/from16 p0, v2

    if-nez v15, :cond_6

    .line 326
    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return-object p0

    .line 325
    :cond_6
    :try_start_5
    invoke-static {v12, v13}, Lru/stalker/hub/NsGithub;->gb(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043f\u0443\u0441\u0442\u044b\u0435 \u043c\u0435\u0441\u0442\u0430 ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0438\u0437 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043d\u044b\u0445, \u043f\u0435\u0440\u0432\u043e\u0435 \u2014 \u043d\u0430 "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0413\u0411 \u043e\u0442 \u043d\u0430\u0447\u0430\u043b\u0430)"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 326
    :try_start_6
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    return-object v0

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 303
    :try_start_7
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception v0

    .line 327
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u043d\u0435 \u0447\u0438\u0442\u0430\u0435\u0442\u0441\u044f ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abort()V
    .locals 3

    .line 160
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 161
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    monitor-enter v0

    .line 162
    :try_start_0
    iget-object v1, p0, Lru/stalker/hub/NsGithub;->open:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 163
    :cond_0
    :try_start_2
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    .line 156
    iget-object v0, p0, Lru/stalker/hub/NsGithub;->dir:Ljava/io/File;

    return-object v0
.end method

.method synthetic lambda$run0$1$ru-stalker-hub-NsGithub(Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;)V
    .locals 2

    .line 413
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/hub/NsGithub$Piece;

    invoke-direct {p0, v0}, Lru/stalker/hub/NsGithub;->piece(Lru/stalker/hub/NsGithub$Piece;)V
    :try_end_0
    .catch Lru/stalker/hub/NsGithub$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 417
    iget-object p2, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    if-nez p2, :cond_0

    invoke-static {p1}, Lru/stalker/hub/NsGithub;->explain(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043b\u0430\u0441\u044c. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    goto :goto_1

    :catch_1
    move-exception p1

    .line 415
    invoke-virtual {p1}, Lru/stalker/hub/NsGithub$Fatal;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/hub/NsGithub;->fatal:Ljava/lang/String;

    :cond_0
    :goto_1
    return-void
.end method

.method public run()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 333
    :try_start_0
    invoke-direct {p0}, Lru/stalker/hub/NsGithub;->run0()V
    :try_end_0
    .catch Lru/stalker/hub/NsGithub$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 338
    iget-object v1, p0, Lru/stalker/hub/NsGithub;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    throw v0

    .line 339
    :cond_0
    new-instance v1, Lru/stalker/hub/NsGithub$Fatal;

    invoke-static {v0}, Lru/stalker/hub/NsGithub;->explain(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/hub/NsGithub$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_1
    move-exception v0

    .line 335
    throw v0
.end method
