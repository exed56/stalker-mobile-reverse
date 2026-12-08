.class final Lru/stalker/cop/CloudSaves;
.super Ljava/lang/Object;
.source "CloudSaves.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/CloudSaves$Dialogs;,
        Lru/stalker/cop/CloudSaves$Slot;,
        Lru/stalker/cop/CloudSaves$Local;,
        Lru/stalker/cop/CloudSaves$Cloud;,
        Lru/stalker/cop/CloudSaves$Remote;,
        Lru/stalker/cop/CloudSaves$Tile;
    }
.end annotation


# static fields
.field private static final ASK_GAP_MS:J = 0x2932e00L

.field private static final CP1251:Ljava/nio/charset/Charset;

.field private static final FRESH_MS:J = 0x1388L

.field private static final GAME_OPEN:I = -0x3

.field private static final HEX:[C

.field static final KEEP:I = 0x2

.field private static final MAX_SAVE:J = 0x1000000L

.field private static final MAX_THUMB:J = 0x200000L

.field private static final METERED_LIMIT:J = 0x1900000L

.field private static final NAME:Ljava/util/regex/Pattern;

.field private static final NO_GAME:I = -0x6

.field private static final NO_NET:I = -0x1

.field private static final NO_PROFILE:I = -0x2

.field private static final NO_PROFILE_TEXT:Ljava/lang/String; = "\u0417\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb, \u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

.field private static final OFF:I = -0x5

.field private static final POKE_GAP_MS:J = 0x4e20L

.field private static final PREFS:Ljava/lang/String; = "cloud_saves"

.field private static final SAME_MS:J = 0x7d0L

.field private static final TITLE:Ljava/lang/String; = "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

.field private static final WAIT_CHOICE:I = -0x4

.field private static act:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static app:Landroid/content/Context;

.field private static final asked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static dialogs:Lru/stalker/cop/CloudSaves$Dialogs;

.field private static gameAlive:Ljava/util/function/BooleanSupplier;

.field private static volatile gameDir:Ljava/io/File;

.field private static final io:Ljava/util/concurrent/ExecutorService;

.field private static lastPoke:Ljava/lang/String;

.field private static lastPokeAt:J

.field private static final main:Landroid/os/Handler;

.field private static volatile progress:Ljava/lang/String;

.field private static final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static retries:I

.field private static tile:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lru/stalker/cop/CloudSaves$Tile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$gpdeAy0iH1zyhBwbib274vDyHx4()V
    .locals 0

    invoke-static {}, Lru/stalker/cop/CloudSaves;->tileState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetapp()Landroid/content/Context;
    .locals 1

    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetprogress()Ljava/lang/String;
    .locals 1

    sget-object v0, Lru/stalker/cop/CloudSaves;->progress:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smprefs()Landroid/content/SharedPreferences;
    .locals 1

    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smupdateTile(Z)V
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 96
    const-string v0, "[\\p{L}\\p{N} _\\-.,!#&\'+=@~;{}$\u2116\u00ab\u00bb\u2014\u2013]{1,80}\\.(?i:sav|scop)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/CloudSaves;->NAME:Ljava/util/regex/Pattern;

    .line 97
    const-string v0, "windows-1251"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/CloudSaves;->CP1251:Ljava/nio/charset/Charset;

    .line 99
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    .line 100
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lru/stalker/cop/CloudSaves;->main:Landroid/os/Handler;

    .line 101
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lru/stalker/cop/CloudSaves;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 102
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lru/stalker/cop/CloudSaves;->act:Ljava/lang/ref/WeakReference;

    .line 103
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lru/stalker/cop/CloudSaves;->tile:Ljava/lang/ref/WeakReference;

    .line 108
    const-string v0, ""

    sput-object v0, Lru/stalker/cop/CloudSaves;->lastPoke:Ljava/lang/String;

    .line 112
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lru/stalker/cop/CloudSaves;->asked:Ljava/util/Set;

    .line 629
    const-string v0, "0123456789ABCDEF"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lru/stalker/cop/CloudSaves;->HEX:[C

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static attach(Landroid/app/Activity;Lru/stalker/cop/CloudSaves$Dialogs;Ljava/util/function/BooleanSupplier;)V
    .locals 1

    .line 118
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lru/stalker/cop/CloudSaves;->act:Ljava/lang/ref/WeakReference;

    .line 119
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    .line 120
    sput-object p1, Lru/stalker/cop/CloudSaves;->dialogs:Lru/stalker/cop/CloudSaves$Dialogs;

    .line 121
    sput-object p2, Lru/stalker/cop/CloudSaves;->gameAlive:Ljava/util/function/BooleanSupplier;

    return-void
.end method

.method private static base(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 782
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 783
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method static baseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1014
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;
    .locals 6

    .line 656
    const-string v0, "/"

    :try_start_0
    invoke-interface {p0}, Ljava/nio/file/Path;->toUri()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v1

    .line 657
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 658
    array-length v0, p1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_3

    aget-byte v3, p1, v1

    and-int/lit16 v4, v3, 0xff

    const/16 v5, 0x80

    if-ge v4, v5, :cond_2

    .line 660
    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(I)Z

    move-result v5

    if-nez v5, :cond_1

    const/16 v5, 0x2d

    if-eq v4, v5, :cond_1

    const/16 v5, 0x2e

    if-eq v4, v5, :cond_1

    const/16 v5, 0x5f

    if-eq v4, v5, :cond_1

    const/16 v5, 0x7e

    if-ne v4, v5, :cond_2

    :cond_1
    int-to-char v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    const/16 v5, 0x25

    .line 661
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v5, Lru/stalker/cop/CloudSaves;->HEX:[C

    shr-int/lit8 v4, v4, 0x4

    aget-char v4, v5, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    aget-char v3, v5, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 663
    :cond_3
    new-instance v0, Ljava/net/URI;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/nio/file/Paths;->get(Ljava/net/URI;)Ljava/nio/file/Path;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 665
    :catch_0
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-interface {p0, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method static cloudThumb(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;)[B
    .locals 6

    const-string v0, "saves?"

    const/4 v1, 0x0

    .line 833
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/CloudSaves$Slot;->query()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&name="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&part=thumb"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 834
    :try_start_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v0, 0xc8

    if-eq p1, v0, :cond_1

    if-eqz p0, :cond_0

    .line 842
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v1

    .line 835
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 836
    :try_start_3
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 837
    array-length v2, v0

    if-lez v2, :cond_2

    array-length v2, v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    int-to-long v2, v2

    const-wide/32 v4, 0x200000

    cmp-long v2, v2, v4

    if-gtz v2, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    if-eqz p1, :cond_3

    .line 838
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_3
    if-eqz p0, :cond_4

    .line 842
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_5

    .line 835
    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    move-object v1, p0

    goto :goto_2

    :catchall_3
    move-exception p1

    :goto_2
    if-eqz v1, :cond_6

    .line 842
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 843
    :cond_6
    throw p1

    :catch_0
    move-object p0, v1

    :catch_1
    if-eqz p0, :cond_7

    .line 842
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-object v1
.end method

.method static count(I)Ljava/lang/String;
    .locals 4

    .line 794
    rem-int/lit8 v0, p0, 0x64

    rem-int/lit8 v1, p0, 0xa

    const/16 v2, 0xb

    .line 795
    const-string v3, " \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439"

    if-lt v0, v2, :cond_0

    const/16 v2, 0xe

    if-gt v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne v1, v0, :cond_1

    const-string v3, " \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435"

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-lt v1, v0, :cond_2

    const/4 v0, 0x4

    if-gt v1, v0, :cond_2

    const-string v3, " \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static decode([B)Ljava/lang/String;
    .locals 2

    .line 672
    :try_start_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 673
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 675
    :catch_0
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lru/stalker/cop/CloudSaves;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method static deleteLocal(Lru/stalker/cop/CloudSaves$Local;)Z
    .locals 3

    .line 965
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-interface {v0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    .line 966
    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 967
    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->infoRaw([B)[B

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 968
    invoke-interface {v0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_1

    .line 969
    const-string v2, "openxray_coc"

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lru/stalker/cop/CloudSaves;->statePath(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 970
    :cond_1
    iget-object p0, p0, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 8

    .line 470
    sget-object v0, Lru/stalker/cop/CloudSaves;->main:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda5;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static download(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/CloudSaves$Slot;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 548
    const-string v8, "sent:"

    sget-object v1, Lru/stalker/cop/CloudSaves;->gameAlive:Ljava/util/function/BooleanSupplier;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443, \u0447\u0442\u043e\u0431\u044b \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void

    .line 549
    :cond_0
    iget-object v1, v0, Lru/stalker/cop/CloudSaves$Slot;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    const/4 v9, 0x0

    .line 551
    :try_start_0
    new-array v1, v9, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v3, v1}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    .line 556
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->scan(Lru/stalker/cop/CloudSaves$Slot;)Ljava/util/List;

    move-result-object v10

    .line 558
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v11, v9

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v12, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/CloudSaves$Local;

    iget-object v4, v2, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    iget-object v2, v2, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    xor-int/2addr v2, v12

    or-int/2addr v11, v2

    goto :goto_0

    .line 559
    :cond_1
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v13

    .line 561
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "{}"

    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :goto_1
    move-object v14, v1

    move v1, v9

    move v2, v1

    move v15, v2

    .line 563
    :goto_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_6

    move-object/from16 v4, p1

    .line 564
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/CloudSaves$Remote;

    add-int/lit8 v1, v1, 0x1

    .line 565
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v12, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u044e: "

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " \u0438\u0437 "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "\u2026"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lru/stalker/cop/CloudSaves;->progress:Ljava/lang/String;

    .line 566
    invoke-static {v9}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    .line 567
    iget-object v6, v5, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v10, v6}, Lru/stalker/cop/CloudSaves;->local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 568
    iget-object v7, v6, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    goto :goto_3

    :cond_2
    iget-object v7, v5, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v7, v11}, Lru/stalker/cop/CloudSaves;->encode(Ljava/lang/String;Z)[B

    move-result-object v7

    :goto_3
    if-eqz v6, :cond_3

    .line 569
    iget-object v6, v6, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    goto :goto_4

    :cond_3
    invoke-static {v3, v7}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v6

    :goto_4
    move-object v12, v6

    .line 570
    invoke-static {v0, v5, v3, v12}, Lru/stalker/cop/CloudSaves;->fetchSave(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Remote;Ljava/nio/file/Path;Ljava/nio/file/Path;)Z

    move-result v6

    if-nez v6, :cond_4

    add-int/lit8 v2, v2, 0x1

    move/from16 v17, v1

    move-object v7, v3

    move-object/from16 v18, v10

    goto/16 :goto_7

    .line 574
    :cond_4
    iget-boolean v6, v5, Lru/stalker/cop/CloudSaves$Remote;->thumb:Z

    if-eqz v6, :cond_5

    move v6, v1

    iget-object v1, v5, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v7}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v7

    invoke-static {v3, v7}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v7

    move-object v9, v5

    move/from16 v17, v6

    iget-wide v5, v9, Lru/stalker/cop/CloudSaves$Remote;->at:J

    move-object v4, v7

    const/4 v7, 0x0

    move/from16 v18, v2

    const-string v2, "thumb"

    move-object/from16 v19, v10

    move-object v10, v9

    move/from16 v9, v18

    move-object/from16 v18, v19

    invoke-static/range {v0 .. v7}, Lru/stalker/cop/CloudSaves;->fetch(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;Ljava/lang/String;Ljava/nio/file/Path;Ljava/nio/file/Path;JZ)Z

    goto :goto_5

    :cond_5
    move/from16 v17, v1

    move v9, v2

    move-object/from16 v18, v10

    move-object v10, v5

    :goto_5
    add-int/lit8 v15, v15, 0x1

    .line 578
    :try_start_2
    const-class v1, Ljava/nio/file/attribute/BasicFileAttributes;

    const/4 v2, 0x0

    new-array v4, v2, [Ljava/nio/file/LinkOption;

    invoke-static {v12, v1, v4}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1

    .line 579
    iget-object v4, v10, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v5

    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    move-object v7, v3

    :try_start_3
    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v4, v1}, Lru/stalker/cop/CloudSaves;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_6

    :catch_1
    move-object v7, v3

    :catch_2
    :goto_6
    move v2, v9

    :goto_7
    move-object v3, v7

    move/from16 v1, v17

    move-object/from16 v10, v18

    const/4 v9, 0x0

    const/4 v12, 0x1

    goto/16 :goto_2

    :cond_6
    move v9, v2

    const/4 v1, 0x0

    .line 582
    sput-object v1, Lru/stalker/cop/CloudSaves;->progress:Ljava/lang/String;

    .line 583
    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-lez v15, :cond_7

    .line 584
    iget-object v0, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "link:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 585
    :cond_7
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-lez v15, :cond_9

    .line 586
    invoke-static {v15}, Lru/stalker/cop/CloudSaves;->count(I)Ljava/lang/String;

    move-result-object v0

    if-lez v9, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_8
    const-string v1, ""

    :goto_8
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u043d\u043e \u0438\u0437 \u043e\u0431\u043b\u0430\u043a\u0430: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u0412 \u0438\u0433\u0440\u0435 \u2014 \u043c\u0435\u043d\u044e \u00ab\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0438\u0433\u0440\u0443\u00bb"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 587
    :cond_9
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u2014 \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    .line 586
    :goto_9
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    const/16 v16, 0x1

    .line 588
    invoke-static/range {v16 .. v16}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    return-void

    .line 553
    :catch_3
    const-string v0, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043f\u0430\u043f\u043a\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static downloadOne(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Remote;)Z
    .locals 12

    .line 916
    const-string v0, "sent:"

    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Slot;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    const/4 v1, 0x0

    .line 918
    :try_start_0
    new-array v2, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v5, v2}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 922
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->scan(Lru/stalker/cop/CloudSaves$Slot;)Ljava/util/List;

    move-result-object v2

    .line 924
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v1

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v10, 0x1

    if-eqz v6, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/cop/CloudSaves$Local;

    iget-object v7, v6, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    iget-object v6, v6, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-static {v7, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    xor-int/2addr v6, v10

    or-int/2addr v4, v6

    goto :goto_0

    .line 925
    :cond_0
    iget-object v3, p1, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Lru/stalker/cop/CloudSaves;->local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 926
    iget-object v3, v2, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    goto :goto_1

    :cond_1
    iget-object v3, p1, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lru/stalker/cop/CloudSaves;->encode(Ljava/lang/String;Z)[B

    move-result-object v3

    :goto_1
    if-eqz v2, :cond_2

    .line 927
    iget-object v2, v2, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    goto :goto_2

    :cond_2
    invoke-static {v5, v3}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v2

    :goto_2
    move-object v11, v2

    .line 928
    invoke-static {p0, p1, v5, v11}, Lru/stalker/cop/CloudSaves;->fetchSave(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Remote;Ljava/nio/file/Path;Ljava/nio/file/Path;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    .line 929
    :cond_3
    iget-boolean v2, p1, Lru/stalker/cop/CloudSaves$Remote;->thumb:Z

    if-eqz v2, :cond_4

    move-object v2, v3

    iget-object v3, p1, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v2

    invoke-static {v5, v2}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v6

    iget-wide v7, p1, Lru/stalker/cop/CloudSaves$Remote;->at:J

    const/4 v9, 0x0

    const-string v4, "thumb"

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lru/stalker/cop/CloudSaves;->fetch(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;Ljava/lang/String;Ljava/nio/file/Path;Ljava/nio/file/Path;JZ)Z

    goto :goto_3

    :cond_4
    move-object v2, p0

    .line 931
    :goto_3
    :try_start_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    iget-object v4, v2, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "{}"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 932
    const-class v3, Ljava/nio/file/attribute/BasicFileAttributes;

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v11, v3, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1

    .line 933
    iget-object p1, p1, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v3

    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lru/stalker/cop/CloudSaves;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    .line 934
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object p1, v2, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "link:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return v10

    :catch_1
    return v1
.end method

.method static enabled()Z
    .locals 3

    .line 151
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static encode(Ljava/lang/String;Z)[B
    .locals 0

    .line 686
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method private static fetch(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;Ljava/lang/String;Ljava/nio/file/Path;Ljava/nio/file/Path;JZ)Z
    .locals 16

    move-object/from16 v0, p4

    const-string v1, "saves?"

    .line 592
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ".cloud-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p3

    invoke-interface {v3, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 595
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lru/stalker/cop/CloudSaves$Slot;->query()Ljava/lang/String;

    move-result-object v5

    invoke-static/range {p1 .. p1}, Lru/stalker/cop/SocialApi;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&name="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&part="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p2

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4

    .line 596
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/16 v5, 0xc8

    if-eq v1, v5, :cond_1

    if-eqz v4, :cond_0

    .line 622
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 623
    :cond_0
    :try_start_1
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return v3

    :cond_1
    const/4 v1, 0x4

    .line 598
    :try_start_2
    new-array v1, v1, [B

    .line 599
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    new-array v6, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v6}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/high16 v7, 0x10000

    .line 600
    :try_start_4
    new-array v7, v7, [B

    const-wide/16 v10, 0x0

    .line 602
    :goto_0
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v12

    const-wide/16 v13, 0x4

    if-lez v12, :cond_7

    cmp-long v15, v10, v13

    if-gez v15, :cond_2

    long-to-int v15, v10

    sub-long/2addr v13, v10

    const-wide/16 p0, 0x0

    int-to-long v8, v12

    .line 603
    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    invoke-static {v7, v3, v1, v15, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :cond_2
    const-wide/16 p0, 0x0

    :goto_1
    int-to-long v8, v12

    add-long/2addr v10, v8

    const-wide/32 v8, 0x1200000

    cmp-long v8, v10, v8

    if-lez v8, :cond_6

    if-eqz v6, :cond_3

    .line 608
    :try_start_5
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_3
    if-eqz v5, :cond_4

    :try_start_6
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :cond_4
    if-eqz v4, :cond_5

    .line 622
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 623
    :cond_5
    :try_start_7
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    :catch_1
    return v3

    .line 606
    :cond_6
    :try_start_8
    invoke-virtual {v6, v7, v3, v12}, Ljava/io/OutputStream;->write([BII)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_0

    :cond_7
    const-wide/16 p0, 0x0

    if-eqz v6, :cond_8

    .line 608
    :try_start_9
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :cond_8
    if-eqz v5, :cond_9

    :try_start_a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    :cond_9
    cmp-long v5, v10, p0

    if-eqz v5, :cond_c

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz p7, :cond_a

    cmp-long v7, v10, v13

    if-ltz v7, :cond_c

    .line 609
    aget-byte v7, v1, v3

    aget-byte v8, v1, v6

    and-int/2addr v7, v8

    aget-byte v8, v1, v5

    and-int/2addr v7, v8

    const/4 v8, 0x3

    aget-byte v1, v1, v8
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_7
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    and-int/2addr v1, v7

    const/4 v7, -0x1

    if-eq v1, v7, :cond_a

    goto :goto_3

    .line 611
    :cond_a
    :try_start_b
    new-array v1, v5, [Ljava/nio/file/CopyOption;

    sget-object v5, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v1, v3

    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v1, v6

    invoke-static {v2, v0, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_b
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_b .. :try_end_b} :catch_2
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_7
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_2

    .line 613
    :catch_2
    :try_start_c
    new-array v1, v6, [Ljava/nio/file/CopyOption;

    sget-object v5, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v1, v3

    invoke-static {v2, v0, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_7
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 616
    :goto_2
    :try_start_d
    invoke-static/range {p5 .. p6}, Ljava/nio/file/attribute/FileTime;->fromMillis(J)Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->setLastModifiedTime(Ljava/nio/file/Path;Ljava/nio/file/attribute/FileTime;)Ljava/nio/file/Path;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :catch_3
    if-eqz v4, :cond_b

    .line 622
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 623
    :cond_b
    :try_start_e
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_4

    :catch_4
    return v6

    :cond_c
    :goto_3
    if-eqz v4, :cond_d

    .line 622
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 623
    :cond_d
    :try_start_f
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_5

    :catch_5
    return v3

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_e

    .line 599
    :try_start_10
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_11
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_4
    throw v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    if-eqz v5, :cond_f

    :try_start_12
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    :try_start_13
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_5
    throw v1
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_7
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    :catchall_4
    move-exception v0

    if-eqz v4, :cond_10

    .line 622
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 623
    :cond_10
    :try_start_14
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_6

    .line 624
    :catch_6
    throw v0

    :catch_7
    if-eqz v4, :cond_11

    .line 622
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 623
    :cond_11
    :try_start_15
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_8

    :catch_8
    return v3
.end method

.method private static fetchSave(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Remote;Ljava/nio/file/Path;Ljava/nio/file/Path;)Z
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 874
    iget-object v2, v1, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v3, "coc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    iget-wide v5, v0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    const/4 v7, 0x1

    const-string v2, "save"

    move-object/from16 v0, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-static/range {v0 .. v7}, Lru/stalker/cop/CloudSaves;->fetch(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;Ljava/lang/String;Ljava/nio/file/Path;Ljava/nio/file/Path;JZ)Z

    move-result v0

    return v0

    :cond_0
    move-object/from16 v9, p2

    move-object/from16 v10, p3

    .line 875
    iget-boolean v1, v0, Lru/stalker/cop/CloudSaves$Remote;->state:Z

    const/4 v11, 0x0

    if-nez v1, :cond_1

    return v11

    .line 876
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ".cloud-set-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    .line 877
    const-string v1, "old.save"

    invoke-interface {v4, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v12

    const-string v1, "old.scoc"

    invoke-interface {v4, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v13

    const/4 v14, 0x1

    .line 881
    :try_start_0
    new-array v1, v11, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v4, v1}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 882
    const-string v1, "next.save"

    invoke-interface {v4, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v5

    const-string v1, "next.scoc"

    invoke-interface {v4, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v16

    .line 883
    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    const-string v3, "save"

    iget-wide v6, v0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    const/4 v8, 0x1

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lru/stalker/cop/CloudSaves;->fetch(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;Ljava/lang/String;Ljava/nio/file/Path;Ljava/nio/file/Path;JZ)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    const-string v3, "state"

    iget-wide v6, v0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    const/4 v8, 0x0

    move-object/from16 v1, p0

    move-object v15, v5

    move-object/from16 v5, v16

    .line 884
    invoke-static/range {v1 .. v8}, Lru/stalker/cop/CloudSaves;->fetch(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;Ljava/lang/String;Ljava/nio/file/Path;Ljava/nio/file/Path;JZ)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_4

    .line 888
    :cond_2
    iget-object v0, v0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->stateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 889
    :try_start_1
    new-array v1, v11, [Ljava/nio/file/LinkOption;

    invoke-static {v10, v1}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-array v1, v11, [Ljava/nio/file/CopyOption;

    invoke-static {v10, v12, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move v1, v14

    goto :goto_0

    :cond_3
    move v1, v11

    .line 890
    :goto_0
    :try_start_2
    new-array v2, v11, [Ljava/nio/file/LinkOption;

    invoke-static {v0, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-array v2, v11, [Ljava/nio/file/CopyOption;

    invoke-static {v0, v13, v2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move v2, v14

    goto :goto_1

    :cond_4
    move v2, v11

    .line 891
    :goto_1
    :try_start_3
    new-array v3, v11, [Ljava/nio/file/CopyOption;

    invoke-static {v5, v0, v3}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 892
    :try_start_4
    new-array v3, v11, [Ljava/nio/file/CopyOption;

    invoke-static {v15, v10, v3}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 906
    :try_start_5
    invoke-static {v4}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 907
    :try_start_6
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/file/Path;

    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_2

    :cond_5
    if-eqz v1, :cond_6

    .line 908
    :try_start_7
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->close()V

    .line 909
    :cond_6
    invoke-static {v4}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    return v14

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_7

    .line 906
    :try_start_8
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw v2
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    return v14

    :catch_1
    move-object v15, v0

    move v0, v14

    goto :goto_7

    :catch_2
    move-object v15, v0

    move v0, v11

    goto :goto_7

    :catch_3
    move-object v15, v0

    move v0, v11

    move v2, v0

    goto :goto_7

    :catch_4
    move-object v15, v0

    move v0, v11

    move v1, v0

    move v2, v1

    goto :goto_7

    :cond_8
    :goto_4
    :try_start_a
    invoke-static {v4}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    .line 907
    :try_start_b
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/file/Path;

    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_5

    :cond_9
    if-eqz v1, :cond_a

    .line 908
    :try_start_c
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->close()V

    .line 909
    :cond_a
    invoke-static {v4}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_5

    return v11

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_b

    .line 906
    :try_start_d
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    :try_start_e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_6
    throw v2
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_5

    :catch_5
    return v11

    :catchall_4
    move-exception v0

    move-object v1, v0

    goto :goto_8

    :catch_6
    move v0, v11

    move v1, v0

    move v2, v1

    const/4 v15, 0x0

    :goto_7
    if-eqz v0, :cond_c

    .line 897
    :try_start_f
    invoke-static {v15}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    :cond_c
    if-eqz v1, :cond_d

    .line 898
    new-array v0, v14, [Ljava/nio/file/CopyOption;

    sget-object v1, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v1, v0, v11

    invoke-static {v12, v10, v0}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    :cond_d
    if-eqz v2, :cond_11

    .line 899
    new-array v0, v14, [Ljava/nio/file/CopyOption;

    sget-object v1, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v1, v0, v11

    invoke-static {v13, v15, v0}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_8
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    goto :goto_c

    .line 906
    :goto_8
    :try_start_10
    invoke-static {v4}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v2
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_7

    .line 907
    :try_start_11
    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/file/Path;

    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_9

    :cond_e
    if-eqz v2, :cond_f

    .line 908
    :try_start_12
    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->close()V

    .line 909
    :cond_f
    invoke-static {v4}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_7

    goto :goto_b

    :catchall_5
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_10

    .line 906
    :try_start_13
    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    goto :goto_a

    :catchall_6
    move-exception v0

    :try_start_14
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    :goto_a
    throw v3
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_7

    .line 911
    :catch_7
    :goto_b
    throw v1

    .line 905
    :catch_8
    :try_start_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0420\u0435\u0437\u0435\u0440\u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_9

    :catch_9
    return v11

    .line 906
    :cond_11
    :goto_c
    :try_start_16
    invoke-static {v4}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_a

    .line 907
    :try_start_17
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/file/Path;

    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    goto :goto_d

    :cond_12
    if-eqz v1, :cond_13

    .line 908
    :try_start_18
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->close()V

    .line 909
    :cond_13
    invoke-static {v4}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_a

    goto :goto_f

    :catchall_7
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_14

    .line 906
    :try_start_19
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    :try_start_1a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_14
    :goto_e
    throw v2
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_a

    :catch_a
    :goto_f
    return v11
.end method

.method private static inSync(Ljava/util/List;Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Local;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;)Z"
        }
    .end annotation

    .line 308
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/CloudSaves$Remote;

    .line 309
    iget-object v1, v0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {p0, v1}, Lru/stalker/cop/CloudSaves;->local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 310
    invoke-static {v1, v0}, Lru/stalker/cop/CloudSaves;->same(Lru/stalker/cop/CloudSaves$Local;Lru/stalker/cop/CloudSaves$Remote;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-wide v1, v1, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    const-wide/16 v3, 0x7d0

    add-long/2addr v1, v3

    iget-wide v3, v0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    cmp-long v0, v1, v3

    if-gez v0, :cond_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method static infoRaw([B)[B
    .locals 4

    .line 1003
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-lez v0, :cond_0

    .line 1004
    aget-byte v1, p0, v0

    const/16 v2, 0x2e

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    if-gtz v0, :cond_1

    .line 1005
    array-length v0, p0

    :cond_1
    add-int/lit8 v1, v0, 0x5

    .line 1006
    new-array v1, v1, [B

    const/4 v2, 0x0

    .line 1007
    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1008
    const-string p0, ".info"

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v3, 0x5

    invoke-static {p0, v2, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method static synthetic lambda$dialog$4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 9

    .line 471
    sget-object v0, Lru/stalker/cop/CloudSaves;->act:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    .line 472
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/cop/CloudSaves;->dialogs:Lru/stalker/cop/CloudSaves$Dialogs;

    if-nez v0, :cond_0

    goto :goto_0

    .line 473
    :cond_0
    sget-object v0, Lru/stalker/cop/CloudSaves;->gameAlive:Ljava/util/function/BooleanSupplier;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 474
    :cond_1
    sget-object v1, Lru/stalker/cop/CloudSaves;->dialogs:Lru/stalker/cop/CloudSaves$Dialogs;

    const-string v2, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-interface/range {v1 .. v8}, Lru/stalker/cop/CloudSaves$Dialogs;->show(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$list$2(Lru/stalker/cop/CloudSaves$Remote;Lru/stalker/cop/CloudSaves$Remote;)I
    .locals 2

    .line 250
    iget-wide v0, p1, Lru/stalker/cop/CloudSaves$Remote;->at:J

    iget-wide p0, p0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$offerFirst$3(Lru/stalker/cop/CloudSaves$Slot;)V
    .locals 3

    .line 450
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p0, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "link:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 451
    invoke-static {}, Lru/stalker/cop/CloudSaves;->sendNow()V

    return-void
.end method

.method static synthetic lambda$poke$0()V
    .locals 2

    .line 138
    sget-object v0, Lru/stalker/cop/CloudSaves;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 139
    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->sync(Z)I

    const/4 v0, 0x1

    .line 140
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    return-void
.end method

.method static synthetic lambda$restore$10()V
    .locals 14

    .line 502
    sget-object v0, Lru/stalker/cop/CloudSaves;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 503
    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void

    .line 504
    :cond_0
    sget-object v1, Lru/stalker/cop/CloudSaves;->gameAlive:Ljava/util/function/BooleanSupplier;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443, \u0447\u0442\u043e\u0431\u044b \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void

    .line 505
    :cond_1
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->slot(Ljava/io/File;)Lru/stalker/cop/CloudSaves$Slot;

    move-result-object v0

    .line 506
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->list(Lru/stalker/cop/CloudSaves$Slot;)Lru/stalker/cop/CloudSaves$Cloud;

    move-result-object v1

    if-nez v1, :cond_2

    .line 507
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void

    .line 508
    :cond_2
    iget-boolean v2, v1, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    if-eqz v2, :cond_3

    const-string v0, "\u0417\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb, \u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void

    .line 509
    :cond_3
    iget-object v2, v1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->modName(Lru/stalker/cop/CloudSaves$Slot;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    return-void

    .line 510
    :cond_4
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->scan(Lru/stalker/cop/CloudSaves$Slot;)Ljava/util/List;

    move-result-object v2

    .line 511
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 512
    iget-object v1, v1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/CloudSaves$Remote;

    .line 513
    iget-object v6, v5, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v2, v6}, Lru/stalker/cop/CloudSaves;->local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;

    move-result-object v6

    if-nez v6, :cond_6

    .line 514
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 515
    :cond_6
    invoke-static {v6, v5}, Lru/stalker/cop/CloudSaves;->same(Lru/stalker/cop/CloudSaves$Local;Lru/stalker/cop/CloudSaves$Remote;)Z

    move-result v7

    if-nez v7, :cond_5

    iget-wide v6, v6, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    const-wide/16 v8, 0x7d0

    add-long/2addr v6, v8

    iget-wide v8, v5, Lru/stalker/cop/CloudSaves$Remote;->at:J

    cmp-long v6, v6, v8

    if-gez v6, :cond_5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 517
    :cond_7
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_8

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 518
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v0, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "link:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 519
    const-string v0, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0443\u0436\u0435 \u0435\u0441\u0442\u044c \u0432\u0441\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438\u0437 \u043e\u0431\u043b\u0430\u043a\u0430"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    .line 520
    invoke-static {v2}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    return-void

    .line 523
    :cond_8
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 524
    invoke-static {v0, v3}, Lru/stalker/cop/CloudSaves;->download(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    return-void

    .line 527
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 528
    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 529
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Lru/stalker/cop/CloudSaves;->count(I)Ljava/lang/String;

    move-result-object v5

    .line 530
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    const-string v7, ""

    if-ne v6, v2, :cond_a

    const/4 v2, 0x0

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/CloudSaves$Remote;

    iget-object v2, v2, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/cop/CloudSaves;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, " (\u00ab"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb)"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_a
    move-object v2, v7

    .line 531
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    goto :goto_2

    :cond_b
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\n\n\u041d\u0435\u0434\u043e\u0441\u0442\u0430\u044e\u0449\u0438\u0435 ("

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") \u0441\u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0432 \u043b\u044e\u0431\u043e\u043c \u0441\u043b\u0443\u0447\u0430\u0435."

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0435\u0441\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0441 \u0442\u0435\u043c\u0438 \u0436\u0435 \u0438\u043c\u0435\u043d\u0430\u043c\u0438, \u0447\u0442\u043e \u0432 \u043e\u0431\u043b\u0430\u043a\u0435, \u043d\u043e \u0441\u0442\u0430\u0440\u0448\u0435 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0445: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". \u0417\u0430\u043c\u0435\u043d\u0438\u0442\u044c \u0438\u0445 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u043c\u0438?"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;

    invoke-direct {v10, v0, v1}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    new-instance v12, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda15;

    invoke-direct {v12, v3, v0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda15;-><init>(Ljava/util/List;Lru/stalker/cop/CloudSaves$Slot;)V

    const-string v13, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 529
    const-string v9, "\u0417\u0430\u043c\u0435\u043d\u0438\u0442\u044c"

    const-string v11, "\u041e\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u0441\u0432\u043e\u0438"

    invoke-static/range {v8 .. v13}, Lru/stalker/cop/CloudSaves;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$restore$6(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V
    .locals 0

    .line 532
    invoke-static {p0, p1}, Lru/stalker/cop/CloudSaves;->download(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$restore$7(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V
    .locals 2

    .line 532
    sget-object v0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$restore$8(Ljava/util/List;Lru/stalker/cop/CloudSaves$Slot;)V
    .locals 2

    .line 534
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 535
    invoke-static {p1, p0}, Lru/stalker/cop/CloudSaves;->download(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    return-void

    .line 538
    :cond_0
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object p1, p1, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "link:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 539
    const-string p0, "\u0421\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043e\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u044b"

    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    .line 540
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    return-void
.end method

.method static synthetic lambda$restore$9(Ljava/util/List;Lru/stalker/cop/CloudSaves$Slot;)V
    .locals 2

    .line 533
    sget-object v0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda11;-><init>(Ljava/util/List;Lru/stalker/cop/CloudSaves$Slot;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$scan$1(Lru/stalker/cop/CloudSaves$Local;Lru/stalker/cop/CloudSaves$Local;)I
    .locals 2

    .line 232
    iget-wide v0, p1, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    iget-wide p0, p0, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$sendNow$5()V
    .locals 4

    const/4 v0, 0x1

    .line 484
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->sync(Z)I

    move-result v1

    if-lez v1, :cond_0

    .line 485
    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->count(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u043e \u0432 \u043e\u0431\u043b\u0430\u043a\u043e: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 486
    const-string v1, "\u0412\u0441\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0443\u0436\u0435 \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    if-ne v1, v2, :cond_2

    .line 487
    const-string v1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2014 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0443\u0439\u0434\u0443\u0442 \u043f\u043e\u0441\u043b\u0435 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0439 \u0438\u0433\u0440\u044b"

    goto :goto_0

    :cond_2
    const/4 v2, -0x2

    if-ne v1, v2, :cond_3

    .line 488
    const-string v1, "\u0417\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb, \u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    goto :goto_0

    :cond_3
    const/4 v2, -0x3

    if-ne v1, v2, :cond_4

    .line 489
    const-string v1, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0443\u0439\u0434\u0443\u0442 \u043f\u043e\u0441\u043b\u0435 \u043d\u0435\u0451"

    goto :goto_0

    :cond_4
    const/4 v2, -0x6

    if-ne v1, v2, :cond_5

    .line 490
    const-string v1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    goto :goto_0

    :cond_5
    const/4 v2, -0x5

    if-ne v1, v2, :cond_6

    .line 491
    const-string v1, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435 \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_7

    .line 493
    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->toast(Ljava/lang/String;)V

    .line 494
    :cond_7
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->updateTile(Z)V

    return-void
.end method

.method static synthetic lambda$tileState$13(Ljava/lang/String;)V
    .locals 1

    .line 1059
    sget-object v0, Lru/stalker/cop/CloudSaves;->tile:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/CloudSaves$Tile;

    if-eqz v0, :cond_0

    iput-object p0, v0, Lru/stalker/cop/CloudSaves$Tile;->state:Ljava/lang/String;

    invoke-virtual {v0}, Lru/stalker/cop/CloudSaves$Tile;->show()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$toast$11(Ljava/lang/String;)V
    .locals 2

    .line 813
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$updateTile$12(Z)V
    .locals 1

    .line 1030
    sget-object v0, Lru/stalker/cop/CloudSaves;->tile:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/CloudSaves$Tile;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1032
    :cond_0
    invoke-virtual {v0}, Lru/stalker/cop/CloudSaves$Tile;->show()V

    if-eqz p0, :cond_1

    .line 1033
    invoke-virtual {v0}, Lru/stalker/cop/CloudSaves$Tile;->isShown()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static list(Lru/stalker/cop/CloudSaves$Slot;)Lru/stalker/cop/CloudSaves$Cloud;
    .locals 5

    const-string v0, "saves?"

    const/4 v1, 0x0

    .line 238
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/CloudSaves$Slot;->query()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p0

    .line 239
    new-instance v0, Lru/stalker/cop/CloudSaves$Cloud;

    invoke-direct {v0}, Lru/stalker/cop/CloudSaves$Cloud;-><init>()V

    .line 240
    iget v2, p0, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 v3, 0x194

    if-ne v2, v3, :cond_0

    const-string v2, "no profile"

    iget-object v3, p0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "error"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    .line 241
    iput-boolean p0, v0, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    return-object v0

    .line 244
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 245
    :cond_1
    iget-object p0, p0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "list"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v2, 0x0

    :goto_0
    if-eqz p0, :cond_3

    .line 246
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 247
    new-instance v3, Lru/stalker/cop/CloudSaves$Remote;

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v3, v4}, Lru/stalker/cop/CloudSaves$Remote;-><init>(Lorg/json/JSONObject;)V

    .line 248
    iget-object v4, v3, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/cop/CloudSaves;->validName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 250
    :cond_3
    iget-object p0, v0, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    new-instance v2, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {p0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method

.method private static local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Local;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lru/stalker/cop/CloudSaves$Local;"
        }
    .end annotation

    .line 258
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/CloudSaves$Local;

    iget-object v1, v0, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static localInfo(Lru/stalker/cop/CloudSaves$Local;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/CloudSaves$Local;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 988
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 990
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v1

    iget-object p0, p0, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->infoRaw([B)[B

    move-result-object p0

    invoke-static {v1, p0}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object p0

    const/4 v1, 0x0

    .line 991
    new-array v2, v1, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v2}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v2

    const-wide/16 v4, 0x1000

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    goto :goto_1

    .line 992
    :cond_0
    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    .line 993
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->decode([B)Ljava/lang/String;

    move-result-object p0

    const-string v2, "\\r?\\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    const/16 v5, 0x3d

    .line 994
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_1

    .line 995
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method static localThumb(Lru/stalker/cop/CloudSaves$Local;)[B
    .locals 5

    const/4 v0, 0x0

    .line 979
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v1

    iget-object p0, p0, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object p0

    invoke-static {v1, p0}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object p0

    const/4 v1, 0x0

    .line 980
    new-array v1, v1, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v1}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v1

    const-wide/32 v3, 0x200000

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    return-object v0
.end method

.method private static metered()Z
    .locals 2

    .line 424
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 426
    :try_start_0
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_0
    return v1
.end method

.method private static modName(Lru/stalker/cop/CloudSaves$Slot;)Ljava/lang/String;
    .locals 2

    .line 790
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v1, "coc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, " (Call of Chernobyl)"

    return-object p0

    :cond_0
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v1, "foto"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, " (\u043c\u043e\u0434 \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb)"

    return-object p0

    :cond_1
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v1, "gs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, " (\u043c\u043e\u0434 \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb)"

    return-object p0

    :cond_2
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object p0, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v0, "ts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const-string p0, " (\u043c\u043e\u0434)"

    return-object p0

    :cond_4
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static moveWithCompanions(Ljava/nio/file/Path;[B[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 752
    invoke-static {p0, p1}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {p0, p2}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/nio/file/CopyOption;

    invoke-static {v0, v1, v3}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 753
    invoke-static {p1}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v0

    invoke-static {p2}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v1

    filled-new-array {v0, v1}, [[B

    move-result-object v0

    invoke-static {p1}, Lru/stalker/cop/CloudSaves;->infoRaw([B)[B

    move-result-object p1

    invoke-static {p2}, Lru/stalker/cop/CloudSaves;->infoRaw([B)[B

    move-result-object p2

    filled-new-array {p1, p2}, [[B

    move-result-object p1

    filled-new-array {v0, p1}, [[[B

    move-result-object p1

    move p2, v2

    :goto_0
    const/4 v0, 0x2

    if-ge p2, v0, :cond_2

    .line 754
    aget-object v0, p1, p2

    .line 755
    aget-object v1, v0, v2

    invoke-static {p0, v1}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {p0, v0}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v0

    .line 756
    new-array v3, v2, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v3}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 757
    new-array v3, v2, [Ljava/nio/file/LinkOption;

    invoke-static {v0, v3}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 758
    :cond_0
    new-array v3, v2, [Ljava/nio/file/CopyOption;

    invoke-static {v1, v0, v3}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static normalizeNames(Ljava/io/File;)I
    .locals 16

    const/4 v1, 0x0

    if-eqz p0, :cond_f

    .line 708
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 709
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    .line 710
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 711
    :try_start_0
    invoke-static {v2}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2

    .line 712
    :try_start_1
    invoke-interface {v3}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/file/Path;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    .line 713
    :try_start_2
    invoke-interface {v3}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 717
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v1

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v5, "CloudSaves"

    if-eqz v0, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/nio/file/Path;

    .line 719
    :try_start_3
    invoke-static {v6}, Lru/stalker/cop/CloudSaves;->rawName(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 720
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->utf8([B)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_1

    .line 721
    :cond_4
    new-instance v7, Ljava/lang/String;

    sget-object v8, Lru/stalker/cop/CloudSaves;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v7, v0, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 722
    invoke-static {v7}, Lru/stalker/cop/CloudSaves;->validName(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    new-array v8, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v6, v8}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_1

    .line 723
    :cond_5
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    .line 724
    invoke-static {v2, v8}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v9

    .line 725
    new-array v10, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v9, v10}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 726
    invoke-static {v2, v0, v8}, Lru/stalker/cop/CloudSaves;->moveWithCompanions(Ljava/nio/file/Path;[B[B)V

    goto/16 :goto_4

    .line 728
    :cond_6
    invoke-static {v7}, Lru/stalker/cop/CloudSaves;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x1

    const/4 v12, 0x0

    move v13, v11

    :goto_2
    const/16 v14, 0x64

    if-ge v13, v14, :cond_9

    if-nez v12, :cond_9

    if-le v13, v11, :cond_7

    .line 731
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_3

    :cond_7
    const-string v14, ""

    :goto_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " \u0441\u0442\u0430\u0440\u043e\u0435"

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v11

    .line 732
    invoke-static {v2, v11}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v14

    new-array v15, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v14, v15}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v14

    if-nez v14, :cond_8

    move-object v12, v11

    :cond_8
    add-int/lit8 v13, v13, 0x1

    const/4 v11, 0x1

    goto :goto_2

    :cond_9
    if-nez v12, :cond_a

    goto/16 :goto_1

    .line 735
    :cond_a
    new-array v7, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v6, v7}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v10

    new-array v7, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v9, v7}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v13

    cmp-long v7, v10, v13

    if-lez v7, :cond_b

    .line 736
    invoke-static {v2, v8, v12}, Lru/stalker/cop/CloudSaves;->moveWithCompanions(Ljava/nio/file/Path;[B[B)V

    .line 737
    invoke-static {v2, v0, v8}, Lru/stalker/cop/CloudSaves;->moveWithCompanions(Ljava/nio/file/Path;[B[B)V

    goto :goto_4

    .line 739
    :cond_b
    invoke-static {v2, v0, v12}, Lru/stalker/cop/CloudSaves;->moveWithCompanions(Ljava/nio/file/Path;[B[B)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    .line 744
    :goto_5
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "save name to UTF-8 failed: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    :cond_c
    if-lez v4, :cond_d

    .line 747
    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "save names to UTF-8: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return v4

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_e

    .line 711
    :try_start_4
    invoke-interface {v3}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_6
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    :cond_f
    :goto_7
    return v1
.end method

.method private static offerFirst(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;Ljava/util/List;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/CloudSaves$Slot;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Local;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;Z)V"
        }
    .end annotation

    .line 436
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 437
    const-string v2, "asked:"

    if-nez p3, :cond_1

    sget-object p3, Lru/stalker/cop/CloudSaves;->asked:Ljava/util/Set;

    iget-object v3, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    invoke-interface {p3, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_0

    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object p3

    iget-object v3, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-interface {p3, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long v3, v0, v3

    const-wide/32 v5, 0x2932e00

    cmp-long p3, v3, v5

    if-gez p3, :cond_1

    :cond_0
    return-void

    .line 438
    :cond_1
    sget-object p3, Lru/stalker/cop/CloudSaves;->asked:Ljava/util/Set;

    iget-object v3, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    invoke-interface {p3, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 439
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object v3, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p3, v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p3, 0x0

    .line 440
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lru/stalker/cop/CloudSaves$Remote;

    .line 441
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->modName(Lru/stalker/cop/CloudSaves$Slot;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p2}, Lru/stalker/cop/CloudSaves;->count(I)Ljava/lang/String;

    move-result-object p2

    iget-wide v1, p3, Lru/stalker/cop/CloudSaves$Remote;->at:J

    invoke-static {v1, v2}, Lru/stalker/cop/CloudSaves;->when(J)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u0435\u0441\u0442\u044c \u0432\u0430\u0448\u0435 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0435\u0435 \u2014 "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 442
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 443
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0421\u043a\u0430\u0447\u0430\u0442\u044c?"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda3;-><init>()V

    const/4 v4, 0x0

    const-string v5, "\u041d\u0435 \u0441\u0435\u0439\u0447\u0430\u0441"

    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/CloudSaves;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void

    .line 446
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Lru/stalker/cop/CloudSaves;->count(I)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u2014 \u0441\u0432\u043e\u0438: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".\n\n\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0435? \u0421\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0441 \u0442\u0435\u043c\u0438 \u0436\u0435 \u0438\u043c\u0435\u043d\u0430\u043c\u0438, \u0435\u0441\u043b\u0438 \u043e\u043d\u0438 \u043d\u043e\u0432\u0435\u0435 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0445, \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f.\n\n\u00ab\u041e\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0438\u00bb \u2014 \u043e\u0431\u043b\u0430\u043a\u043e \u043d\u0430\u0447\u043d\u0451\u0442 \u0437\u0430\u043f\u043e\u043b\u043d\u044f\u0442\u044c\u0441\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u043c\u0438 \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0441 \u0442\u0435\u043c\u0438 \u0436\u0435 \u0438\u043c\u0435\u043d\u0430\u043c\u0438 \u0437\u0430\u043c\u0435\u043d\u044f\u0442\u0441\u044f."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda3;-><init>()V

    new-instance v4, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/CloudSaves$Slot;)V

    const-string v5, "\u041f\u043e\u0437\u0436\u0435"

    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const-string v3, "\u041e\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0438"

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/CloudSaves;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private static offerNewer(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/CloudSaves$Slot;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Local;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;)V"
        }
    .end annotation

    .line 457
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 458
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/cop/CloudSaves$Remote;

    .line 459
    iget-object v1, p2, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {p1, v1}, Lru/stalker/cop/CloudSaves;->local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 460
    invoke-static {v1, p2}, Lru/stalker/cop/CloudSaves;->same(Lru/stalker/cop/CloudSaves$Local;Lru/stalker/cop/CloudSaves$Remote;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-wide v1, v1, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    const-wide/16 v3, 0x7d0

    add-long/2addr v1, v3

    iget-wide v3, p2, Lru/stalker/cop/CloudSaves$Remote;->at:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_1

    goto :goto_0

    .line 461
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-wide v1, p2, Lru/stalker/cop/CloudSaves$Remote;->at:J

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/CloudSaves$Local;

    iget-wide v3, p1, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    const-wide/32 v5, 0xea60

    add-long/2addr v3, v5

    cmp-long p1, v1, v3

    if-gtz p1, :cond_2

    goto :goto_0

    .line 462
    :cond_2
    iget-object p1, p2, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    iget-wide v0, p2, Lru/stalker/cop/CloudSaves$Remote;->at:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "|"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 463
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "newer:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    :goto_0
    return-void

    .line 464
    :cond_4
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 465
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->modName(Lru/stalker/cop/CloudSaves$Slot;)Ljava/lang/String;

    move-result-object p0

    iget-object p1, p2, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/cop/CloudSaves;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-wide v0, p2, Lru/stalker/cop/CloudSaves$Remote;->at:J

    invoke-static {v0, v1}, Lru/stalker/cop/CloudSaves;->when(J)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u0435\u0441\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u043d\u043e\u0432\u0435\u0435, \u0447\u0435\u043c \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": \u00ab"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u00bb, "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". \u0421\u043a\u0430\u0447\u0430\u0442\u044c?"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda3;-><init>()V

    const/4 v5, 0x0

    const-string v6, "\u041d\u0435 \u0441\u0435\u0439\u0447\u0430\u0441"

    const-string v2, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lru/stalker/cop/CloudSaves;->dialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private static online()Z
    .locals 2

    .line 415
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 417
    :try_start_0
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :catch_0
    :cond_1
    :goto_0
    return v1
.end method

.method private static open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 406
    invoke-static {}, Lru/stalker/cop/SocialApi;->base()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/cop/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    const/16 v0, 0x1f40

    .line 407
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x7530

    .line 408
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 409
    invoke-static {}, Lru/stalker/cop/SocialApi;->key()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 410
    const-string v1, "X-Social-Key"

    invoke-virtual {p0, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method static poke(Ljava/io/File;)V
    .locals 6

    .line 129
    sput-object p0, Lru/stalker/cop/CloudSaves;->gameDir:Ljava/io/File;

    if-eqz p0, :cond_3

    .line 130
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-eqz v0, :cond_3

    invoke-static {}, Lru/stalker/cop/CloudSaves;->enabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 131
    :cond_0
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->slot(Ljava/io/File;)Lru/stalker/cop/CloudSaves$Slot;

    move-result-object v1

    iget-object v1, v1, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 133
    sget-object v2, Lru/stalker/cop/CloudSaves;->lastPoke:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-wide v2, Lru/stalker/cop/CloudSaves;->lastPokeAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_0

    .line 134
    :cond_1
    sput-object p0, Lru/stalker/cop/CloudSaves;->lastPoke:Ljava/lang/String;

    .line 135
    sput-wide v0, Lru/stalker/cop/CloudSaves;->lastPokeAt:J

    .line 136
    sget-object p0, Lru/stalker/cop/CloudSaves;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    .line 137
    :cond_2
    sget-object p0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static post(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;J[B[B)I
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "multipart/form-data; boundary="

    .line 370
    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v3, "coc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 372
    :try_start_0
    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Slot;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    move-object/from16 v12, p1

    invoke-static {v2, v12}, Lru/stalker/cop/CloudSaves;->statePath(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    .line 373
    invoke-static {v2}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-lez v7, :cond_1

    const-wide/32 v7, 0x800000

    cmp-long v5, v5, v7

    if-lez v5, :cond_0

    goto :goto_0

    .line 375
    :cond_0
    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_1
    :goto_0
    return v3

    :cond_2
    move-object/from16 v12, p1

    move-object v2, v4

    .line 378
    :goto_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "----cloudsave"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 379
    sget-object v5, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    invoke-static {v5}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v0, Lru/stalker/cop/CloudSaves$Slot;->game:Ljava/lang/String;

    iget-object v10, v0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    const-string v13, "at"

    invoke-static/range {p2 .. p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    const-string v5, "id"

    const-string v7, "g"

    const-string v9, "m"

    const-string v11, "name"

    filled-new-array/range {v5 .. v14}, [Ljava/lang/String;

    move-result-object v7

    .line 380
    new-instance v5, Lru/stalker/cop/SaveUpload;

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object v10, v2

    move-object v6, v15

    invoke-direct/range {v5 .. v10}, Lru/stalker/cop/SaveUpload;-><init>(Ljava/lang/String;[Ljava/lang/String;[B[B[B)V

    .line 383
    :try_start_1
    const-string v0, "saves"

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4

    const v0, 0xea60

    .line 384
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 385
    const-string v0, "POST"

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 386
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 387
    const-string v2, "Content-Type"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    invoke-virtual {v5}, Lru/stalker/cop/SaveUpload;->length()J

    move-result-wide v1

    invoke-virtual {v4, v1, v2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    .line 389
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    invoke-virtual {v5, v1}, Lru/stalker/cop/SaveUpload;->write(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 390
    :cond_3
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x190

    if-lt v1, v2, :cond_4

    .line 391
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    goto :goto_2

    :cond_4
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 392
    :goto_2
    const-string v5, ""
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v2, :cond_6

    .line 393
    :try_start_4
    new-instance v5, Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/cop/SocialApi;->readAll(Ljava/io/InputStream;)[B

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v2, :cond_6

    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_5

    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :cond_6
    :goto_4
    const/16 v2, 0xc8

    if-ne v1, v2, :cond_8

    .line 395
    :try_start_8
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "stored"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    if-nez v0, :cond_8

    const/16 v0, 0xcc

    if-eqz v4, :cond_7

    .line 401
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return v0

    :catch_1
    :cond_8
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    return v1

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_a

    .line 389
    :try_start_9
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_5
    throw v2
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v0

    if-eqz v4, :cond_b

    .line 401
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 402
    :cond_b
    throw v0

    :catch_2
    if-eqz v4, :cond_c

    .line 401
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_c
    return v3
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 818
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    const-string v1, "cloud_saves"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static profileChanged()V
    .locals 1

    .line 146
    const-string v0, ""

    sput-object v0, Lru/stalker/cop/CloudSaves;->lastPoke:Ljava/lang/String;

    .line 147
    sget-object v0, Lru/stalker/cop/CloudSaves;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->poke(Ljava/io/File;)V

    return-void
.end method

.method private static put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 363
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 p0, 0x1

    return p0
.end method

.method static rawName(Ljava/nio/file/Path;)[B
    .locals 6

    .line 634
    :try_start_0
    invoke-interface {p0}, Ljava/nio/file/Path;->toUri()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v0

    .line 635
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/16 v1, 0x2f

    .line 636
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 637
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 638
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 639
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x25

    if-ne v3, v4, :cond_1

    add-int/lit8 v4, v2, 0x2

    .line 640
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v2, v2, 0x3

    .line 641
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    move v2, v4

    goto :goto_1

    .line 644
    :cond_1
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 647
    :cond_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 649
    :catch_0
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method private static remote(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Remote;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lru/stalker/cop/CloudSaves$Remote;"
        }
    .end annotation

    .line 263
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/CloudSaves$Remote;

    iget-object v1, v0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static restore()V
    .locals 2

    .line 500
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 501
    :cond_0
    sget-object v0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static same(Lru/stalker/cop/CloudSaves$Local;Lru/stalker/cop/CloudSaves$Remote;)Z
    .locals 4

    .line 269
    iget-wide v0, p0, Lru/stalker/cop/CloudSaves$Local;->size:J

    iget-wide v2, p1, Lru/stalker/cop/CloudSaves$Remote;->size:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget-wide v0, p0, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    iget-wide v2, p1, Lru/stalker/cop/CloudSaves$Remote;->at:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    iget-wide v0, p0, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    iget-wide p0, p1, Lru/stalker/cop/CloudSaves$Remote;->at:J

    cmp-long p0, v0, p0

    if-lez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static scan(Lru/stalker/cop/CloudSaves$Slot;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/CloudSaves$Slot;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Local;",
            ">;"
        }
    .end annotation

    .line 220
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 221
    iget-object p0, p0, Lru/stalker/cop/CloudSaves$Slot;->dir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x0

    .line 222
    new-array v2, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v2}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    .line 223
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 224
    :try_start_1
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/nio/file/Path;

    .line 225
    invoke-static {v5}, Lru/stalker/cop/CloudSaves;->rawName(Ljava/nio/file/Path;)[B

    move-result-object v6

    .line 226
    invoke-static {v6}, Lru/stalker/cop/CloudSaves;->decode([B)Ljava/lang/String;

    move-result-object v7

    .line 227
    invoke-static {v7}, Lru/stalker/cop/CloudSaves;->validName(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 228
    :cond_2
    const-class v3, Ljava/nio/file/attribute/BasicFileAttributes;

    new-array v4, v0, [Ljava/nio/file/LinkOption;

    invoke-static {v5, v3, v4}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v3

    .line 229
    invoke-interface {v3}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Lru/stalker/cop/CloudSaves$Local;

    invoke-interface {v3}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v8

    invoke-interface {v3}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v10

    invoke-direct/range {v4 .. v11}, Lru/stalker/cop/CloudSaves$Local;-><init>(Ljava/nio/file/Path;[BLjava/lang/String;JJ)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_3
    if-eqz p0, :cond_5

    .line 231
    :try_start_2
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz p0, :cond_4

    .line 223
    :try_start_3
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_4
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 232
    :catch_0
    :cond_5
    :goto_2
    new-instance p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method static sendNow()V
    .locals 2

    .line 482
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 483
    :cond_0
    sget-object v0, Lru/stalker/cop/CloudSaves;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static settingsTile(Landroid/content/Context;Lru/stalker/cop/SettingsPage$Host;)Landroid/view/View;
    .locals 1

    .line 1021
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    .line 1022
    :cond_0
    new-instance v0, Lru/stalker/cop/CloudSaves$Tile;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/CloudSaves$Tile;-><init>(Landroid/content/Context;Lru/stalker/cop/SettingsPage$Host;)V

    .line 1023
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lru/stalker/cop/CloudSaves;->tile:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static slot(Ljava/io/File;)Lru/stalker/cop/CloudSaves$Slot;
    .locals 5

    .line 173
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 174
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "openxray_"

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 179
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 180
    new-instance v1, Lru/stalker/cop/CloudSaves$Slot;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, "appdata"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "savedgames"

    invoke-direct {v2, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "cop"

    invoke-direct {v1, p0, v0, v2}, Lru/stalker/cop/CloudSaves$Slot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    return-object v1
.end method

.method private static stateName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 847
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    .line 849
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-char v1, p0, v0

    const/16 v2, 0x41

    if-lt v1, v2, :cond_0

    const/16 v2, 0x5a

    if-gt v1, v2, :cond_0

    add-int/lit8 v1, v1, 0x20

    int-to-char v1, v1

    aput-char v1, p0, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 850
    :cond_1
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    const-string p0, ".scoc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static statePath(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/Path;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 855
    invoke-static {p1}, Lru/stalker/cop/CloudSaves;->stateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 857
    invoke-static {p0}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v0

    .line 858
    :try_start_0
    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/file/Path;

    .line 859
    invoke-static {v4}, Lru/stalker/cop/CloudSaves;->rawName(Ljava/nio/file/Path;)[B

    move-result-object v5

    .line 860
    invoke-static {v5}, Lru/stalker/cop/CloudSaves;->decode([B)Ljava/lang/String;

    move-result-object v6

    .line 861
    invoke-virtual {v6, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_0

    .line 864
    :cond_1
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v5, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 865
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_3

    if-eqz v0, :cond_2

    .line 869
    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->close()V

    :cond_2
    return-object v4

    :cond_3
    if-nez v2, :cond_0

    move-object v2, v4

    goto :goto_0

    :cond_4
    if-nez v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_5
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->close()V

    :cond_6
    if-eqz v2, :cond_7

    return-object v2

    :cond_7
    if-eqz v3, :cond_8

    return-object v3

    .line 870
    :cond_8
    invoke-interface {p0, p1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_9

    .line 857
    :try_start_1
    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_1
    throw p0
.end method

.method private static sync(Z)I
    .locals 9

    .line 278
    sget-object v0, Lru/stalker/cop/CloudSaves;->gameDir:Ljava/io/File;

    .line 279
    sget-object v1, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-eqz v1, :cond_b

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 280
    :cond_0
    invoke-static {}, Lru/stalker/cop/CloudSaves;->enabled()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 p0, -0x5

    return p0

    .line 281
    :cond_1
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->slot(Ljava/io/File;)Lru/stalker/cop/CloudSaves$Slot;

    move-result-object v0

    .line 282
    sget-object v1, Lru/stalker/cop/CloudSaves;->gameAlive:Ljava/util/function/BooleanSupplier;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v1

    if-eqz v1, :cond_3

    if-nez p0, :cond_2

    .line 284
    sget p0, Lru/stalker/cop/CloudSaves;->retries:I

    add-int/lit8 v0, p0, 0x1

    sput v0, Lru/stalker/cop/CloudSaves;->retries:I

    const/4 v0, 0x3

    if-ge p0, v0, :cond_2

    sget-object p0, Lru/stalker/cop/CloudSaves;->main:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda2;-><init>()V

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    const/4 p0, -0x3

    return p0

    :cond_3
    const/4 v1, 0x0

    .line 287
    sput v1, Lru/stalker/cop/CloudSaves;->retries:I

    .line 288
    invoke-static {}, Lru/stalker/cop/CloudSaves;->online()Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_4

    return v3

    .line 289
    :cond_4
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->list(Lru/stalker/cop/CloudSaves$Slot;)Lru/stalker/cop/CloudSaves$Cloud;

    move-result-object v2

    if-nez v2, :cond_5

    return v3

    .line 291
    :cond_5
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    sget-object v4, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    invoke-static {v4}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "profile:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-boolean v5, v2, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 292
    iget-boolean v3, v2, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    if-eqz v3, :cond_6

    const/4 p0, -0x2

    return p0

    .line 293
    :cond_6
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->scan(Lru/stalker/cop/CloudSaves$Slot;)Ljava/util/List;

    move-result-object v3

    .line 294
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "link:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_9

    .line 295
    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-static {v3, v1}, Lru/stalker/cop/CloudSaves;->inSync(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_0

    .line 297
    :cond_7
    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-static {v0, v3, v1, p0}, Lru/stalker/cop/CloudSaves;->offerFirst(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;Ljava/util/List;Z)V

    const/4 p0, -0x4

    return p0

    .line 295
    :cond_8
    :goto_0
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v4, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 301
    :cond_9
    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-static {v0, v3, v1, p0}, Lru/stalker/cop/CloudSaves;->upload(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;Ljava/util/List;Z)I

    move-result v1

    if-nez p0, :cond_a

    .line 302
    iget-object p0, v2, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-static {v0, v3, p0}, Lru/stalker/cop/CloudSaves;->offerNewer(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;Ljava/util/List;)V

    :cond_a
    return v1

    :cond_b
    :goto_1
    const/4 p0, -0x6

    return p0
.end method

.method static thumbRaw([B)[B
    .locals 4

    .line 765
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-lez v0, :cond_0

    .line 766
    aget-byte v1, p0, v0

    const/16 v2, 0x2e

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    if-gtz v0, :cond_1

    .line 767
    array-length v0, p0

    :cond_1
    add-int/lit8 v1, v0, 0x4

    .line 768
    new-array v1, v1, [B

    const/4 v2, 0x0

    .line 769
    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 770
    const-string p0, ".dds"

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v3, 0x4

    invoke-static {p0, v2, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method private static tileState()V
    .locals 9

    .line 1039
    sget-object v0, Lru/stalker/cop/CloudSaves;->gameDir:Ljava/io/File;

    .line 1041
    invoke-static {}, Lru/stalker/cop/CloudSaves;->enabled()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e: \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435"

    goto/16 :goto_3

    :cond_0
    if-nez v0, :cond_1

    .line 1042
    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    goto/16 :goto_3

    .line 1044
    :cond_1
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->slot(Ljava/io/File;)Lru/stalker/cop/CloudSaves$Slot;

    move-result-object v0

    .line 1045
    invoke-static {}, Lru/stalker/cop/CloudSaves;->online()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->list(Lru/stalker/cop/CloudSaves$Slot;)Lru/stalker/cop/CloudSaves$Cloud;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_3

    .line 1046
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    sget-object v4, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    invoke-static {v4}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "profile:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-boolean v5, v1, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    xor-int/lit8 v5, v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1047
    :cond_3
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "sent_at:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v7, 0x0

    invoke-interface {v3, v4, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v3, v3, v7

    if-lez v3, :cond_4

    .line 1048
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Lru/stalker/cop/CloudSaves;->when(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u2014 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_4
    const-string v3, "\u0441 \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0435\u0449\u0451 \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u043b\u043e\u0441\u044c"

    :goto_1
    if-nez v1, :cond_5

    .line 1049
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u00b7 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3

    .line 1050
    :cond_5
    iget-boolean v4, v1, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    if-eqz v4, :cond_7

    :cond_6
    move-object v0, v2

    goto/16 :goto_3

    .line 1052
    :cond_7
    iget-object v2, v1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_8

    const-string v2, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u043f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e"

    goto :goto_2

    .line 1053
    :cond_8
    iget-object v2, v1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    .line 1052
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Lru/stalker/cop/CloudSaves;->count(I)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    .line 1053
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/CloudSaves$Remote;

    iget-wide v5, v5, Lru/stalker/cop/CloudSaves$Remote;->at:J

    invoke-static {v5, v6}, Lru/stalker/cop/CloudSaves;->when(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0435\u0435 \u2014 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->modName(Lru/stalker/cop/CloudSaves$Slot;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1054
    iget-object v1, v1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    iget-object v0, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "link:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1055
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u041e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u0436\u0434\u0451\u0442 \u0440\u0435\u0448\u0435\u043d\u0438\u044f: \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0438\u043b\u0438 \u043e\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u0441\u0432\u043e\u0438 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441\u00bb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1059
    :goto_3
    sget-object v1, Lru/stalker/cop/CloudSaves;->main:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static toast(Ljava/lang/String;)V
    .locals 2

    .line 812
    sget-object v0, Lru/stalker/cop/CloudSaves;->main:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static updateTile(Z)V
    .locals 2

    .line 1029
    sget-object v0, Lru/stalker/cop/CloudSaves;->main:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda13;-><init>(Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static upload(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;Ljava/util/List;Z)I
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/CloudSaves$Slot;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Local;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;Z)I"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    const-string v7, "sent:"

    .line 316
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v8

    .line 318
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "{}"

    invoke-interface {v8, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :goto_0
    move-object v9, v1

    if-nez p3, :cond_1

    .line 319
    invoke-static {}, Lru/stalker/cop/CloudSaves;->metered()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const-wide/32 v1, 0x1900000

    goto :goto_2

    :cond_1
    :goto_1
    const-wide v1, 0x7fffffffffffffffL

    .line 320
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    move-wide v13, v1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 324
    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    const/16 v18, 0x1

    if-ge v15, v1, :cond_10

    const/4 v1, 0x2

    if-ge v15, v1, :cond_10

    .line 325
    invoke-interface {v6, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/CloudSaves$Local;

    .line 326
    iget-wide v3, v2, Lru/stalker/cop/CloudSaves$Local;->size:J

    move-wide/from16 v19, v13

    iget-wide v12, v2, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 327
    iget-object v3, v2, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    iget-wide v3, v2, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    sub-long v3, v10, v3

    const-wide/16 v13, 0x1388

    cmp-long v3, v3, v13

    if-gez v3, :cond_2

    goto/16 :goto_8

    .line 328
    :cond_2
    iget-object v3, v2, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    move-object/from16 v13, p2

    invoke-static {v13, v3}, Lru/stalker/cop/CloudSaves;->remote(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Remote;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 329
    iget-wide v4, v2, Lru/stalker/cop/CloudSaves$Local;->size:J

    move v14, v1

    move-object/from16 v21, v2

    iget-wide v1, v3, Lru/stalker/cop/CloudSaves$Remote;->size:J

    cmp-long v1, v4, v1

    if-nez v1, :cond_3

    move-object/from16 v2, v21

    iget-wide v4, v2, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    move v1, v14

    move/from16 v21, v15

    iget-wide v14, v3, Lru/stalker/cop/CloudSaves$Remote;->at:J

    sub-long/2addr v4, v14

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/16 v14, 0x7d0

    cmp-long v3, v3, v14

    if-gez v3, :cond_5

    .line 330
    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    invoke-static {v9, v1, v12}, Lru/stalker/cop/CloudSaves;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    or-int v16, v16, v1

    move-object/from16 v22, v8

    goto/16 :goto_9

    :cond_3
    move v1, v14

    move-object/from16 v2, v21

    :cond_4
    move/from16 v21, v15

    :cond_5
    const/4 v3, 0x0

    .line 335
    :try_start_1
    iget-wide v4, v2, Lru/stalker/cop/CloudSaves$Local;->size:J

    const-wide/32 v14, 0x1000000

    cmp-long v4, v4, v14

    if-gtz v4, :cond_6

    iget-object v4, v2, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-static {v4}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :cond_6
    move-object v4, v3

    .line 336
    :goto_4
    :try_start_2
    iget-object v5, v2, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-interface {v5}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v5

    iget-object v14, v2, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    invoke-static {v14}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v14

    invoke-static {v5, v14}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v5

    const/4 v14, 0x0

    .line 337
    new-array v15, v14, [Ljava/nio/file/LinkOption;

    invoke-static {v5, v15}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-static {v5}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v14

    const-wide/32 v22, 0x200000

    cmp-long v14, v14, v22

    if-gtz v14, :cond_7

    invoke-static {v5}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_1
    move-object v4, v3

    :catch_2
    :cond_7
    :goto_5
    move-object v5, v3

    if-eqz v4, :cond_e

    .line 339
    array-length v3, v4

    const/4 v14, 0x4

    if-lt v3, v14, :cond_e

    const/4 v14, 0x0

    aget-byte v3, v4, v14

    aget-byte v15, v4, v18

    and-int/2addr v3, v15

    aget-byte v1, v4, v1

    and-int/2addr v1, v3

    const/4 v3, 0x3

    aget-byte v3, v4, v3

    and-int/2addr v1, v3

    const/4 v3, -0x1

    if-eq v1, v3, :cond_8

    goto :goto_7

    .line 343
    :cond_8
    array-length v1, v4

    if-nez v5, :cond_9

    move v3, v14

    goto :goto_6

    :cond_9
    array-length v3, v5

    :goto_6
    add-int/2addr v1, v3

    int-to-long v14, v1

    cmp-long v1, v14, v19

    if-lez v1, :cond_a

    goto :goto_a

    .line 345
    :cond_a
    sget-object v1, Lru/stalker/cop/CloudSaves;->gameAlive:Ljava/util/function/BooleanSupplier;

    if-eqz v1, :cond_b

    invoke-interface {v1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_a

    .line 346
    :cond_b
    iget-object v1, v2, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    move-object v0, v2

    iget-wide v2, v0, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    move-object/from16 v22, v8

    move-object v8, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/CloudSaves;->post(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;J[B[B)I

    move-result v1

    if-ltz v1, :cond_11

    const/16 v2, 0x193

    if-eq v1, v2, :cond_11

    const/16 v2, 0x194

    if-eq v1, v2, :cond_11

    const/16 v2, 0x1ad

    if-eq v1, v2, :cond_11

    const/16 v2, 0x1f4

    if-lt v1, v2, :cond_c

    goto :goto_b

    .line 349
    :cond_c
    iget-object v2, v8, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    invoke-static {v9, v2, v12}, Lru/stalker/cop/CloudSaves;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    or-int v16, v16, v2

    sub-long v2, v19, v14

    const/16 v4, 0xc8

    if-ne v1, v4, :cond_d

    add-int/lit8 v17, v17, 0x1

    :cond_d
    move-wide/from16 v19, v2

    goto :goto_9

    :cond_e
    :goto_7
    move-object/from16 v22, v8

    move-object v8, v2

    .line 340
    iget-object v1, v8, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    invoke-static {v9, v1, v12}, Lru/stalker/cop/CloudSaves;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    or-int v16, v16, v1

    goto :goto_9

    :cond_f
    :goto_8
    move-object/from16 v13, p2

    move-object/from16 v22, v8

    move/from16 v21, v15

    :goto_9
    add-int/lit8 v15, v21, 0x1

    move-wide/from16 v13, v19

    move-object/from16 v8, v22

    goto/16 :goto_3

    :cond_10
    :goto_a
    move-object/from16 v22, v8

    .line 354
    :cond_11
    :goto_b
    invoke-virtual {v9}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v6, v2}, Lru/stalker/cop/CloudSaves;->local(Ljava/util/List;Ljava/lang/String;)Lru/stalker/cop/CloudSaves$Local;

    move-result-object v2

    if-nez v2, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    move/from16 v16, v18

    goto :goto_c

    .line 355
    :cond_13
    invoke-interface/range {v22 .. v22}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz v16, :cond_14

    .line 356
    iget-object v2, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_14
    if-lez v17, :cond_15

    .line 357
    iget-object v0, v0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sent_at:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 358
    :cond_15
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v17
.end method

.method static uploadOne(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Local;)I
    .locals 13

    const-string v0, "link:"

    const-string v1, "sent_at:"

    const-string v2, "sent:"

    const/4 v3, -0x1

    .line 943
    :try_start_0
    iget-object v4, p1, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-static {v4}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v9

    .line 944
    iget-object v4, p1, Lru/stalker/cop/CloudSaves$Local;->path:Ljava/nio/file/Path;

    invoke-interface {v4}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v4

    iget-object v5, p1, Lru/stalker/cop/CloudSaves$Local;->raw:[B

    invoke-static {v5}, Lru/stalker/cop/CloudSaves;->thumbRaw([B)[B

    move-result-object v5

    invoke-static {v4, v5}, Lru/stalker/cop/CloudSaves;->child(Ljava/nio/file/Path;[B)Ljava/nio/file/Path;

    move-result-object v4

    const/4 v5, 0x0

    .line 945
    new-array v6, v5, [Ljava/nio/file/LinkOption;

    invoke-static {v4, v6}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {v4}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v6

    const-wide/32 v10, 0x200000

    cmp-long v6, v6, v10

    if-gtz v6, :cond_0

    invoke-static {v4}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    move-object v10, v4

    .line 949
    array-length v4, v9

    const/4 v6, 0x4

    if-lt v4, v6, :cond_4

    array-length v4, v9

    int-to-long v6, v4

    const-wide/32 v11, 0x1000000

    cmp-long v4, v6, v11

    if-gtz v4, :cond_4

    aget-byte v4, v9, v5

    const/4 v11, 0x1

    aget-byte v5, v9, v11

    and-int/2addr v4, v5

    const/4 v5, 0x2

    aget-byte v5, v9, v5

    and-int/2addr v4, v5

    const/4 v5, 0x3

    aget-byte v5, v9, v5

    and-int/2addr v4, v5

    if-eq v4, v3, :cond_1

    goto/16 :goto_1

    .line 950
    :cond_1
    iget-object v6, p1, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    iget-wide v7, p1, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    move-object v5, p0

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CloudSaves;->post(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;J[B[B)I

    move-result p0

    const/16 v3, 0xc8

    if-eq p0, v3, :cond_2

    const/16 v3, 0xcc

    if-ne p0, v3, :cond_3

    .line 953
    :cond_2
    :try_start_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    iget-object v6, v5, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "{}"

    invoke-interface {v4, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 954
    iget-object v4, p1, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    iget-wide v6, p1, Lru/stalker/cop/CloudSaves$Local;->size:J

    iget-wide v8, p1, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, v4, p1}, Lru/stalker/cop/CloudSaves;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    .line 955
    invoke-static {}, Lru/stalker/cop/CloudSaves;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v4, v5, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v2, v5, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v1, v5, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 956
    invoke-interface {p1, v0, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_3
    return p0

    :cond_4
    :goto_1
    const/16 p0, 0x19f

    return p0

    :catch_1
    return v3
.end method

.method static useGameDir(Landroid/content/Context;Ljava/io/File;)V
    .locals 1

    .line 825
    sget-object v0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lru/stalker/cop/CloudSaves;->app:Landroid/content/Context;

    :cond_0
    if-eqz p1, :cond_1

    .line 826
    sput-object p1, Lru/stalker/cop/CloudSaves;->gameDir:Ljava/io/File;

    :cond_1
    return-void
.end method

.method private static utf8([B)Z
    .locals 2

    .line 692
    :try_start_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 693
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static validName(Ljava/lang/String;)Z
    .locals 4

    .line 776
    sget-object v0, Lru/stalker/cop/CloudSaves;->NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 777
    :cond_0
    invoke-static {p0}, Lru/stalker/cop/CloudSaves;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 778
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method static when(J)Ljava/lang/String;
    .locals 8

    .line 800
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 801
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 802
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 803
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "HH:mm"

    invoke-direct {v3, v4, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    .line 804
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x6

    if-ne v5, v6, :cond_0

    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v6

    if-ne v5, v6, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u0441\u0435\u0433\u043e\u0434\u043d\u044f, "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v5, -0x1

    .line 805
    invoke-virtual {v2, v7, v5}, Ljava/util/Calendar;->add(II)V

    .line 806
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v6

    if-ne v5, v6, :cond_1

    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v5, v2, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u0432\u0447\u0435\u0440\u0430, "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 807
    :cond_1
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 808
    :goto_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    if-eqz v4, :cond_3

    const-string v2, "d MMMM"

    goto :goto_1

    :cond_3
    const-string v2, "d MMMM yyyy"

    :goto_1
    invoke-direct {v1, v2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
