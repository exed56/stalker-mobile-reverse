.class public final Lru/stalker/hub/P2p;
.super Ljava/lang/Object;
.source "P2p.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/P2p$Share;,
        Lru/stalker/hub/P2p$Unavailable;,
        Lru/stalker/hub/P2p$Entry;,
        Lru/stalker/hub/P2p$GiveUp;
    }
.end annotation


# static fields
.field public static final ANOMALY:Lru/stalker/hub/P2p$Share;

.field static final CATALOG_URL:Ljava/lang/String; = "https://stalker-mobile.ru/files/p2p/catalog.json"

.field static final FREE_RESERVE:J = 0x10000000L

.field private static final GAME_PREFS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final HIDDEN_GRACE_MS:J = 0xea60L

.field static final IP:Ljava/lang/String; = "http://192.144.58.41"

.field public static final K_BG:Ljava/lang/String; = "p2p_bg"

.field static final K_CATALOG:Ljava/lang/String; = "p2p_catalog"

.field public static final K_DOWN:Ljava/lang/String; = "p2p_down"

.field public static final K_MOBILE:Ljava/lang/String; = "p2p_mobile"

.field static final K_PORT:Ljava/lang/String; = "p2p_port"

.field public static final K_SEED:Ljava/lang/String; = "p2p_seed"

.field public static final K_UP:Ljava/lang/String; = "p2p_up"

.field static final K_UP_TOTAL:Ljava/lang/String; = "p2p_up_total"

.field static final MOD_MIN_RATE:I = 0x1e8480

.field static final MOD_NO_PEERS_MS:J = 0x2710L

.field static final MOD_RATE_WINDOW_MS:J = 0x4e20L

.field public static final NS:Lru/stalker/hub/P2p$Share;

.field static final POLICY_MS:J = 0x1388L

.field static final RESUME_SAVE_MS:J = 0xea60L

.field static final SITE:Ljava/lang/String; = "https://stalker-mobile.ru"

.field static final STALL_MS:J = 0x15f90L

.field static final STALL_TEXT:Ljava/lang/String; = "\n\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441\u0442\u043e\u0438\u0442: \u0443 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0432 \u0441\u0435\u0442\u0438 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0442 \u043d\u0443\u0436\u043d\u044b\u0445 \u0447\u0430\u0441\u0442\u0435\u0439, \u0430 \u043d\u0430\u0448 \u0441\u0435\u0440\u0432\u0435\u0440 \u0437\u0430\u043d\u044f\u0442 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u043c\u0438. \u041e\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u043c \u2014 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441\u0430\u043c\u0430 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430. \u0415\u0441\u043b\u0438 \u0441\u0442\u043e\u0438\u0442 \u0434\u043e\u043b\u044c\u0448\u0435 10\u201315 \u043c\u0438\u043d\u0443\u0442, \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043d\u0430 \u044d\u0442\u043e\u0439 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0435."

.field private static final TAG:Ljava/lang/String; = "StalkerP2p"

