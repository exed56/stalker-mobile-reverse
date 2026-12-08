.class final Lru/stalker/anomaly/Lang;
.super Ljava/lang/Object;
.source "Lang.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/Lang$Builder;
    }
.end annotation


# static fields
.field static final KEEP:Ljava/lang/Object;

.field private static final RU:Ljava/util/Locale;

.field private static final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile english:Z

.field private static pieces:[[Ljava/lang/String;

.field private static piecesUp:[[Ljava/lang/String;

.field private static final shown:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/widget/TextView;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private static whole:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static wholeUp:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetenglish()Z
    .locals 1

    sget-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smwalk(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/Lang;->walk(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 31
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/Lang;->shown:Ljava/util/WeakHashMap;

    .line 46
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lru/stalker/anomaly/Lang;->RU:Ljava/util/Locale;

    .line 87
    new-instance v0, Lru/stalker/anomaly/Lang$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x100

    invoke-direct {v0, v3, v1, v2}, Lru/stalker/anomaly/Lang$1;-><init>(IFZ)V

    sput-object v0, Lru/stalker/anomaly/Lang;->cache:Ljava/util/LinkedHashMap;

    .line 159
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lru/stalker/anomaly/Lang;->KEEP:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cyrillic(Ljava/lang/CharSequence;)Z
    .locals 5

    .line 80
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 81
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0x400

    if-lt v3, v4, :cond_0

    const/16 v4, 0x4ff

    if-gt v3, v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method static english()Z
    .locals 1

    .line 42
    sget-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    return v0
.end method

.method static init(Landroid/content/Context;)V
    .locals 3

    .line 37
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "game_lang"

    const-string v2, "rus"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 38
    const-string v1, "eng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    .line 39
    sget-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    if-eqz v0, :cond_0

    sget-object v0, Lru/stalker/anomaly/Lang;->whole:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-static {p0}, Lru/stalker/anomaly/Lang;->load(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$load$0([Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    .line 71
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method static synthetic lambda$load$1([Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    .line 72
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private static letter(C)Z
    .locals 1

    const/16 v0, 0x400

    if-lt p0, v0, :cond_0

    const/16 v0, 0x4ff

    if-le p0, v0, :cond_1

    .line 117
    :cond_0
    invoke-static {p0}, Ljava/lang/Character;->isLetter(C)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static declared-synchronized load(Landroid/content/Context;)V
    .locals 11

    const-class v0, Lru/stalker/anomaly/Lang;

    monitor-enter v0

    .line 49
    :try_start_0
    sget-object v1, Lru/stalker/anomaly/Lang;->whole:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 50
    :cond_0
    :try_start_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 51
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v5, 0x0

    .line 52
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v6, "anomaly/i18n/en.json"

    invoke-virtual {p0, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 53
    :try_start_3
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v7, 0x10000

    .line 54
    new-array v7, v7, [B

    .line 55
    :goto_0
    invoke-virtual {p0, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_1

    invoke-virtual {v6, v7, v5, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 56
    :cond_1
    new-instance v7, Lorg/json/JSONObject;

    const-string v8, "UTF-8"

    invoke-virtual {v6, v8}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-virtual {v7}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 58
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 59
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_1

    .line 60
    :cond_3
    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    sget-object v10, Lru/stalker/anomaly/Lang;->RU:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 63
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 64
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 65
    invoke-interface {v2, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    filled-new-array {v10, v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_4
    if-eqz p0, :cond_6

    .line 69
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception v6

    if-eqz p0, :cond_5

    .line 52
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v6, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 71
    :catch_0
    :cond_6
    :goto_3
    :try_start_7
    new-instance p0, Lru/stalker/anomaly/Lang$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lru/stalker/anomaly/Lang$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 72
    new-instance p0, Lru/stalker/anomaly/Lang$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lru/stalker/anomaly/Lang$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 73
    new-array p0, v5, [[Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Ljava/lang/String;

    sput-object p0, Lru/stalker/anomaly/Lang;->pieces:[[Ljava/lang/String;

    .line 74
    new-array p0, v5, [[Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Ljava/lang/String;

    sput-object p0, Lru/stalker/anomaly/Lang;->piecesUp:[[Ljava/lang/String;

    .line 75
    sput-object v2, Lru/stalker/anomaly/Lang;->wholeUp:Ljava/util/Map;

    .line 76
    sput-object v1, Lru/stalker/anomaly/Lang;->whole:Ljava/util/Map;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 77
    monitor-exit v0

    return-void

    :catchall_2
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p0
.end method

.method private static replacePieces(Landroid/text/SpannableStringBuilder;[[Ljava/lang/String;)V
    .locals 12

    .line 122
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    aget-object v3, p1, v2

    .line 123
    aget-object v4, v3, v1

    .line 124
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 125
    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 126
    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Lru/stalker/anomaly/Lang;->letter(C)Z

    move-result v7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lru/stalker/anomaly/Lang;->letter(C)Z

    move-result v8

    :goto_1
    if-ltz v6, :cond_3

    .line 128
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v10, v6

    if-eqz v7, :cond_0

    if-eqz v6, :cond_0

    add-int/lit8 v11, v6, -0x1

    .line 129
    invoke-virtual {v5, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Lru/stalker/anomaly/Lang;->letter(C)Z

    move-result v11

    if-nez v11, :cond_1

    :cond_0
    if-eqz v8, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_2

    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Lru/stalker/anomaly/Lang;->letter(C)Z

    move-result v11

    if-nez v11, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 135
    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    goto :goto_1

    .line 131
    :cond_2
    :goto_2
    aget-object v5, v3, v9

    invoke-virtual {p0, v6, v10, v5}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 132
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 133
    aget-object v10, v3, v9

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v6, v10

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    goto :goto_1

    .line 138
    :cond_3
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_3
    return-void
.end method

.method static t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 2

    .line 103
    sget-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    if-eqz v0, :cond_4

    if-eqz p0, :cond_4

    sget-object v0, Lru/stalker/anomaly/Lang;->whole:Ljava/util/Map;

    if-eqz v0, :cond_4

    invoke-static {p0}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 105
    instance-of v1, p0, Landroid/text/Spanned;

    if-nez v1, :cond_2

    .line 106
    sget-object v1, Lru/stalker/anomaly/Lang;->whole:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_1

    .line 107
    sget-object v1, Lru/stalker/anomaly/Lang;->wholeUp:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    :cond_1
    if-eqz v1, :cond_2

    return-object v1

    .line 110
    :cond_2
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 111
    sget-object p0, Lru/stalker/anomaly/Lang;->pieces:[[Ljava/lang/String;

    invoke-static {v0, p0}, Lru/stalker/anomaly/Lang;->replacePieces(Landroid/text/SpannableStringBuilder;[[Ljava/lang/String;)V

    .line 112
    invoke-static {v0}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lru/stalker/anomaly/Lang;->piecesUp:[[Ljava/lang/String;

    invoke-static {v0, p0}, Lru/stalker/anomaly/Lang;->replacePieces(Landroid/text/SpannableStringBuilder;[[Ljava/lang/String;)V

    :cond_3
    return-object v0

    :cond_4
    :goto_0
    return-object p0
.end method

.method static t(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 92
    sget-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    if-eqz v0, :cond_2

    if-eqz p0, :cond_2

    sget-object v0, Lru/stalker/anomaly/Lang;->whole:Ljava/util/Map;

    if-eqz v0, :cond_2

    invoke-static {p0}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    sget-object v0, Lru/stalker/anomaly/Lang;->cache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 94
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 95
    monitor-exit v0

    return-object v1

    .line 96
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 97
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    monitor-enter v0

    :try_start_1
    invoke-virtual {v0, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 96
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method static toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    .locals 0

    .line 143
    invoke-static {p1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    return-object p0
.end method

.method private static walk(Landroid/view/View;)V
    .locals 5

    .line 162
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lru/stalker/anomaly/Lang;->KEEP:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    goto/16 :goto_1

    .line 163
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 164
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 165
    invoke-virtual {v0}, Landroid/widget/TextView;->getHint()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 166
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 167
    :cond_1
    instance-of v1, p0, Landroid/widget/EditText;

    if-nez v1, :cond_3

    .line 168
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 169
    sget-object v2, Lru/stalker/anomaly/Lang;->shown:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v1, v3, :cond_3

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 170
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 171
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    :cond_2
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 176
    invoke-static {v0}, Lru/stalker/anomaly/Lang;->cyrillic(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    .line 177
    :cond_4
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    .line 178
    check-cast p0, Landroid/view/ViewGroup;

    .line 179
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->walk(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return-void
.end method

.method static watch(Landroid/view/View;)V
    .locals 2

    .line 148
    sget-boolean v0, Lru/stalker/anomaly/Lang;->english:Z

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/Lang$2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/Lang$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 155
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->walk(Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method