.field static final TRACKERS:[Ljava/lang/String;

.field public static final UP_DEFAULT:I = 0x2

.field public static final UP_KB:[I

.field static final UP_MOBILE_MIN:I = 0x4000

.field public static final UP_NAMES:[Ljava/lang/String;

.field static final WEB_GRACE_MS:J = 0x1f40L

.field static final WEB_OFF_AFTER_MS:J = 0xafc8L

.field static final WEB_OFF_RATE:I = 0x6acfc0

.field static final WEB_ON_RATE:I = 0x2dc6c0

.field private static final alerts:Lorg/libtorrent4j/AlertListener;

.field private static alertsGuarded:Z

.field private static app:Landroid/content/Context;

.field private static volatile appliedKey:Ljava/lang/String;

.field private static final broken:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile catalogFetched:Z

.field private static final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/hub/P2p$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile fatal:Ljava/lang/String;

.field private static final fetchRetryAt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile hashFails:I

.field private static volatile hiddenSince:J

.field private static volatile jobActive:Z

.field private static volatile jobDone:Ljava/lang/Runnable;

.field private static volatile lastSeedTitles:Ljava/lang/String;

.field private static volatile lastUpRate:J

.field private static netCb:Landroid/net/ConnectivityManager$NetworkCallback;

.field private static final policy:Ljava/lang/Runnable;

.field private static final resumeLock:Ljava/lang/Object;

.field private static final resumeSaves:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile shares:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/hub/P2p$Share;",
            ">;"
        }
    .end annotation
.end field

.field private static sm:Lorg/libtorrent4j/SessionManager;

.field private static final tiCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/libtorrent4j/TorrentInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static upCounted:J

.field private static volatile visible:I

.field private static worker:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$sfgetapp()Landroid/content/Context;
    .locals 1

    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetbroken()Ljava/util/Set;
    .locals 1

    sget-object v0, Lru/stalker/hub/P2p;->broken:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetentries()Ljava/util/Map;
    .locals 1

    sget-object v0, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgethashFails()I
    .locals 1

    sget v0, Lru/stalker/hub/P2p;->hashFails:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetjobActive()Z
    .locals 1

    sget-boolean v0, Lru/stalker/hub/P2p;->jobActive:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsm()Lorg/libtorrent4j/SessionManager;
    .locals 1

    sget-object v0, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetvisible()I
    .locals 1

    sget v0, Lru/stalker/hub/P2p;->visible:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetworker()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lru/stalker/hub/P2p;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputappliedKey(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lru/stalker/hub/P2p;->appliedKey:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputfatal(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lru/stalker/hub/P2p;->fatal:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputhashFails(I)V
    .locals 0

    sput p0, Lru/stalker/hub/P2p;->hashFails:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputhiddenSince(J)V
    .locals 0

    sput-wide p0, Lru/stalker/hub/P2p;->hiddenSince:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputvisible(I)V
    .locals 0

    sput p0, Lru/stalker/hub/P2p;->visible:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyPolicy()V
    .locals 0

    invoke-static {}, Lru/stalker/hub/P2p;->applyPolicy()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdoneResume(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lru/stalker/hub/P2p;->doneResume(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smentryOf(Lorg/libtorrent4j/TorrentHandle;)Lru/stalker/hub/P2p$Entry;
    .locals 0

    invoke-static {p0}, Lru/stalker/hub/P2p;->entryOf(Lorg/libtorrent4j/TorrentHandle;)Lru/stalker/hub/P2p$Entry;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smonForeground()V
    .locals 0

    invoke-static {}, Lru/stalker/hub/P2p;->onForeground()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 15

    const/16 v0, 0x200

    const/16 v1, 0x400

    const/16 v2, 0x800

    const/16 v3, 0x1400

    const/4 v4, 0x0

    .line 97
    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/hub/P2p;->UP_KB:[I

    .line 98
    const-string v0, "5"

    const-string v1, "\u221e"

    const-string v2, "0,5"

    const-string v3, "1"

    const-string v5, "2"

    filled-new-array {v2, v3, v5, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/P2p;->UP_NAMES:[Ljava/lang/String;

    .line 156
    const-string v0, "https://stalker-mobile.ru/announce"

    const-string v1, "http://192.144.58.41/announce"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/P2p;->TRACKERS:[Ljava/lang/String;

    .line 159
    new-instance v5, Lru/stalker/hub/P2p$Share;

    const-string v0, "https://stalker-mobile.ru/files/p2p/anomaly-1.5.3/"

    const-string v1, "http://192.144.58.41/files/p2p/anomaly-1.5.3/"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v6, "anomaly"

    const-string v7, "S.T.A.L.K.E.R. Anomaly"

    const-string v8, "launcher_anomaly"

    const-string v9, "d79ff81182be059b1b0f087f9b9fec0e52da52cc"

    const-string v10, "p2p/anomaly-1.5.3.torrent"

    const-string v11, "db"

    const/4 v12, 0x0

    invoke-direct/range {v5 .. v13}, Lru/stalker/hub/P2p$Share;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    sput-object v5, Lru/stalker/hub/P2p;->ANOMALY:Lru/stalker/hub/P2p$Share;

    .line 162
    new-instance v6, Lru/stalker/hub/P2p$Share;

    const/4 v13, 0x1

    new-array v14, v4, [Ljava/lang/String;

    const-string v7, "ns"

    const-string v8, "\u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u0430\u044f \u0441\u043e\u043b\u044f\u043d\u043a\u0430\u00bb"

    const-string v9, "launcher_ns"

    const-string v10, "09d362155cc8554db920a9c30ee952f0ed85438a"

    const-string v11, "ns/NS_OGSR.torrent"

    const-string v12, "NS_OGSR"

    invoke-direct/range {v6 .. v14}, Lru/stalker/hub/P2p$Share;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    sput-object v6, Lru/stalker/hub/P2p;->NS:Lru/stalker/hub/P2p$Share;

    .line 217
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->GAME_PREFS:Ljava/util/Map;

    .line 219
    const-string v1, "soc"

    const-string v2, "launcher"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    const-string v1, "cop"

    const-string v2, "launcher_cop"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    const-string v1, "cs"

    const-string v2, "launcher_cs"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    .line 259
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->resumeLock:Ljava/lang/Object;

    .line 260
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->resumeSaves:Ljava/util/Map;

    .line 265
    const-string v0, ""

    sput-object v0, Lru/stalker/hub/P2p;->lastSeedTitles:Ljava/lang/String;

    .line 555
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->tiCache:Ljava/util/Map;

    .line 566
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->fetchRetryAt:Ljava/util/Map;

    .line 748
    new-instance v0, Lru/stalker/hub/P2p$2;

    invoke-direct {v0}, Lru/stalker/hub/P2p$2;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->alerts:Lorg/libtorrent4j/AlertListener;

    .line 799
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/P2p;->broken:Ljava/util/Set;

    .line 878
    new-instance v0, Lru/stalker/hub/P2p$3;

    invoke-direct {v0}, Lru/stalker/hub/P2p$3;-><init>()V

    sput-object v0, Lru/stalker/hub/P2p;->policy:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;Ljava/io/File;[Lorg/libtorrent4j/Priority;Lorg/libtorrent4j/swig/torrent_flags_t;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentHandle;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 635
    invoke-static {}, Lru/stalker/hub/P2p;->session()Lorg/libtorrent4j/SessionManager;

    move-result-object v0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    .line 636
    invoke-virtual/range {v0 .. v6}, Lorg/libtorrent4j/SessionManager;->download(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;Ljava/io/File;[Lorg/libtorrent4j/Priority;Ljava/util/List;Lorg/libtorrent4j/swig/torrent_flags_t;)V

    .line 637
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    const-wide/16 p2, 0x7530

    add-long/2addr p0, p2

    .line 639
    :goto_0
    invoke-virtual {v1}, Lorg/libtorrent4j/TorrentInfo;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/libtorrent4j/SessionManager;->find(Lorg/libtorrent4j/Sha1Hash;)Lorg/libtorrent4j/TorrentHandle;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_1

    :cond_0
    return-object p2

    :cond_1
    :goto_1
    if-eqz p5, :cond_3

    .line 640
    invoke-virtual {p5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_2

    :cond_2
    new-instance p0, Ljava/io/InterruptedIOException;

    const-string p1, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {p0, p1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 641
    :cond_3
    :goto_2
    sget-object p2, Lru/stalker/hub/P2p;->fatal:Ljava/lang/String;

    if-nez p2, :cond_5

    .line 642
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    cmp-long p2, p2, p0

    if-gtz p2, :cond_4

    const-wide/16 p2, 0x64

    .line 643
    invoke-static {p2, p3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 642
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0420\u0430\u0437\u0434\u0430\u0447\u0430 \u043d\u0435 \u0434\u043e\u0431\u0430\u0432\u0438\u043b\u0430\u0441\u044c \u0432 \u0441\u0435\u0430\u043d\u0441"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 641
    :cond_5
    new-instance p0, Ljava/io/IOException;

    sget-object p1, Lru/stalker/hub/P2p;->fatal:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static anyInstalled(Landroid/content/Context;)Z
    .locals 2

    .line 1127
    sget-object p0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1128
    :cond_0
    invoke-static {}, Lru/stalker/hub/P2p;->shares()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/hub/P2p$Share;

    invoke-static {v1}, Lru/stalker/hub/P2p;->installedSave(Lru/stalker/hub/P2p$Share;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private static applyPolicy()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 891
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/hub/P2p;->unmetered(Landroid/content/Context;)Z

    move-result v0

    .line 893
    const-class v1, Lru/stalker/hub/P2p;

    monitor-enter v1

    .line 895
    :try_start_0
    sget-object v2, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/hub/P2p$Entry;

    iget-boolean v5, v5, Lru/stalker/hub/P2p$Entry;->downloading:Z

    if-eqz v5, :cond_0

    move v4, v6

    goto :goto_0

    .line 896
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 897
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 898
    sget v5, Lru/stalker/hub/P2p;->visible:I

    if-gtz v5, :cond_3

    sget-wide v7, Lru/stalker/hub/P2p;->hiddenSince:J

    const-wide/16 v9, 0x0

    cmp-long v5, v7, v9

    if-lez v5, :cond_2

    sget-wide v7, Lru/stalker/hub/P2p;->hiddenSince:J

    sub-long/2addr v1, v7

    const-wide/32 v7, 0xea60

    cmp-long v1, v1, v7

    if-gez v1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v3

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v6

    .line 899
    :goto_2
    invoke-static {}, Lru/stalker/hub/P2p;->gameRunning()Z

    move-result v2

    if-nez v0, :cond_5

    .line 900
    sget-object v5, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const-string v7, "p2p_mobile"

    invoke-static {v5, v7}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    move v5, v3

    goto :goto_4

    :cond_5
    :goto_3
    move v5, v6

    .line 901
    :goto_4
    sget-object v7, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const-string v8, "p2p_seed"

    invoke-static {v7, v8}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    if-eqz v5, :cond_7

    if-nez v2, :cond_7

    if-nez v1, :cond_6

    sget-boolean v1, Lru/stalker/hub/P2p;->jobActive:Z

    if-eqz v1, :cond_7

    sget-object v1, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v1}, Lru/stalker/hub/P2p;->charging(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_6
    move v3, v6

    :cond_7
    if-nez v4, :cond_9

    if-nez v3, :cond_9

    .line 903
    sget-object v0, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    if-eqz v0, :cond_8

    invoke-static {}, Lru/stalker/hub/P2p;->closeSession()V

    .line 904
    :cond_8
    sget-boolean v0, Lru/stalker/hub/P2p;->jobActive:Z

    if-eqz v0, :cond_16

    sget-object v0, Lru/stalker/hub/P2p;->jobDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_16

    sget-object v0, Lru/stalker/hub/P2p;->jobDone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_9
    if-eqz v3, :cond_a

    .line 907
    invoke-static {}, Lru/stalker/hub/P2p;->checkSeedOnly()V

    invoke-static {}, Lru/stalker/hub/P2p;->seedInstalled()V

    goto :goto_5

    .line 908
    :cond_a
    invoke-static {}, Lru/stalker/hub/P2p;->dropSeedOnly()V

    .line 909
    :goto_5
    const-class v2, Lru/stalker/hub/P2p;

    monitor-enter v2

    .line 910
    :try_start_1
    sget-object v1, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    if-nez v1, :cond_b

    monitor-exit v2

    return-void

    .line 912
    :cond_b
    sget-object v1, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const-string v3, "p2p_seed"

    invoke-static {v1, v3}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    if-eqz v5, :cond_c

    sget-object v1, Lru/stalker/hub/P2p;->UP_KB:[I

    sget-object v3, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v3}, Lru/stalker/hub/P2p;->upIndex(Landroid/content/Context;)I

    move-result v3

    aget v1, v1, v3

    mul-int/lit16 v1, v1, 0x400

    goto :goto_6

    :cond_c
    const/16 v1, 0x4000

    .line 913
    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 914
    sget-object v4, Lru/stalker/hub/P2p;->appliedKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 915
    sput-object v3, Lru/stalker/hub/P2p;->appliedKey:Ljava/lang/String;

    .line 916
    new-instance v3, Lorg/libtorrent4j/SettingsPack;

    invoke-direct {v3}, Lorg/libtorrent4j/SettingsPack;-><init>()V

    .line 917
    invoke-virtual {v3, v1}, Lorg/libtorrent4j/SettingsPack;->uploadRateLimit(I)Lorg/libtorrent4j/SettingsPack;

    .line 918
    sget-object v4, Lorg/libtorrent4j/swig/settings_pack$bool_types;->enable_dht:Lorg/libtorrent4j/swig/settings_pack$bool_types;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/settings_pack$bool_types;->swigValue()I

    move-result v4

    invoke-virtual {v3, v4, v0}, Lorg/libtorrent4j/SettingsPack;->setBoolean(IZ)Lorg/libtorrent4j/SettingsPack;

    .line 919
    sget-object v4, Lorg/libtorrent4j/swig/settings_pack$bool_types;->enable_lsd:Lorg/libtorrent4j/swig/settings_pack$bool_types;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/settings_pack$bool_types;->swigValue()I

    move-result v4

    invoke-virtual {v3, v4, v0}, Lorg/libtorrent4j/SettingsPack;->setBoolean(IZ)Lorg/libtorrent4j/SettingsPack;

    .line 920
    sget-object v4, Lorg/libtorrent4j/swig/settings_pack$int_types;->unchoke_slots_limit:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v4}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v4

    if-eqz v0, :cond_d

    const/16 v5, 0x8

    goto :goto_7

    :cond_d
    const/4 v5, 0x3

    :goto_7
    invoke-virtual {v3, v4, v5}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    if-eqz v0, :cond_e

    const/16 v4, 0x50

    goto :goto_8

    :cond_e
    const/16 v4, 0x28

    .line 921
    :goto_8
    invoke-virtual {v3, v4}, Lorg/libtorrent4j/SettingsPack;->connectionsLimit(I)Lorg/libtorrent4j/SettingsPack;

    .line 922
    sget-object v4, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    invoke-virtual {v4, v3}, Lorg/libtorrent4j/SessionManager;->applySettings(Lorg/libtorrent4j/SettingsPack;)V

    .line 923
    const-string v3, "StalkerP2p"

    if-eqz v0, :cond_f

    const-string v0, " (wifi)"

    goto :goto_9

    :cond_f
    const-string v0, " (mobile)"

    :goto_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "upload limit "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    :cond_10
    invoke-static {}, Lru/stalker/hub/P2p;->countUpload()V

    .line 926
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 927
    sget-object v1, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/P2p$Entry;

    .line 928
    iget-boolean v4, v3, Lru/stalker/hub/P2p$Entry;->downloading:Z

    if-nez v4, :cond_11

    iget-object v4, v3, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v4, :cond_11

    iget-object v4, v3, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v4}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v4

    if-nez v4, :cond_12

    goto :goto_a

    .line 929
    :cond_12
    iget-object v4, v3, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v4, v4, Lru/stalker/hub/P2p$Share;->title:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_13

    goto :goto_a

    .line 930
    :cond_13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_14

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 931
    :cond_14
    iget-object v3, v3, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v3, v3, Lru/stalker/hub/P2p$Share;->title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 933
    :cond_15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/P2p;->lastSeedTitles:Ljava/lang/String;

    .line 934
    sget-object v0, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    invoke-virtual {v0}, Lorg/libtorrent4j/SessionManager;->uploadRate()J

    move-result-wide v0

    sput-wide v0, Lru/stalker/hub/P2p;->lastUpRate:J

    .line 935
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 936
    sget-boolean v0, Lru/stalker/hub/P2p;->jobActive:Z

    if-eqz v0, :cond_16

    invoke-static {}, Lru/stalker/hub/P2p;->entriesSeedable()I

    move-result v0

    if-nez v0, :cond_16

    sget-object v0, Lru/stalker/hub/P2p;->jobDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_16

    sget-object v0, Lru/stalker/hub/P2p;->jobDone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_16
    return-void

    :catchall_0
    move-exception v0

    .line 935
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 896
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method static assetTorrent(Lru/stalker/hub/P2p$Share;)Lorg/libtorrent4j/TorrentInfo;
    .locals 2

    .line 559
    sget-object v0, Lru/stalker/hub/P2p;->tiCache:Ljava/util/Map;

    iget-object v1, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/TorrentInfo;

    if-eqz v1, :cond_0

    return-object v1

    .line 561
    :cond_0
    invoke-static {p0}, Lru/stalker/hub/P2p;->readAssetTorrent(Lru/stalker/hub/P2p$Share;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 562
    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v1
.end method

.method private static cache(Ljava/io/File;[B)Lorg/libtorrent4j/TorrentInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 625
    :try_start_0
    new-instance v0, Lorg/libtorrent4j/TorrentInfo;

    invoke-direct {v0, p1}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 629
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentInfo;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v2

    invoke-virtual {v2}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".torrent"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lru/stalker/hub/P2p;->writeAtomic(Ljava/io/File;[B)V

    return-object v0

    .line 627
    :catch_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0424\u0430\u0439\u043b \u0442\u043e\u0440\u0440\u0435\u043d\u0442\u0430 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static catalogFor(Lru/stalker/hub/P2p$Share;)Lorg/json/JSONObject;
    .locals 5

    const/4 v0, 0x0

    .line 1214
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    sget-object v2, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "p2p_catalog"

    const-string v4, "{}"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "shares"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 1215
    :cond_0
    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method static charging(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    .line 1154
    :try_start_0
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const/4 v1, -0x1

    if-nez p0, :cond_0

    goto :goto_0

    .line 1155
    :cond_0
    const-string v2, "status"

    invoke-virtual {p0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 p0, 0x2

    if-eq v1, p0, :cond_2

    const/4 p0, 0x5

    if-ne v1, p0, :cond_1

    goto :goto_1

    :cond_1
    return v0

    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0

    :catch_0
    return v0
.end method

.method private static checkSeedOnly()V
    .locals 7

    .line 1003
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/hub/P2p$Entry;

    .line 1004
    iget-boolean v2, v1, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v2}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Lru/stalker/hub/P2p$Entry;->addedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_0

    .line 1005
    :cond_1
    iget-object v2, v1, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v2}, Lorg/libtorrent4j/TorrentHandle;->getFlags()Lorg/libtorrent4j/swig/torrent_flags_t;

    move-result-object v2

    sget-object v3, Lorg/libtorrent4j/TorrentFlags;->SEED_MODE:Lorg/libtorrent4j/swig/torrent_flags_t;

    invoke-virtual {v2, v3}, Lorg/libtorrent4j/swig/torrent_flags_t;->and_(Lorg/libtorrent4j/swig/torrent_flags_t;)Lorg/libtorrent4j/swig/torrent_flags_t;

    move-result-object v2

    invoke-virtual {v2}, Lorg/libtorrent4j/swig/torrent_flags_t;->non_zero()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1006
    sget-object v3, Lru/stalker/hub/P2p;->broken:Ljava/util/Set;

    iget-object v4, v1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v4, v4, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    .line 1007
    sget-object v3, Lru/stalker/hub/P2p;->broken:Ljava/util/Set;

    iget-object v4, v1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v4, v4, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1009
    iget-object v3, v1, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v3}, Lorg/libtorrent4j/TorrentHandle;->status()Lorg/libtorrent4j/TorrentStatus;

    move-result-object v3

    .line 1010
    invoke-virtual {v3}, Lorg/libtorrent4j/TorrentStatus;->isSeeding()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Lorg/libtorrent4j/TorrentStatus;->progress()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_3

    goto :goto_0

    .line 1012
    :cond_3
    iget-object v3, v1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    invoke-static {v3}, Lru/stalker/hub/P2p;->assetTorrent(Lru/stalker/hub/P2p$Share;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object v3

    if-eqz v3, :cond_4

    if-nez v2, :cond_4

    .line 1014
    sget-object v2, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v4, v4, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "p2p_bad_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lru/stalker/hub/P2p$Entry;->save:Ljava/io/File;

    invoke-static {v3, v5}, Lru/stalker/hub/P2p;->signature(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1015
    :cond_4
    const-string v2, "StalkerP2p"

    iget-object v3, v1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v3, v3, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "installed files differ from the share, not seeding: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1016
    sget-object v2, Lru/stalker/hub/P2p;->broken:Ljava/util/Set;

    iget-object v3, v1, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v3, v3, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1017
    const-class v2, Lru/stalker/hub/P2p;

    monitor-enter v2

    const/4 v3, 0x1

    :try_start_0
    invoke-static {v1, v3}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    monitor-exit v2

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_5
    return-void
.end method

.method private static declared-synchronized closeSession()V
    .locals 5

    const-class v0, Lru/stalker/hub/P2p;

    monitor-enter v0

    .line 863
    :try_start_0
    sget-object v1, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 864
    monitor-exit v0

    return-void

    .line 865
    :cond_0
    :try_start_1
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/P2p$Entry;

    iget-boolean v3, v3, Lru/stalker/hub/P2p$Entry;->downloading:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return-void

    .line 866
    :cond_2
    :try_start_2
    invoke-static {}, Lru/stalker/hub/P2p;->countUpload()V

    .line 867
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/P2p$Entry;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    goto :goto_0

    .line 868
    :cond_3
    invoke-static {}, Lru/stalker/hub/P2p;->unregisterNetwork()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 869
    :try_start_3
    invoke-virtual {v1}, Lorg/libtorrent4j/SessionManager;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_4
    const-string v2, "StalkerP2p"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stop: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    const/4 v1, 0x0

    .line 870
    sput-object v1, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    const-wide/16 v1, 0x0

    .line 871
    sput-wide v1, Lru/stalker/hub/P2p;->lastUpRate:J

    .line 872
    const-string v1, ""

    sput-object v1, Lru/stalker/hub/P2p;->lastSeedTitles:Ljava/lang/String;

    .line 873
    const-string v1, "StalkerP2p"

    const-string v2, "session closed"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 874
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v1
.end method

.method static complete(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;)Z
    .locals 6

    .line 1059
    invoke-virtual {p0}, Lorg/libtorrent4j/TorrentInfo;->files()Lorg/libtorrent4j/FileStorage;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 1060
    :goto_0
    invoke-virtual {p0}, Lorg/libtorrent4j/FileStorage;->numFiles()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1061
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0, v1}, Lorg/libtorrent4j/FileStorage;->filePath(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1062
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p0, v1}, Lorg/libtorrent4j/FileStorage;->fileSize(I)J

    move-result-wide v4

    cmp-long v2, v2, v4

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

.method private static countUpload()V
    .locals 7

    .line 1072
    sget-object v0, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1074
    :cond_0
    invoke-virtual {v0}, Lorg/libtorrent4j/SessionManager;->totalUpload()J

    move-result-wide v0

    .line 1075
    sget-wide v2, Lru/stalker/hub/P2p;->upCounted:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 1077
    sput-wide v0, Lru/stalker/hub/P2p;->upCounted:J

    .line 1078
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1079
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v6, "p2p_up_total"

    invoke-interface {v0, v6, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    add-long/2addr v4, v2

    invoke-interface {v1, v6, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    :goto_0
    return-void
.end method

.method private static doneResume(Ljava/lang/String;)V
    .locals 4

    .line 810
    sget-object v0, Lru/stalker/hub/P2p;->resumeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 811
    :try_start_0
    sget-object v1, Lru/stalker/hub/P2p;->resumeSaves:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x1

    if-nez v2, :cond_0

    goto :goto_0

    .line 812
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v3, v2

    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 813
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 814
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static download(Landroid/content/Context;Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    .line 330
    invoke-static/range {v0 .. v8}, Lru/stalker/hub/P2p;->download(Landroid/content/Context;Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;I)Lorg/libtorrent4j/TorrentInfo;

    move-result-object p0

    return-object p0
.end method

.method static download(Landroid/content/Context;Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;I)Lorg/libtorrent4j/TorrentInfo;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p6

    move-object/from16 v8, p7

    .line 366
    sget-object v3, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    if-nez v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    instance-of v3, v3, Landroid/app/Application;

    if-eqz v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Application;

    invoke-static {v3}, Lru/stalker/hub/P2p;->init(Landroid/app/Application;)V

    .line 367
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0441\u043e\u0437\u0434\u0430\u0451\u0442\u0441\u044f \u043f\u0430\u043f\u043a\u0430 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 368
    :cond_2
    :goto_0
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/io/IOException;

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0441\u043e\u0437\u0434\u0430\u0451\u0442\u0441\u044f \u043f\u0430\u043f\u043a\u0430 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 370
    :cond_4
    :goto_1
    :try_start_0
    invoke-static {}, Lru/stalker/hub/P2p;->ensureSession()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    move-object/from16 v3, p4

    .line 374
    invoke-static {v0, v1, v3, v2, v8}, Lru/stalker/hub/P2p;->loadTorrent(Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/lang/String;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object v3

    .line 375
    invoke-virtual {v3}, Lorg/libtorrent4j/TorrentInfo;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v4

    invoke-virtual {v4}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object v13

    if-eqz v0, :cond_5

    goto :goto_2

    .line 376
    :cond_5
    invoke-static {v13}, Lru/stalker/hub/P2p;->share(Ljava/lang/String;)Lru/stalker/hub/P2p$Share;

    move-result-object v0

    .line 378
    :goto_2
    const-class v4, Lru/stalker/hub/P2p;

    monitor-enter v4

    .line 379
    :try_start_1
    sget-object v5, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v5, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/hub/P2p$Entry;

    const/4 v7, 0x0

    if-eqz v6, :cond_6

    .line 380
    invoke-static {v6, v7}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    .line 381
    :cond_6
    new-instance v6, Lru/stalker/hub/P2p$Entry;

    if-eqz v0, :cond_7

    :goto_3
    move-object v9, v4

    move-object/from16 v4, p2

    goto :goto_4

    :cond_7
    new-instance v9, Lru/stalker/hub/P2p$Share;

    const-string v10, "x"

    invoke-virtual {v3}, Lorg/libtorrent4j/TorrentInfo;->name()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3}, Lorg/libtorrent4j/TorrentInfo;->name()Ljava/lang/String;

    move-result-object v15

    new-array v0, v7, [Ljava/lang/String;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x1

    move-object/from16 v17, v0

    invoke-direct/range {v9 .. v17}, Lru/stalker/hub/P2p$Share;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    move-object v0, v9

    goto :goto_3

    :goto_4
    :try_start_2
    invoke-direct {v6, v0, v4, v1}, Lru/stalker/hub/P2p$Entry;-><init>(Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;)V

    const/4 v10, 0x1

    .line 382
    iput-boolean v10, v6, Lru/stalker/hub/P2p$Entry;->downloading:Z

    .line 383
    invoke-interface {v5, v13, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    monitor-exit v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    const/4 v0, 0x0

    .line 385
    sput-object v0, Lru/stalker/hub/P2p;->fatal:Ljava/lang/String;

    .line 386
    sput v7, Lru/stalker/hub/P2p;->hashFails:I

    .line 389
    :try_start_3
    new-instance v5, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".resume"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p5, :cond_8

    .line 390
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "StalkerP2p"

    const-string v9, "resume not deleted"

    invoke-static {v1, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    :cond_8
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "\u041f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u044e \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443\u2026"

    goto :goto_5

    :cond_9
    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e, \u0447\u0442\u043e \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043e\u2026"

    :goto_5
    invoke-interface {v2, v1}, Lru/stalker/hub/TorrentDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 392
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v1, :cond_a

    goto :goto_6

    :cond_a
    move-object v5, v0

    :goto_6
    move v1, v7

    :try_start_4
    sget-object v7, Lorg/libtorrent4j/TorrentFlags;->AUTO_MANAGED:Lorg/libtorrent4j/swig/torrent_flags_t;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object v9, v6

    const/4 v6, 0x0

    :try_start_5
    invoke-static/range {v3 .. v8}, Lru/stalker/hub/P2p;->add(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;Ljava/io/File;[Lorg/libtorrent4j/Priority;Lorg/libtorrent4j/swig/torrent_flags_t;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentHandle;

    move-result-object v4

    iput-object v4, v9, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    .line 393
    iget-object v4, v9, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    sget-object v5, Lorg/libtorrent4j/TorrentFlags;->AUTO_MANAGED:Lorg/libtorrent4j/swig/torrent_flags_t;

    invoke-virtual {v4, v5}, Lorg/libtorrent4j/TorrentHandle;->unsetFlags(Lorg/libtorrent4j/swig/torrent_flags_t;)V

    .line 394
    invoke-static {v9, v3, v1}, Lru/stalker/hub/P2p;->setupSources(Lru/stalker/hub/P2p$Entry;Lorg/libtorrent4j/TorrentInfo;Z)V

    .line 395
    iget-object v4, v9, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v4}, Lorg/libtorrent4j/TorrentHandle;->resume()V

    .line 396
    sput-object v0, Lru/stalker/hub/P2p;->appliedKey:Ljava/lang/String;

    .line 397
    invoke-static/range {p0 .. p0}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    move/from16 v0, p8

    .line 398
    invoke-static {v9, v3, v2, v8, v0}, Lru/stalker/hub/P2p;->loop(Lru/stalker/hub/P2p$Entry;Lorg/libtorrent4j/TorrentInfo;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;I)V

    const-wide/16 v4, 0x1388

    .line 399
    invoke-static {v9, v4, v5}, Lru/stalker/hub/P2p;->saveResume(Lru/stalker/hub/P2p$Entry;J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 401
    :try_start_6
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e: \u043a\u0430\u0436\u0434\u044b\u0439 \u043a\u0443\u0441\u043e\u043a \u0441\u0432\u0435\u0440\u0435\u043d \u0441 \u0445\u0435\u0448\u0430\u043c\u0438 \u0440\u0430\u0437\u0434\u0430\u0447\u0438"

    invoke-interface {v2, v0}, Lru/stalker/hub/TorrentDownload$Listener;->onStatus(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 408
    const-class v2, Lru/stalker/hub/P2p;

    monitor-enter v2

    .line 409
    :try_start_7
    iput-boolean v1, v9, Lru/stalker/hub/P2p$Entry;->downloading:Z

    .line 411
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 412
    invoke-static/range {p0 .. p0}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-object v3

    :catchall_0
    move-exception v0

    .line 411
    :try_start_8
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    move v7, v10

    goto :goto_8

    :catchall_2
    move-exception v0

    goto :goto_7

    :catchall_3
    move-exception v0

    move-object v9, v6

    :goto_7
    move v7, v1

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object v9, v6

    move v1, v7

    :goto_8
    if-nez v7, :cond_b

    .line 404
    iget-object v2, v9, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v2, :cond_b

    iget-object v2, v9, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v2}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 405
    :try_start_9
    iget-object v2, v9, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v2}, Lorg/libtorrent4j/TorrentHandle;->pause()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    const-wide/16 v2, 0xfa0

    .line 406
    invoke-static {v9, v2, v3}, Lru/stalker/hub/P2p;->saveResume(Lru/stalker/hub/P2p$Entry;J)V

    .line 408
    :cond_b
    const-class v2, Lru/stalker/hub/P2p;

    monitor-enter v2

    .line 409
    :try_start_a
    iput-boolean v1, v9, Lru/stalker/hub/P2p$Entry;->downloading:Z

    if-nez v7, :cond_c

    .line 410
    invoke-static {v9, v10}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    .line 411
    :cond_c
    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 412
    invoke-static/range {p0 .. p0}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    .line 413
    throw v0

    :catchall_5
    move-exception v0

    .line 411
    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw v0

    :catchall_6
    move-exception v0

    move-object v9, v4

    .line 384
    :goto_9
    :try_start_c
    monitor-exit v9
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    throw v0

    :catchall_7
    move-exception v0

    goto :goto_9

    :catchall_8
    move-exception v0

    .line 372
    new-instance v1, Lru/stalker/hub/P2p$Unavailable;

    const-string v2, "\u041e\u0431\u043c\u0435\u043d \u043c\u0435\u0436\u0434\u0443 \u0438\u0433\u0440\u043e\u043a\u0430\u043c\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435"

    invoke-direct {v1, v2, v0}, Lru/stalker/hub/P2p$Unavailable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static dropSeedOnly()V
    .locals 4

    .line 1022
    const-class v0, Lru/stalker/hub/P2p;

    monitor-enter v0

    .line 1023
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/hub/P2p$Entry;

    iget-boolean v3, v2, Lru/stalker/hub/P2p$Entry;->downloading:Z

    if-nez v3, :cond_0

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    goto :goto_0

    .line 1024
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static declared-synchronized ensureSession()V
    .locals 8

    const-string v0, "session started, port "

    const-string v1, "0.0.0.0:"

    const-class v2, Lru/stalker/hub/P2p;

    monitor-enter v2

    .line 677
    :try_start_0
    sget-object v3, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    monitor-exit v2

    return-void

    .line 678
    :cond_0
    :try_start_1
    invoke-static {}, Lru/stalker/hub/P2p;->guardAlertsThread()V

    .line 679
    new-instance v3, Lorg/libtorrent4j/SettingsPack;

    invoke-direct {v3}, Lorg/libtorrent4j/SettingsPack;-><init>()V

    .line 680
    invoke-static {}, Lru/stalker/hub/P2p;->listenPort()I

    move-result v4

    .line 681
    sget-object v5, Lorg/libtorrent4j/swig/settings_pack$string_types;->listen_interfaces:Lorg/libtorrent4j/swig/settings_pack$string_types;

    invoke-virtual {v5}, Lorg/libtorrent4j/swig/settings_pack$string_types;->swigValue()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",[::]:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v5, v1}, Lorg/libtorrent4j/SettingsPack;->setString(ILjava/lang/String;)Lorg/libtorrent4j/SettingsPack;

    .line 682
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$string_types;->user_agent:Lorg/libtorrent4j/swig/settings_pack$string_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$string_types;->swigValue()I

    move-result v1

    const-string v5, "STALKER-Mobile/1.0"

    invoke-virtual {v3, v1, v5}, Lorg/libtorrent4j/SettingsPack;->setString(ILjava/lang/String;)Lorg/libtorrent4j/SettingsPack;

    .line 684
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->out_enc_policy:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    sget-object v5, Lorg/libtorrent4j/swig/settings_pack$enc_policy;->pe_forced:Lorg/libtorrent4j/swig/settings_pack$enc_policy;

    invoke-virtual {v5}, Lorg/libtorrent4j/swig/settings_pack$enc_policy;->swigValue()I

    move-result v5

    invoke-virtual {v3, v1, v5}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 685
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->in_enc_policy:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    sget-object v5, Lorg/libtorrent4j/swig/settings_pack$enc_policy;->pe_forced:Lorg/libtorrent4j/swig/settings_pack$enc_policy;

    invoke-virtual {v5}, Lorg/libtorrent4j/swig/settings_pack$enc_policy;->swigValue()I

    move-result v5

    invoke-virtual {v3, v1, v5}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 686
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->allowed_enc_level:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    sget-object v5, Lorg/libtorrent4j/swig/settings_pack$enc_level;->pe_rc4:Lorg/libtorrent4j/swig/settings_pack$enc_level;

    invoke-virtual {v5}, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue()I

    move-result v5

    invoke-virtual {v3, v1, v5}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 687
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$bool_types;->prefer_rc4:Lorg/libtorrent4j/swig/settings_pack$bool_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$bool_types;->swigValue()I

    move-result v1

    const/4 v5, 0x1

    invoke-virtual {v3, v1, v5}, Lorg/libtorrent4j/SettingsPack;->setBoolean(IZ)Lorg/libtorrent4j/SettingsPack;

    .line 690
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$bool_types;->validate_https_trackers:Lorg/libtorrent4j/swig/settings_pack$bool_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$bool_types;->swigValue()I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5}, Lorg/libtorrent4j/SettingsPack;->setBoolean(IZ)Lorg/libtorrent4j/SettingsPack;

    .line 691
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$bool_types;->enable_dht:Lorg/libtorrent4j/swig/settings_pack$bool_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$bool_types;->swigValue()I

    move-result v1

    sget-object v6, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v6}, Lru/stalker/hub/P2p;->unmetered(Landroid/content/Context;)Z

    move-result v6

    invoke-virtual {v3, v1, v6}, Lorg/libtorrent4j/SettingsPack;->setBoolean(IZ)Lorg/libtorrent4j/SettingsPack;

    .line 692
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$bool_types;->enable_lsd:Lorg/libtorrent4j/swig/settings_pack$bool_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$bool_types;->swigValue()I

    move-result v1

    sget-object v6, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v6}, Lru/stalker/hub/P2p;->unmetered(Landroid/content/Context;)Z

    move-result v6

    invoke-virtual {v3, v1, v6}, Lorg/libtorrent4j/SettingsPack;->setBoolean(IZ)Lorg/libtorrent4j/SettingsPack;

    .line 693
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->active_downloads:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    const/4 v6, 0x2

    invoke-virtual {v3, v1, v6}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 694
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->active_seeds:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    const/16 v7, 0x8

    invoke-virtual {v3, v1, v7}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 695
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->active_limit:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    const/16 v7, 0xa

    invoke-virtual {v3, v1, v7}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    const/16 v1, 0x50

    .line 696
    invoke-virtual {v3, v1}, Lorg/libtorrent4j/SettingsPack;->connectionsLimit(I)Lorg/libtorrent4j/SettingsPack;

    .line 697
    invoke-virtual {v3, v6}, Lorg/libtorrent4j/SettingsPack;->stopTrackerTimeout(I)Lorg/libtorrent4j/SettingsPack;

    const/16 v1, 0x4000

    .line 698
    invoke-virtual {v3, v1}, Lorg/libtorrent4j/SettingsPack;->uploadRateLimit(I)Lorg/libtorrent4j/SettingsPack;

    .line 700
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->urlseed_wait_retry:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    const/16 v6, 0x1e

    invoke-virtual {v3, v1, v6}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 702
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->optimistic_disk_retry:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    const v6, 0x3b9aca00

    invoke-virtual {v3, v1, v6}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 703
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$int_types;->urlseed_max_request_bytes:Lorg/libtorrent4j/swig/settings_pack$int_types;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/settings_pack$int_types;->swigValue()I

    move-result v1

    const/high16 v6, 0x1000000

    invoke-virtual {v3, v1, v6}, Lorg/libtorrent4j/SettingsPack;->setInteger(II)Lorg/libtorrent4j/SettingsPack;

    .line 704
    new-instance v1, Lorg/libtorrent4j/SessionParams;

    invoke-direct {v1, v3}, Lorg/libtorrent4j/SessionParams;-><init>(Lorg/libtorrent4j/SettingsPack;)V

    .line 706
    invoke-virtual {v1}, Lorg/libtorrent4j/SessionParams;->setPosixDiskIO()V

    .line 707
    new-instance v3, Lorg/libtorrent4j/SessionManager;

    invoke-direct {v3, v5}, Lorg/libtorrent4j/SessionManager;-><init>(Z)V

    .line 708
    sget-object v5, Lru/stalker/hub/P2p;->alerts:Lorg/libtorrent4j/AlertListener;

    invoke-virtual {v3, v5}, Lorg/libtorrent4j/SessionManager;->addListener(Lorg/libtorrent4j/AlertListener;)V

    .line 709
    invoke-virtual {v3, v1}, Lorg/libtorrent4j/SessionManager;->start(Lorg/libtorrent4j/SessionParams;)V

    .line 710
    sput-object v3, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    const-wide/16 v5, 0x0

    .line 711
    sput-wide v5, Lru/stalker/hub/P2p;->upCounted:J

    const/4 v1, 0x0

    .line 712
    sput-object v1, Lru/stalker/hub/P2p;->appliedKey:Ljava/lang/String;

    .line 713
    invoke-static {}, Lru/stalker/hub/P2p;->registerNetwork()V

    .line 714
    const-string v1, "StalkerP2p"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 715
    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private static entriesSeedable()I
    .locals 5

    .line 940
    const-class v0, Lru/stalker/hub/P2p;

    monitor-enter v0

    .line 942
    :try_start_0
    sget-object v1, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/P2p$Entry;

    iget-boolean v4, v3, Lru/stalker/hub/P2p$Entry;->downloading:Z

    if-nez v4, :cond_0

    iget-object v3, v3, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 943
    :cond_1
    monitor-exit v0

    return v2

    :catchall_0
    move-exception v1

    .line 944
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static entryOf(Lorg/libtorrent4j/TorrentHandle;)Lru/stalker/hub/P2p$Entry;
    .locals 1

    .line 803
    :try_start_0
    sget-object v0, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/libtorrent4j/TorrentHandle;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object p0

    invoke-virtual {p0}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lru/stalker/hub/P2p$Entry;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static fetch(Ljava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u043a\u043e\u0434\u043e\u043c "

    .line 1244
    invoke-static {p0}, Lru/stalker/hub/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 v1, 0x3a98

    .line 1245
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x4e20

    .line 1246
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1247
    const-string v1, "User-Agent"

    const-string v2, "STALKER-Mobile"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1249
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_2

    .line 1250
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1251
    :try_start_1
    invoke-static {v0, p1}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    .line 1252
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1254
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p1

    :catchall_0
    move-exception p1

    if-eqz v0, :cond_1

    .line 1250
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    .line 1249
    :cond_2
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    .line 1254
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1255
    throw p1
.end method

.method private static fetchCatalogOnce()V
    .locals 3

    .line 1197
    sget-boolean v0, Lru/stalker/hub/P2p;->catalogFetched:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1198
    sput-boolean v0, Lru/stalker/hub/P2p;->catalogFetched:Z

    .line 1199
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/hub/P2p$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lru/stalker/hub/P2p$$ExternalSyntheticLambda1;-><init>()V

    const-string v2, "p2p-catalog"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1209
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static fromMagnet(Ljava/io/File;Ljava/lang/String;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 602
    const-string v0, "btih:([0-9a-fA-F]{40})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 603
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 604
    new-instance v1, Ljava/io/File;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".torrent"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 605
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 606
    :try_start_0
    new-instance v0, Lorg/libtorrent4j/TorrentInfo;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v1, 0x1000000

    invoke-static {v2, v1}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 607
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cached torrent broken: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StalkerP2p"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    :cond_0
    const-string v0, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0440\u0430\u0437\u0434\u0430\u0447\u0438 \u043f\u043e \u043c\u0430\u0433\u043d\u0438\u0442-\u0441\u0441\u044b\u043b\u043a\u0435\u2026"

    invoke-interface {p2, v0}, Lru/stalker/hub/TorrentDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 611
    new-instance p2, Ljava/io/File;

    const-string v0, "magnet"

    invoke-direct {p2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 612
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_3

    if-nez v0, :cond_3

    .line 615
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 616
    invoke-static {}, Lru/stalker/hub/P2p;->session()Lorg/libtorrent4j/SessionManager;

    move-result-object v0

    const/16 v2, 0x1e

    invoke-virtual {v0, p1, v2, p2}, Lorg/libtorrent4j/SessionManager;->fetchMagnet(Ljava/lang/String;ILjava/io/File;)[B

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 615
    :cond_2
    new-instance p0, Ljava/io/InterruptedIOException;

    const-string p1, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {p0, p1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    if-eqz v0, :cond_4

    .line 619
    invoke-static {p0, v0}, Lru/stalker/hub/P2p;->cache(Ljava/io/File;[B)Lorg/libtorrent4j/TorrentInfo;

    move-result-object p0

    return-object p0

    .line 618
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041d\u0435 \u043d\u0430\u0448\u043b\u0438 \u0438\u0441\u0442\u043e\u0447\u043d\u0438\u043a\u043e\u0432 \u0434\u043b\u044f \u043c\u0430\u0433\u043d\u0438\u0442-\u0441\u0441\u044b\u043b\u043a\u0438 \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static gameRunning()Z
    .locals 6

    .line 1164
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 1167
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    .line 1169
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 1170
    iget-object v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    if-eqz v4, :cond_2

    iget-object v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    const-string v5, ":game"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v3, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v4, 0xc8

    if-gt v3, v4, :cond_2

    return v1

    :cond_3
    return v2

    :catch_0
    return v1
.end method

.method static gb(J)Ljava/lang/String;
    .locals 3

    .line 1281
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

.method private static declared-synchronized guardAlertsThread()V
    .locals 3

    const-class v0, Lru/stalker/hub/P2p;

    monitor-enter v0

    .line 725
    :try_start_0
    sget-boolean v1, Lru/stalker/hub/P2p;->alertsGuarded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 726
    :try_start_1
    sput-boolean v1, Lru/stalker/hub/P2p;->alertsGuarded:Z

    .line 727
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    .line 728
    new-instance v2, Lru/stalker/hub/P2p$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lru/stalker/hub/P2p$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 735
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static init(Landroid/app/Application;)V
    .locals 2

    .line 280
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-void

    .line 281
    :cond_0
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    .line 282
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "p2p"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 283
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 284
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lru/stalker/hub/P2p;->worker:Landroid/os/Handler;

    .line 285
    new-instance v0, Lru/stalker/hub/P2p$1;

    invoke-direct {v0}, Lru/stalker/hub/P2p$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method static installedSave(Lru/stalker/hub/P2p$Share;)Ljava/io/File;
    .locals 4

    .line 1029
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/hub/P2p$Share;->prefs:Ljava/lang/String;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "game_dir"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v2

    .line 1031
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1032
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    return-object v2

    .line 1033
    :cond_1
    iget-boolean v0, p0, Lru/stalker/hub/P2p$Share;->rootIsGameDir:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/hub/P2p$Share;->root:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v2

    .line 1034
    :cond_2
    invoke-virtual {p0, v1}, Lru/stalker/hub/P2p$Share;->saveDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1035
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lru/stalker/hub/P2p$Share;->root:Ljava/lang/String;

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    .line 1036
    :cond_3
    iget-object v1, p0, Lru/stalker/hub/P2p$Share;->modVersion:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 1039
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lru/stalker/hub/P2p$Share;->root:Ljava/lang/String;

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lru/stalker/hub/P2p;->modVersion(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1040
    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->modVersion:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return-object v2

    :cond_4
    return-object v0

    :cond_5
    :goto_0
    return-object v2
.end method

.method static jobStart(Ljava/lang/Runnable;)V
    .locals 1

    .line 1114
    sput-object p0, Lru/stalker/hub/P2p;->jobDone:Ljava/lang/Runnable;

    const/4 p0, 0x1

    .line 1115
    sput-boolean p0, Lru/stalker/hub/P2p;->jobActive:Z

    .line 1116
    sget-object p0, Lru/stalker/hub/P2p;->worker:Landroid/os/Handler;

    if-eqz p0, :cond_0

    new-instance v0, Lru/stalker/hub/P2p$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lru/stalker/hub/P2p$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static jobStop()V
    .locals 1

    const/4 v0, 0x0

    .line 1120
    sput-boolean v0, Lru/stalker/hub/P2p;->jobActive:Z

    const/4 v0, 0x0

    .line 1121
    sput-object v0, Lru/stalker/hub/P2p;->jobDone:Ljava/lang/Runnable;

    .line 1122
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$fetchCatalogOnce$2()V
    .locals 3

    .line 1201
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "https://stalker-mobile.ru/files/p2p/catalog.json"

    const/high16 v2, 0x40000

    invoke-static {v1, v2}, Lru/stalker/hub/P2p;->fetch(Ljava/lang/String;I)[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 1202
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1203
    sget-object v1, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v1}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "p2p_catalog"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    .line 1204
    sput-object v0, Lru/stalker/hub/P2p;->shares:Ljava/util/List;

    .line 1205
    sget-object v0, Lru/stalker/hub/P2p;->tiCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1207
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "catalog: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StalkerP2p"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$guardAlertsThread$0(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 729
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SessionManager-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 730
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "libtorrent4j "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StalkerP2p"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 733
    invoke-interface {p0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method static synthetic lambda$jobStart$1()V
    .locals 0

    .line 1116
    invoke-static {}, Lru/stalker/hub/P2p;->onForeground()V

    return-void
.end method

.method private static listenPort()I
    .locals 5

    .line 739
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 740
    const-string v2, "p2p_port"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v3, 0x4e20

    if-lt v1, v3, :cond_1

    const v4, 0xee47

    if-le v1, v4, :cond_0

    goto :goto_0

    :cond_0
    return v1

    .line 742
    :cond_1
    :goto_0
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    const v4, 0x9c40

    invoke-virtual {v1, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v1

    add-int/2addr v1, v3

    .line 743
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1
.end method

.method private static loadTorrent(Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/lang/String;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p2, :cond_0

    .line 528
    const-string p2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 529
    :goto_0
    const-string v0, "https://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/high16 v1, 0x1000000

    if-eqz v0, :cond_1

    .line 530
    const-string p0, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0442\u043e\u0440\u0440\u0435\u043d\u0442 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430\u2026"

    invoke-interface {p3, p0}, Lru/stalker/hub/TorrentDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 531
    invoke-static {p2, v1}, Lru/stalker/hub/P2p;->fetch(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-static {p1, p0}, Lru/stalker/hub/P2p;->cache(Ljava/io/File;[B)Lorg/libtorrent4j/TorrentInfo;

    move-result-object p0

    return-object p0

    .line 533
    :cond_1
    const-string v0, "magnet:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p1, p2, p3, p4}, Lru/stalker/hub/P2p;->fromMagnet(Ljava/io/File;Ljava/lang/String;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object p0

    return-object p0

    :cond_2
    if-eqz p0, :cond_8

    .line 535
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".torrent"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 536
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const-string v2, "StalkerP2p"

    if-eqz p2, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 537
    :try_start_0
    new-instance p2, Lorg/libtorrent4j/TorrentInfo;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3, v1}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p2

    .line 538
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "cached torrent broken: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    :cond_3
    iget-object p2, p0, Lru/stalker/hub/P2p$Share;->asset:Ljava/lang/String;

    if-nez p2, :cond_5

    .line 541
    invoke-static {p0}, Lru/stalker/hub/P2p;->assetTorrent(Lru/stalker/hub/P2p$Share;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object p0

    if-eqz p0, :cond_4

    return-object p0

    .line 543
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041e\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0440\u0430\u0437\u0434\u0430\u0447\u0438 \u043d\u0435 \u043f\u043e\u043b\u0443\u0447\u0435\u043d\u043e \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 545
    :cond_5
    :try_start_1
    sget-object p2, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    iget-object v0, p0, Lru/stalker/hub/P2p$Share;->asset:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 546
    :try_start_2
    new-instance v0, Lorg/libtorrent4j/TorrentInfo;

    invoke-static {p2, v1}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p2, :cond_6

    .line 547
    :try_start_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :cond_6
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p2, :cond_7

    .line 545
    :try_start_4
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_1
    throw v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    move-exception p2

    .line 548
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no torrent in assets: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    sget-object p2, Lru/stalker/hub/P2p;->NS:Lru/stalker/hub/P2p$Share;

    if-ne p0, p2, :cond_8

    const-string p0, "magnet:?xt=urn:btih:09d362155cc8554db920a9c30ee952f0ed85438a&dn=NS_OGSR&xl=33775951872&tr=https%3A%2F%2Fstalker-mobile.ru%2Fannounce&tr=http%3A%2F%2Fretracker.local%2Fannounce&tr=udp%3A%2F%2Ftracker.opentrackr.org%3A1337%2Fannounce&tr=udp%3A%2F%2Fopen.stealth.si%3A80%2Fannounce&tr=udp%3A%2F%2Ftracker.torrent.eu.org%3A451%2Fannounce&tr=udp%3A%2F%2Fexodus.desync.com%3A6969%2Fannounce&tr=udp%3A%2F%2Fexplodie.org%3A6969%2Fannounce&tr=https%3A%2F%2Ftracker.gbitt.info%3A443%2Fannounce"

    invoke-static {p1, p0, p3, p4}, Lru/stalker/hub/P2p;->fromMagnet(Ljava/io/File;Ljava/lang/String;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object p0

    return-object p0

    .line 552
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041d\u0435\u0442 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f \u0440\u0430\u0437\u0434\u0430\u0447\u0438"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static loop(Lru/stalker/hub/P2p$Entry;Lorg/libtorrent4j/TorrentInfo;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;I)V
    .locals 41
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p4

    .line 418
    new-instance v3, Lru/stalker/hub/TorrentDownload$Progress;

    invoke-direct {v3}, Lru/stalker/hub/TorrentDownload$Progress;-><init>()V

    .line 419
    invoke-virtual/range {p1 .. p1}, Lorg/libtorrent4j/TorrentInfo;->name()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->file:Ljava/lang/String;

    .line 420
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v8, -0x1

    move-wide/from16 v20, v4

    move-wide/from16 v24, v20

    move-wide v11, v8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v22, 0x0

    .line 426
    :goto_0
    invoke-virtual/range {p3 .. p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v26

    if-nez v26, :cond_1e

    .line 427
    sget-object v26, Lru/stalker/hub/P2p;->fatal:Ljava/lang/String;

    if-nez v26, :cond_1d

    .line 428
    iget-object v10, v0, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v10, :cond_1c

    .line 429
    invoke-virtual {v10}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v27

    if-eqz v27, :cond_1c

    .line 430
    invoke-virtual {v10}, Lorg/libtorrent4j/TorrentHandle;->status()Lorg/libtorrent4j/TorrentStatus;

    move-result-object v27

    .line 431
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->errorCode()Lorg/libtorrent4j/ErrorCode;

    move-result-object v28

    if-eqz v28, :cond_1

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->errorCode()Lorg/libtorrent4j/ErrorCode;

    move-result-object v28

    invoke-virtual/range {v28 .. v28}, Lorg/libtorrent4j/ErrorCode;->isError()Z

    move-result v28

    if-nez v28, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->errorCode()Lorg/libtorrent4j/ErrorCode;

    move-result-object v1

    invoke-virtual {v1}, Lorg/libtorrent4j/ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    move-wide/from16 v28, v4

    .line 432
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->state()Lorg/libtorrent4j/TorrentStatus$State;

    move-result-object v4

    .line 433
    sget-object v5, Lorg/libtorrent4j/TorrentStatus$State;->CHECKING_FILES:Lorg/libtorrent4j/TorrentStatus$State;

    move/from16 v30, v7

    if-eq v4, v5, :cond_3

    sget-object v5, Lorg/libtorrent4j/TorrentStatus$State;->CHECKING_RESUME_DATA:Lorg/libtorrent4j/TorrentStatus$State;

    if-ne v4, v5, :cond_2

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v5, 0x1

    .line 434
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v31

    .line 435
    iput-boolean v5, v3, Lru/stalker/hub/TorrentDownload$Progress;->checking:Z

    .line 436
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->totalWanted()J

    move-result-wide v33

    cmp-long v33, v33, v16

    if-lez v33, :cond_4

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->totalWanted()J

    move-result-wide v33

    goto :goto_4

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lorg/libtorrent4j/TorrentInfo;->totalSize()J

    move-result-wide v33

    :goto_4
    move-wide/from16 v35, v8

    move-wide/from16 v7, v33

    iput-wide v7, v3, Lru/stalker/hub/TorrentDownload$Progress;->total:J

    if-eqz v5, :cond_5

    .line 437
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->progress()F

    move-result v7

    move-object v8, v10

    iget-wide v9, v3, Lru/stalker/hub/TorrentDownload$Progress;->total:J

    long-to-float v9, v9

    mul-float/2addr v7, v9

    float-to-long v9, v7

    goto :goto_5

    :cond_5
    move-object v8, v10

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->totalWantedDone()J

    move-result-wide v9

    :goto_5
    iput-wide v9, v3, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    .line 438
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->downloadPayloadRate()I

    move-result v7

    int-to-long v9, v7

    iput-wide v9, v3, Lru/stalker/hub/TorrentDownload$Progress;->down:J

    .line 439
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->uploadPayloadRate()I

    move-result v7

    int-to-long v9, v7

    iput-wide v9, v3, Lru/stalker/hub/TorrentDownload$Progress;->up:J

    .line 440
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->numComplete()I

    move-result v7

    iput v7, v3, Lru/stalker/hub/TorrentDownload$Progress;->swarm:I

    sub-long v9, v31, v13

    const-wide/16 v37, 0x7d0

    cmp-long v7, v9, v37

    if-ltz v7, :cond_a

    .line 444
    invoke-virtual {v8}, Lorg/libtorrent4j/TorrentHandle;->peerInfo()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/libtorrent4j/PeerInfo;

    .line 445
    invoke-virtual {v13}, Lorg/libtorrent4j/PeerInfo;->connectionType()Lorg/libtorrent4j/PeerInfo$ConnectionType;

    move-result-object v14

    move/from16 v34, v5

    sget-object v5, Lorg/libtorrent4j/PeerInfo$ConnectionType;->WEB_SEED:Lorg/libtorrent4j/PeerInfo$ConnectionType;

    if-eq v14, v5, :cond_7

    invoke-virtual {v13}, Lorg/libtorrent4j/PeerInfo;->connectionType()Lorg/libtorrent4j/PeerInfo$ConnectionType;

    move-result-object v5

    sget-object v14, Lorg/libtorrent4j/PeerInfo$ConnectionType;->HTTP_SEED:Lorg/libtorrent4j/PeerInfo$ConnectionType;

    if-ne v5, v14, :cond_6

    goto :goto_7

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    :cond_7
    :goto_7
    add-int/lit8 v9, v9, 0x1

    .line 447
    invoke-virtual {v13}, Lorg/libtorrent4j/PeerInfo;->downSpeed()I

    move-result v5

    add-int/2addr v10, v5

    :goto_8
    move/from16 v5, v34

    goto :goto_6

    :cond_8
    move/from16 v34, v5

    .line 452
    iput v8, v3, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    .line 453
    iput v9, v3, Lru/stalker/hub/TorrentDownload$Progress;->web:I

    .line 454
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->numSeeds()I

    move-result v5

    sub-int/2addr v5, v9

    if-lez v5, :cond_9

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->numSeeds()I

    move-result v5

    sub-int/2addr v5, v9

    goto :goto_9

    :cond_9
    const/4 v5, 0x0

    :goto_9
    iput v5, v3, Lru/stalker/hub/TorrentDownload$Progress;->seeds:I

    .line 455
    iget-wide v7, v3, Lru/stalker/hub/TorrentDownload$Progress;->down:J

    long-to-int v5, v7

    sub-int/2addr v5, v10

    const/4 v7, 0x0

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v7, v5

    move-wide/from16 v13, v31

    goto :goto_a

    :cond_a
    move/from16 v34, v5

    move/from16 v7, v30

    .line 457
    :goto_a
    iput-boolean v6, v3, Lru/stalker/hub/TorrentDownload$Progress;->webOn:Z

    .line 458
    invoke-interface {v1, v3}, Lru/stalker/hub/TorrentDownload$Listener;->onProgress(Lru/stalker/hub/TorrentDownload$Progress;)V

    if-eqz v34, :cond_b

    .line 460
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->progress()F

    move-result v5

    const/high16 v10, 0x42c80000    # 100.0f

    mul-float/2addr v5, v10

    float-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v10, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0435\u2026 %d%%"

    invoke-static {v4, v10, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Lru/stalker/hub/TorrentDownload$Listener;->onStatus(Ljava/lang/String;)V

    :goto_b
    move-wide/from16 v8, v35

    const-wide/16 v33, 0x3e8

    goto/16 :goto_12

    .line 461
    :cond_b
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->isFinished()Z

    move-result v5

    if-nez v5, :cond_1b

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->isSeeding()Z

    move-result v5

    if-eqz v5, :cond_c

    goto/16 :goto_14

    :cond_c
    if-nez v15, :cond_e

    .line 464
    sget-object v5, Lorg/libtorrent4j/TorrentStatus$State;->DOWNLOADING:Lorg/libtorrent4j/TorrentStatus$State;

    if-ne v4, v5, :cond_e

    .line 466
    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->totalWanted()J

    move-result-wide v4

    invoke-virtual/range {v27 .. v27}, Lorg/libtorrent4j/TorrentStatus;->totalWantedDone()J

    move-result-wide v37

    sub-long v4, v4, v37

    iget-object v10, v0, Lru/stalker/hub/P2p$Entry;->save:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v37

    const-wide/32 v39, 0x10000000

    add-long v4, v4, v39

    cmp-long v10, v37, v4

    if-ltz v10, :cond_d

    const/4 v15, 0x1

    goto :goto_c

    .line 468
    :cond_d
    new-instance v0, Ljava/io/IOException;

    invoke-static {v4, v5}, Lru/stalker/hub/P2p;->gb(J)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {v37 .. v38}, Lru/stalker/hub/P2p;->gb(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430: \u043d\u0443\u0436\u043d\u043e \u0435\u0449\u0451 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    :goto_c
    if-nez v6, :cond_f

    if-nez v2, :cond_f

    sub-long v4, v31, v28

    const-wide/16 v37, 0x1f40

    cmp-long v4, v4, v37

    if-ltz v4, :cond_f

    const v4, 0x2dc6c0

    if-ge v7, v4, :cond_f

    const/4 v4, 0x1

    .line 473
    invoke-static {v0, v4}, Lru/stalker/hub/P2p;->setWeb(Lru/stalker/hub/P2p$Entry;Z)V

    move v6, v4

    goto :goto_e

    :cond_f
    if-eqz v6, :cond_11

    const v4, 0x6acfc0

    if-lt v7, v4, :cond_11

    cmp-long v4, v18, v16

    if-nez v4, :cond_10

    move-wide/from16 v18, v31

    goto :goto_e

    :cond_10
    sub-long v4, v31, v18

    const-wide/32 v33, 0xafc8

    cmp-long v4, v4, v33

    if-ltz v4, :cond_12

    const/4 v4, 0x0

    .line 479
    invoke-static {v0, v4}, Lru/stalker/hub/P2p;->setWeb(Lru/stalker/hub/P2p$Entry;Z)V

    move v6, v4

    goto :goto_d

    :cond_11
    const/4 v4, 0x0

    :goto_d
    move-wide/from16 v18, v16

    .line 484
    :cond_12
    :goto_e
    iget-wide v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    cmp-long v4, v4, v35

    if-eqz v4, :cond_13

    iget-wide v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    move-wide/from16 v35, v4

    move-wide/from16 v20, v31

    .line 485
    :cond_13
    sget v4, Lru/stalker/hub/P2p;->hashFails:I

    invoke-static {v3, v4}, Lru/stalker/hub/P2p;->sourcesLine(Lru/stalker/hub/TorrentDownload$Progress;I)Ljava/lang/String;

    move-result-object v4

    sub-long v33, v31, v20

    const-wide/32 v37, 0x15f90

    cmp-long v5, v33, v37

    if-ltz v5, :cond_14

    const-string v5, "\n\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441\u0442\u043e\u0438\u0442: \u0443 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0432 \u0441\u0435\u0442\u0438 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0442 \u043d\u0443\u0436\u043d\u044b\u0445 \u0447\u0430\u0441\u0442\u0435\u0439, \u0430 \u043d\u0430\u0448 \u0441\u0435\u0440\u0432\u0435\u0440 \u0437\u0430\u043d\u044f\u0442 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u043c\u0438. \u041e\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u043c \u2014 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441\u0430\u043c\u0430 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430. \u0415\u0441\u043b\u0438 \u0441\u0442\u043e\u0438\u0442 \u0434\u043e\u043b\u044c\u0448\u0435 10\u201315 \u043c\u0438\u043d\u0443\u0442, \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043d\u0430 \u044d\u0442\u043e\u0439 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0435."

    goto :goto_f

    :cond_14
    const-string v5, ""

    :goto_f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Lru/stalker/hub/TorrentDownload$Listener;->onStatus(Ljava/lang/String;)V

    if-lez v2, :cond_19

    sub-long v4, v31, v28

    const-wide/16 v33, 0x2710

    cmp-long v4, v4, v33

    if-ltz v4, :cond_16

    .line 487
    iget v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    if-nez v4, :cond_16

    iget v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->swarm:I

    if-lez v4, :cond_15

    goto :goto_10

    :cond_15
    new-instance v0, Lru/stalker/hub/P2p$GiveUp;

    const-string v1, "\u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0441 \u044d\u0442\u043e\u0439 \u0447\u0430\u0441\u0442\u044c\u044e \u043d\u0435\u0442"

    invoke-direct {v0, v1}, Lru/stalker/hub/P2p$GiveUp;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    :goto_10
    cmp-long v4, v11, v16

    if-gez v4, :cond_17

    .line 488
    iget-wide v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    move-wide v11, v4

    move-wide/from16 v22, v31

    goto/16 :goto_b

    :cond_17
    sub-long v4, v31, v22

    const-wide/16 v33, 0x4e20

    cmp-long v10, v4, v33

    if-ltz v10, :cond_19

    const-wide/16 v33, 0x3e8

    .line 490
    iget-wide v8, v3, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    sub-long/2addr v8, v11

    mul-long v8, v8, v33

    div-long/2addr v8, v4

    int-to-long v4, v2

    cmp-long v4, v8, v4

    if-ltz v4, :cond_18

    .line 493
    iget-wide v4, v3, Lru/stalker/hub/TorrentDownload$Progress;->done:J

    move-wide v11, v4

    move-wide/from16 v22, v31

    goto :goto_11

    .line 491
    :cond_18
    new-instance v0, Lru/stalker/hub/P2p$GiveUp;

    const-wide/16 v1, 0x400

    div-long/2addr v8, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u043e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u041a\u0411/\u0441"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/hub/P2p$GiveUp;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    const-wide/16 v33, 0x3e8

    :goto_11
    move-wide/from16 v8, v35

    :goto_12
    sub-long v4, v31, v24

    const-wide/32 v35, 0xea60

    cmp-long v4, v4, v35

    if-ltz v4, :cond_1a

    move-wide/from16 v4, v16

    .line 499
    invoke-static {v0, v4, v5}, Lru/stalker/hub/P2p;->saveResume(Lru/stalker/hub/P2p$Entry;J)V

    move-wide/from16 v24, v31

    goto :goto_13

    :cond_1a
    move-wide/from16 v4, v16

    .line 501
    :goto_13
    invoke-static/range {v33 .. v34}, Ljava/lang/Thread;->sleep(J)V

    move-wide/from16 v16, v4

    move-wide/from16 v4, v28

    goto/16 :goto_0

    :cond_1b
    :goto_14
    return-void

    .line 429
    :cond_1c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 427
    :cond_1d
    new-instance v0, Ljava/io/IOException;

    sget-object v1, Lru/stalker/hub/P2p;->fatal:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_1e
    new-instance v0, Ljava/io/InterruptedIOException;

    const-string v1, "\u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {v0, v1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static mbps(J)Ljava/lang/String;
    .locals 3

    .line 1285
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide v1, 0x412e848000000000L    # 1000000.0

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

.method private static merged([Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1230
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 1231
    const-string v2, "replace"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 1232
    :cond_0
    array-length v2, p0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez p1, :cond_2

    const/4 p0, 0x0

    goto :goto_2

    .line 1233
    :cond_2
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    :goto_2
    if-eqz p0, :cond_5

    .line 1234
    :goto_3
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v1, p1, :cond_5

    .line 1235
    const-string p1, ""

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1236
    const-string p2, "https://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3

    const-string p2, "http://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3

    const-string p2, "udp://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    :cond_3
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    return-object v0
.end method

.method public static modPart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 349
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const-string v2, "p2p_down"

    invoke-static {v0, v2}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 350
    :cond_0
    invoke-static/range {p0 .. p2}, Lru/stalker/hub/P2p;->modShare(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/hub/P2p$Share;

    move-result-object v3

    if-nez v3, :cond_1

    return v1

    .line 353
    :cond_1
    :try_start_0
    sget-object v2, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {}, Lru/stalker/hub/P2p;->stateDir()Ljava/io/File;

    move-result-object v5

    const-string v6, ""

    const/4 v7, 0x0

    const v10, 0x1e8480

    move-object v4, p3

    move-object v8, p4

    move-object/from16 v9, p5

    invoke-static/range {v2 .. v10}, Lru/stalker/hub/P2p;->download(Landroid/content/Context;Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;I)Lorg/libtorrent4j/TorrentInfo;
    :try_end_0
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 358
    iget-object p1, v3, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "mod "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " via players: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StalkerP2p"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lru/stalker/hub/P2p;->stateDir()Ljava/io/File;

    move-result-object p1

    iget-object p2, v3, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".resume"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return v1

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 356
    throw p0

    :cond_2
    :goto_0
    return v1
.end method

.method static modShare(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/hub/P2p$Share;
    .locals 2

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mod:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 231
    invoke-static {}, Lru/stalker/hub/P2p;->shares()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/hub/P2p$Share;

    iget-object v1, v0, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lru/stalker/hub/P2p$Share;->modVersion:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static modVersion(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 1047
    const-string v0, "?"

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, ".mod.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1048
    :try_start_1
    new-instance p0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const/high16 v3, 0x100000

    invoke-static {v1, v3}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1049
    const-string v2, "complete"

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "version"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 1050
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1047
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v0

    :catch_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static on(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 103
    invoke-static {p0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 104
    const-string v0, "p2p_mobile"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x1

    .line 105
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static onForeground()V
    .locals 1

    .line 311
    invoke-static {}, Lru/stalker/hub/P2p;->fetchCatalogOnce()V

    .line 312
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/hub/P2pJob;->schedule(Landroid/content/Context;)V

    .line 313
    sget-object v0, Lru/stalker/hub/P2p;->policy:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1289
    rem-int/lit8 v0, p0, 0xa

    rem-int/lit8 p0, p0, 0x64

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq p0, v1, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x2

    if-lt v0, p1, :cond_2

    const/4 p1, 0x4

    if-gt v0, p1, :cond_2

    const/16 p1, 0xc

    if-lt p0, p1, :cond_1

    const/16 p1, 0xe

    if-le p0, p1, :cond_2

    :cond_1
    return-object p2

    :cond_2
    return-object p3
.end method

.method static poke(Landroid/content/Context;)V
    .locals 1

    .line 307
    sget-object p0, Lru/stalker/hub/P2p;->worker:Landroid/os/Handler;

    if-eqz p0, :cond_0

    sget-object v0, Lru/stalker/hub/P2p;->policy:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lru/stalker/hub/P2p;->worker:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 126
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static readAll(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1260
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 1261
    new-array v1, v1, [B

    .line 1263
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    .line 1264
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 1265
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-gt v2, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u0424\u0430\u0439\u043b \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1267
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    .line 1268
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_3

    .line 1259
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p1
.end method

.method private static readAssetTorrent(Lru/stalker/hub/P2p$Share;)Lorg/libtorrent4j/TorrentInfo;
    .locals 9

    .line 569
    iget-object v0, p0, Lru/stalker/hub/P2p$Share;->asset:Ljava/lang/String;

    const-string v1, ".torrent"

    const/high16 v2, 0x1000000

    const/4 v3, 0x0

    if-nez v0, :cond_3

    .line 570
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lru/stalker/hub/P2p;->stateDir()Ljava/io/File;

    move-result-object v4

    iget-object v5, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 572
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_2

    .line 573
    sget-object v1, Lru/stalker/hub/P2p;->fetchRetryAt:Ljava/util/Map;

    iget-object v4, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v4, :cond_0

    .line 574
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v4, v5, v7

    if-gez v4, :cond_0

    return-object v3

    .line 575
    :cond_0
    iget-object v4, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0x1b7740

    add-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    iget-object v1, p0, Lru/stalker/hub/P2p$Share;->url:Ljava/lang/String;

    invoke-static {v1, v2}, Lru/stalker/hub/P2p;->fetch(Ljava/lang/String;I)[B

    move-result-object v1

    .line 577
    new-instance v2, Lorg/libtorrent4j/TorrentInfo;

    invoke-direct {v2, v1}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V

    .line 578
    invoke-virtual {v2}, Lorg/libtorrent4j/TorrentInfo;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v4

    invoke-virtual {v4}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    return-object v3

    .line 579
    :cond_1
    invoke-static {}, Lru/stalker/hub/P2p;->stateDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 580
    invoke-static {v0, v1}, Lru/stalker/hub/P2p;->writeAtomic(Ljava/io/File;[B)V

    return-object v2

    .line 583
    :cond_2
    new-instance v1, Lorg/libtorrent4j/TorrentInfo;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v4, v2}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 585
    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "catalog torrent "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "StalkerP2p"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 589
    :cond_3
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lru/stalker/hub/P2p;->stateDir()Ljava/io/File;

    move-result-object v4

    iget-object v5, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 591
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Lorg/libtorrent4j/TorrentInfo;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v4, v2}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v1

    .line 594
    :catch_1
    :cond_4
    :try_start_2
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->asset:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 595
    :try_start_3
    new-instance v0, Lorg/libtorrent4j/TorrentInfo;

    invoke-static {p0, v2}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/TorrentInfo;-><init>([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p0, :cond_5

    .line 596
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :cond_5
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_6

    .line 594
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_0
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    return-object v3
.end method

.method static ready()Z
    .locals 1

    .line 302
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static registerNetwork()V
    .locals 2

    .line 1176
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_1

    .line 1177
    sget-object v1, Lru/stalker/hub/P2p;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1178
    :cond_0
    new-instance v1, Lru/stalker/hub/P2p$4;

    invoke-direct {v1}, Lru/stalker/hub/P2p$4;-><init>()V

    sput-object v1, Lru/stalker/hub/P2p;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1182
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x0

    sput-object v0, Lru/stalker/hub/P2p;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    :cond_1
    :goto_0
    return-void
.end method

.method private static removeEntry(Lru/stalker/hub/P2p$Entry;Z)V
    .locals 5

    .line 840
    sget-object p1, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    iget-object v0, p0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object v0, v0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 841
    iget-object p1, p0, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    const/4 v0, 0x0

    .line 842
    iput-object v0, p0, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    .line 843
    sget-object p0, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 846
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 847
    invoke-virtual {p1}, Lorg/libtorrent4j/TorrentHandle;->infoHash()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v0

    .line 848
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/SessionManager;->remove(Lorg/libtorrent4j/TorrentHandle;)V

    .line 849
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x1388

    add-long/2addr v1, v3

    .line 850
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-gez p1, :cond_2

    .line 851
    invoke-virtual {p0, v0}, Lorg/libtorrent4j/SessionManager;->find(Lorg/libtorrent4j/Sha1Hash;)Lorg/libtorrent4j/TorrentHandle;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 852
    invoke-virtual {p1}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const-wide/16 v3, 0x32

    .line 853
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 857
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "remove: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StalkerP2p"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :catch_1
    :cond_2
    :goto_1
    return-void
.end method

.method private static saveResume(Lru/stalker/hub/P2p$Entry;J)V
    .locals 7

    .line 819
    iget-object v0, p0, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v0, :cond_5

    .line 820
    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-boolean v1, p0, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    if-eqz v1, :cond_0

    goto :goto_3

    .line 821
    :cond_0
    iget-object p0, p0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    .line 823
    sget-object v1, Lru/stalker/hub/P2p;->resumeLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lru/stalker/hub/P2p;->resumeSaves:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 824
    sget-object v3, Lorg/libtorrent4j/TorrentHandle;->SAVE_INFO_DICT:Lorg/libtorrent4j/swig/resume_data_flags_t;

    invoke-virtual {v0, v3}, Lorg/libtorrent4j/TorrentHandle;->saveResumeData(Lorg/libtorrent4j/swig/resume_data_flags_t;)V

    const-wide/16 v3, 0x0

    cmp-long v0, p1, v3

    if-gtz v0, :cond_2

    goto :goto_3

    .line 826
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    add-long/2addr v5, p1

    .line 827
    monitor-enter v1

    .line 829
    :goto_1
    :try_start_1
    sget-object p1, Lru/stalker/hub/P2p;->resumeSaves:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_3

    .line 830
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq p1, v2, :cond_3

    goto :goto_2

    .line 831
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long p1, v5, p1

    cmp-long v0, p1, v3

    if-gtz v0, :cond_4

    goto :goto_2

    .line 833
    :cond_4
    :try_start_2
    sget-object v0, Lru/stalker/hub/P2p;->resumeLock:Ljava/lang/Object;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 835
    :catch_0
    :goto_2
    :try_start_3
    monitor-exit v1

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 823
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    :cond_5
    :goto_3
    return-void
.end method

.method private static seedInstalled()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 949
    invoke-static {}, Lru/stalker/hub/P2p;->shares()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lru/stalker/hub/P2p$Share;

    .line 950
    const-class v3, Lru/stalker/hub/P2p;

    monitor-enter v3

    .line 951
    :try_start_0
    sget-object v0, Lru/stalker/hub/P2p;->entries:Ljava/util/Map;

    iget-object v4, v2, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/hub/P2p$Entry;

    .line 952
    sget-object v5, Lru/stalker/hub/P2p;->broken:Ljava/util/Set;

    iget-object v6, v2, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-eqz v4, :cond_1

    .line 953
    iget-boolean v0, v4, Lru/stalker/hub/P2p$Entry;->downloading:Z

    if-nez v0, :cond_1

    invoke-static {v4, v6}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    .line 954
    :cond_1
    monitor-exit v3

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    .line 956
    monitor-exit v3

    goto :goto_0

    .line 957
    :cond_3
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 958
    invoke-static {v2}, Lru/stalker/hub/P2p;->installedSave(Lru/stalker/hub/P2p$Share;)Ljava/io/File;

    move-result-object v8

    if-nez v8, :cond_4

    goto :goto_0

    .line 960
    :cond_4
    invoke-static {v2}, Lru/stalker/hub/P2p;->assetTorrent(Lru/stalker/hub/P2p$Share;)Lorg/libtorrent4j/TorrentInfo;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 961
    invoke-static {v7, v8}, Lru/stalker/hub/P2p;->complete(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_0

    .line 963
    :cond_5
    invoke-static {v7, v8}, Lru/stalker/hub/P2p;->signature(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v4}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    iget-object v5, v2, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "p2p_bad_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v9, ""

    invoke-interface {v4, v5, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_0

    .line 964
    :cond_6
    new-instance v3, Lru/stalker/hub/P2p$Entry;

    invoke-static {}, Lru/stalker/hub/P2p;->stateDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v2, v8, v4}, Lru/stalker/hub/P2p$Entry;-><init>(Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;)V

    .line 965
    iput-boolean v6, v3, Lru/stalker/hub/P2p$Entry;->seedOnly:Z

    .line 970
    sget-object v4, Lorg/libtorrent4j/TorrentFlags;->SEED_MODE:Lorg/libtorrent4j/swig/torrent_flags_t;

    sget-object v5, Lorg/libtorrent4j/TorrentFlags;->UPLOAD_MODE:Lorg/libtorrent4j/swig/torrent_flags_t;

    invoke-virtual {v4, v5}, Lorg/libtorrent4j/swig/torrent_flags_t;->or_(Lorg/libtorrent4j/swig/torrent_flags_t;)Lorg/libtorrent4j/swig/torrent_flags_t;

    move-result-object v11

    .line 971
    const-class v4, Lru/stalker/hub/P2p;

    monitor-enter v4

    .line 972
    :try_start_1
    invoke-static {}, Lru/stalker/hub/P2p;->ensureSession()V

    .line 973
    iget-object v5, v2, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    monitor-exit v4

    goto/16 :goto_0

    .line 974
    :cond_7
    iget-object v5, v2, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 975
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    .line 977
    :try_start_2
    invoke-static/range {v7 .. v12}, Lru/stalker/hub/P2p;->add(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;Ljava/io/File;[Lorg/libtorrent4j/Priority;Lorg/libtorrent4j/swig/torrent_flags_t;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentHandle;

    move-result-object v0

    iput-object v0, v3, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    .line 978
    iget-object v0, v3, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    sget-object v4, Lorg/libtorrent4j/TorrentFlags;->AUTO_MANAGED:Lorg/libtorrent4j/swig/torrent_flags_t;

    invoke-virtual {v0, v4}, Lorg/libtorrent4j/TorrentHandle;->unsetFlags(Lorg/libtorrent4j/swig/torrent_flags_t;)V

    .line 979
    invoke-static {v3, v7, v6}, Lru/stalker/hub/P2p;->setupSources(Lru/stalker/hub/P2p$Entry;Lorg/libtorrent4j/TorrentInfo;Z)V

    .line 980
    iget-object v0, v3, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentHandle;->resume()V

    .line 981
    const-string v0, "StalkerP2p"

    iget-object v4, v2, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "seeding "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " from "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 983
    const-string v4, "StalkerP2p"

    iget-object v2, v2, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "seed "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 984
    const-class v2, Lru/stalker/hub/P2p;

    monitor-enter v2

    :try_start_3
    invoke-static {v3, v6}, Lru/stalker/hub/P2p;->removeEntry(Lru/stalker/hub/P2p$Entry;Z)V

    monitor-exit v2

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 975
    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    .line 957
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    :cond_8
    return-void
.end method

.method static declared-synchronized session()Lorg/libtorrent4j/SessionManager;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lru/stalker/hub/P2p;

    monitor-enter v0

    .line 672
    :try_start_0
    invoke-static {}, Lru/stalker/hub/P2p;->ensureSession()V

    .line 673
    sget-object v1, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static set(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    .line 109
    invoke-static {p0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 110
    invoke-static {p0}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    .line 111
    const-string p2, "p2p_bg"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "p2p_seed"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "p2p_mobile"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-static {p0}, Lru/stalker/hub/P2pJob;->schedule(Landroid/content/Context;)V

    return-void
.end method

.method public static setUpIndex(Landroid/content/Context;I)V
    .locals 2

    .line 120
    invoke-static {p0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "p2p_up"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x0

    .line 121
    sput-object p1, Lru/stalker/hub/P2p;->appliedKey:Ljava/lang/String;

    .line 122
    invoke-static {p0}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void
.end method

.method private static setWeb(Lru/stalker/hub/P2p$Entry;Z)V
    .locals 5

    .line 659
    iget-object v0, p0, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    if-eqz v0, :cond_5

    .line 660
    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentHandle;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 661
    :cond_0
    invoke-virtual {v0}, Lorg/libtorrent4j/TorrentHandle;->urlSeeds()Ljava/util/List;

    move-result-object v1

    .line 662
    iget-object v2, p0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    invoke-static {v2}, Lru/stalker/hub/P2p;->webSeeds(Lru/stalker/hub/P2p$Share;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 663
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v0, v3}, Lorg/libtorrent4j/TorrentHandle;->addUrlSeed(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    if-nez p1, :cond_1

    .line 664
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v0, v3}, Lorg/libtorrent4j/TorrentHandle;->removeUrlSeed(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 666
    const-string p1, "on"

    goto :goto_1

    :cond_4
    const-string p1, "off"

    :goto_1
    iget-object p0, p0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    iget-object p0, p0, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "web seeds "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StalkerP2p"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    return-void
.end method

.method private static setupSources(Lru/stalker/hub/P2p$Entry;Lorg/libtorrent4j/TorrentInfo;Z)V
    .locals 2

    .line 650
    iget-object p1, p0, Lru/stalker/hub/P2p$Entry;->th:Lorg/libtorrent4j/TorrentHandle;

    .line 651
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 652
    invoke-virtual {p1}, Lorg/libtorrent4j/TorrentHandle;->trackers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/AnnounceEntry;

    invoke-virtual {v1}, Lorg/libtorrent4j/AnnounceEntry;->url()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 653
    :cond_0
    iget-object p0, p0, Lru/stalker/hub/P2p$Entry;->share:Lru/stalker/hub/P2p$Share;

    invoke-static {p0}, Lru/stalker/hub/P2p;->trackers(Lru/stalker/hub/P2p$Share;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lorg/libtorrent4j/AnnounceEntry;

    invoke-direct {v1, v0}, Lorg/libtorrent4j/AnnounceEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lorg/libtorrent4j/TorrentHandle;->addTracker(Lorg/libtorrent4j/AnnounceEntry;)V

    goto :goto_1

    .line 655
    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/libtorrent4j/TorrentHandle;->urlSeeds()Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lorg/libtorrent4j/TorrentHandle;->removeUrlSeed(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public static share(Ljava/lang/String;)Lru/stalker/hub/P2p$Share;
    .locals 3

    .line 225
    invoke-static {}, Lru/stalker/hub/P2p;->shares()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/hub/P2p$Share;

    iget-object v2, v1, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static shares()Ljava/util/List;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/hub/P2p$Share;",
            ">;"
        }
    .end annotation

    .line 171
    const-string v1, "version"

    const-string v2, "\u00bb"

    const-string v3, "\u00ab"

    const-string v4, "title"

    const-string v5, ":"

    const-string v6, "mod:"

    const-string v7, "part"

    const-string v8, "hash"

    const-string v9, ""

    const-string v10, "game"

    const-string v11, "mods"

    const-string v12, "StalkerP2p"

    const-string v13, "dir"

    const-string v14, "mod"

    sget-object v0, Lru/stalker/hub/P2p;->shares:Ljava/util/List;

    if-eqz v0, :cond_0

    return-object v0

    .line 173
    :cond_0
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 174
    sget-object v0, Lru/stalker/hub/P2p;->ANOMALY:Lru/stalker/hub/P2p$Share;

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    sget-object v0, Lru/stalker/hub/P2p;->NS:Lru/stalker/hub/P2p$Share;

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    if-eqz v0, :cond_d

    move-object/from16 v16, v9

    .line 177
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v9, "p2p/mods/index.json"

    invoke-virtual {v0, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 178
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object/from16 v17, v12

    :try_start_2
    new-instance v12, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object/from16 v18, v15

    const/high16 v15, 0x100000

    :try_start_3
    invoke-static {v9, v15}, Lru/stalker/hub/P2p;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v19, v9

    :try_start_4
    const-string v9, "UTF-8"

    invoke-direct {v12, v15, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v9, 0x0

    .line 179
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v9, v12, :cond_2

    .line 180
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 181
    sget-object v15, Lru/stalker/hub/P2p;->GAME_PREFS:Ljava/util/Map;

    move-object/from16 v20, v0

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Ljava/lang/String;

    if-nez v24, :cond_1

    move/from16 v30, v9

    move-object/from16 v9, v18

    goto :goto_1

    .line 183
    :cond_1
    new-instance v21, Lru/stalker/hub/P2p$Share;

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 v30, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 184
    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-string v0, "file"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "p2p/mods/"

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    const/4 v9, 0x0

    new-array v0, v9, [Ljava/lang/String;

    const/16 v28, 0x0

    move-object/from16 v29, v0

    invoke-direct/range {v21 .. v29}, Lru/stalker/hub/P2p$Share;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    move-object/from16 v0, v21

    .line 185
    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/hub/P2p$Share;->modVersion:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object/from16 v9, v18

    .line 186
    :try_start_5
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_1
    add-int/lit8 v0, v30, 0x1

    move-object/from16 v18, v9

    move v9, v0

    move-object/from16 v0, v20

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_2
    move-object/from16 v9, v18

    if-eqz v19, :cond_3

    .line 188
    :try_start_6
    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :cond_3
    move-object/from16 v12, v17

    goto :goto_7

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object/from16 v19, v9

    :goto_2
    move-object/from16 v9, v18

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object/from16 v19, v9

    goto :goto_3

    :catchall_4
    move-exception v0

    move-object/from16 v19, v9

    move-object/from16 v17, v12

    :goto_3
    move-object v9, v15

    :goto_4
    move-object v12, v0

    if-eqz v19, :cond_4

    .line 177
    :try_start_7
    invoke-virtual/range {v19 .. v19}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    :try_start_8
    invoke-virtual {v12, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_5
    throw v12
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v17, v12

    move-object v9, v15

    .line 189
    :goto_6
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "mods index: "

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v12, v17

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    :goto_7
    :try_start_9
    new-instance v0, Lorg/json/JSONObject;

    sget-object v15, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-static {v15}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v15
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    move-object/from16 v17, v12

    :try_start_a
    const-string v12, "p2p_catalog"
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    move-object/from16 v18, v9

    :try_start_b
    const-string v9, "{}"

    invoke-interface {v15, v12, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v9, 0x0

    :goto_8
    if-eqz v0, :cond_c

    .line 194
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v9, v11, :cond_c

    .line 195
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 196
    sget-object v12, Lru/stalker/hub/P2p;->GAME_PREFS:Ljava/util/Map;

    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v12, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v22, v12

    check-cast v22, Ljava/lang/String;

    const-string v12, "url"

    move-object/from16 v15, v16

    invoke-virtual {v11, v12, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v16, v0

    invoke-virtual {v11, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v22, :cond_a

    move-object/from16 v28, v8

    .line 197
    const-string v8, "https://stalker-mobile.ru/files/p2p/"

    invoke-virtual {v12, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    const-string v8, "[0-9a-f]{40}"

    invoke-virtual {v0, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    goto/16 :goto_b

    .line 198
    :cond_5
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move/from16 v29, v9

    const-string v9, "[a-z0-9_]+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    :goto_9
    goto/16 :goto_c

    .line 200
    :cond_6
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    :goto_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v8

    move-object/from16 v8, v19

    check-cast v8, Lru/stalker/hub/P2p$Share;

    iget-object v8, v8, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    const/4 v8, 0x1

    move v9, v8

    :cond_7
    move-object/from16 v8, v20

    goto :goto_a

    :cond_8
    if-eqz v9, :cond_9

    goto :goto_9

    .line 202
    :cond_9
    new-instance v19, Lru/stalker/hub/P2p$Share;

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v23, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    .line 203
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/4 v9, 0x0

    new-array v0, v9, [Ljava/lang/String;

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v27, v0

    invoke-direct/range {v19 .. v27}, Lru/stalker/hub/P2p$Share;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    move-object/from16 v0, v19

    .line 204
    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/hub/P2p$Share;->modVersion:Ljava/lang/String;

    .line 205
    iput-object v12, v0, Lru/stalker/hub/P2p$Share;->url:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    move-object/from16 v8, v18

    .line 206
    :try_start_c
    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    goto :goto_d

    :catch_2
    move-exception v0

    goto :goto_e

    :cond_a
    move-object/from16 v28, v8

    :cond_b
    :goto_b
    move/from16 v29, v9

    :goto_c
    move-object/from16 v8, v18

    const/4 v9, 0x0

    :goto_d
    add-int/lit8 v0, v29, 0x1

    move v9, v0

    move-object/from16 v18, v8

    move-object/from16 v0, v16

    move-object/from16 v8, v28

    move-object/from16 v16, v15

    goto/16 :goto_8

    :cond_c
    move-object/from16 v8, v18

    goto :goto_f

    :catch_3
    move-exception v0

    move-object/from16 v8, v18

    goto :goto_e

    :catch_4
    move-exception v0

    move-object v8, v9

    goto :goto_e

    :catch_5
    move-exception v0

    move-object v8, v9

    move-object/from16 v17, v12

    .line 209
    :goto_e
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "catalog mods: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v12, v17

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    :goto_f
    sput-object v8, Lru/stalker/hub/P2p;->shares:Ljava/util/List;

    goto :goto_10

    :cond_d
    move-object v8, v15

    :goto_10
    return-object v8
.end method

.method static signature(Lorg/libtorrent4j/TorrentInfo;Ljava/io/File;)Ljava/lang/String;
    .locals 8

    .line 991
    invoke-virtual {p0}, Lorg/libtorrent4j/TorrentInfo;->files()Lorg/libtorrent4j/FileStorage;

    move-result-object p0

    const-wide/16 v0, 0x11

    const/4 v2, 0x0

    .line 993
    :goto_0
    invoke-virtual {p0}, Lorg/libtorrent4j/FileStorage;->numFiles()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 994
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0, v2}, Lorg/libtorrent4j/FileStorage;->filePath(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-wide/16 v4, 0x1f

    mul-long/2addr v0, v4

    .line 995
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v0, v6

    mul-long/2addr v0, v4

    .line 996
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 998
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static sourcesLine(Lru/stalker/hub/TorrentDownload$Progress;I)Ljava/lang/String;
    .locals 4

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 514
    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    if-nez v1, :cond_1

    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->web:I

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->webOn:Z

    if-eqz v1, :cond_0

    const-string v1, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0441\u044c \u043a \u0441\u0435\u0440\u0432\u0435\u0440\u0443 \u0438 \u0438\u0449\u0443 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u2026"

    goto :goto_0

    :cond_0
    const-string v1, "\u0418\u0449\u0443 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 515
    :cond_1
    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    if-nez v1, :cond_2

    const-string v1, "\u041a\u0430\u0447\u0430\u044e \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u2014 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0440\u044f\u0434\u043e\u043c \u043f\u043e\u043a\u0430 \u043d\u0435\u0442"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 517
    :cond_2
    const-string v1, "\u041a\u0430\u0447\u0430\u044e \u043e\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->peers:I

    const-string v2, "\u0438\u0433\u0440\u043e\u043a\u0430"

    const-string v3, "\u0438\u0433\u0440\u043e\u043a\u043e\u0432"

    invoke-static {v1, v2, v3, v3}, Lru/stalker/hub/P2p;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->web:I

    if-lez v1, :cond_3

    const-string v1, " \u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 520
    :cond_3
    :goto_1
    iget v1, p0, Lru/stalker/hub/TorrentDownload$Progress;->swarm:I

    if-lez v1, :cond_4

    const-string v1, "  \u00b7  \u0432\u0441\u0435\u0433\u043e \u0440\u0430\u0437\u0434\u0430\u044e\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lru/stalker/hub/TorrentDownload$Progress;->swarm:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_4
    if-lez p1, :cond_5

    .line 521
    const-string p0, "  \u00b7  \u043e\u0442\u0431\u0440\u0430\u043a\u043e\u0432\u0430\u043d\u043e \u043a\u0443\u0441\u043a\u043e\u0432: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 522
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stateDir()Ljava/io/File;
    .locals 3

    .line 1068
    new-instance v0, Ljava/io/File;

    sget-object v1, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "p2p"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static statusLine(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 1087
    const-string v0, "p2p_seed"

    invoke-static {p0, v0}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "\u0420\u0430\u0437\u0434\u0430\u0447\u0430 \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0430. \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0438 \u0431\u0435\u0437 \u043d\u0435\u0451."

    return-object p0

    .line 1089
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1090
    sget-object v1, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-static {}, Lru/stalker/hub/P2p;->shares()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/P2p$Share;

    invoke-static {v3}, Lru/stalker/hub/P2p;->installedSave(Lru/stalker/hub/P2p$Share;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, v3, Lru/stalker/hub/P2p$Share;->title:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_1

    .line 1091
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1092
    :cond_2
    iget-object v2, v3, Lru/stalker/hub/P2p$Share;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    goto :goto_0

    .line 1095
    :cond_3
    sget-object v1, Lru/stalker/hub/P2p;->lastSeedTitles:Ljava/lang/String;

    .line 1096
    sget-object v3, Lru/stalker/hub/P2p;->sm:Lorg/libtorrent4j/SessionManager;

    if-eqz v3, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 1097
    sget-wide v2, Lru/stalker/hub/P2p;->lastUpRate:J

    const-wide/32 v4, 0xc350

    cmp-long p0, v2, v4

    if-ltz p0, :cond_4

    .line 1098
    invoke-static {v2, v3}, Lru/stalker/hub/P2p;->mbps(J)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u041c\u0411/\u0441"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_4
    const-string p0, "  \u00b7  \u0436\u0434\u0451\u043c, \u043a\u043e\u043c\u0443 \u043e\u0442\u0434\u0430\u0442\u044c"

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0420\u0430\u0437\u0434\u0430\u0451\u0442\u0435: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    if-nez v2, :cond_6

    .line 1100
    const-string p0, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u043f\u043e\u043a\u0430 \u043d\u0435\u0447\u0435\u0433\u043e: \u043e\u0431\u043c\u0435\u043d \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0434\u043b\u044f Anomaly, \u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u043e\u0439 \u0441\u043e\u043b\u044f\u043d\u043a\u0438\u00bb \u0438 \u043c\u043e\u0434\u043e\u0432 \u0441 \u0441\u0430\u0439\u0442\u0430."

    return-object p0

    .line 1101
    :cond_6
    invoke-static {p0}, Lru/stalker/hub/P2p;->unmetered(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "p2p_mobile"

    invoke-static {p0, v1}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0420\u0430\u0437\u0434\u0430\u0447\u0430 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0441\u044f \u043f\u043e Wi-Fi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1102
    :cond_7
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e \u043a \u0440\u0430\u0437\u0434\u0430\u0447\u0435: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static totalLine(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 1107
    invoke-static {p0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "p2p_up_total"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/32 v2, 0x2faf080

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    .line 1108
    const-string p0, ""

    return-object p0

    :cond_0
    invoke-static {v0, v1}, Lru/stalker/hub/P2p;->gb(J)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412\u044b \u0443\u0436\u0435 \u043e\u0442\u0434\u0430\u043b\u0438 \u0434\u0440\u0443\u0433\u0438\u043c \u0438\u0433\u0440\u043e\u043a\u0430\u043c "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411 \u2014 \u0441\u043f\u0430\u0441\u0438\u0431\u043e!"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static trackers(Lru/stalker/hub/P2p$Share;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/hub/P2p$Share;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1226
    sget-object v0, Lru/stalker/hub/P2p;->TRACKERS:[Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/hub/P2p;->catalogFor(Lru/stalker/hub/P2p$Share;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "trackers"

    invoke-static {v0, p0, v1}, Lru/stalker/hub/P2p;->merged([Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static unmetered(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 1140
    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_0

    return v0

    .line 1142
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 1143
    :cond_1
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_3

    .line 1144
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    .line 1145
    :cond_2
    invoke-virtual {v1, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-nez p0, :cond_3

    const/16 p0, 0xb

    invoke-virtual {v1, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_3

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_3
    :goto_1
    return v0
.end method

.method private static unregisterNetwork()V
    .locals 2

    .line 1186
    sget-object v0, Lru/stalker/hub/P2p;->app:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_0

    .line 1187
    sget-object v1, Lru/stalker/hub/P2p;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 1188
    sput-object v0, Lru/stalker/hub/P2p;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    return-void
.end method

.method public static upIndex(Landroid/content/Context;)I
    .locals 2

    .line 115
    invoke-static {p0}, Lru/stalker/hub/P2p;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "p2p_up"

    const/4 v1, 0x2

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_0

    .line 116
    sget-object v0, Lru/stalker/hub/P2p;->UP_KB:[I

    array-length v0, v0

    if-ge p0, v0, :cond_0

    return p0

    :cond_0
    return v1
.end method

.method static webSeeds(Lru/stalker/hub/P2p$Share;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/hub/P2p$Share;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1222
    iget-object v0, p0, Lru/stalker/hub/P2p$Share;->web:[Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/hub/P2p;->catalogFor(Lru/stalker/hub/P2p$Share;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "web"

    invoke-static {v0, p0, v1}, Lru/stalker/hub/P2p;->merged([Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static writeAtomic(Ljava/io/File;[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1272
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".tmp"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1273
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1274
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1275
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1276
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 1277
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p0

    .line 1273
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method
