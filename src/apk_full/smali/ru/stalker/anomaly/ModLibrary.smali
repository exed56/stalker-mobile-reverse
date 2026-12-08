.class final Lru/stalker/anomaly/ModLibrary;
.super Ljava/lang/Object;
.source "ModLibrary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModLibrary$Mod;,
        Lru/stalker/anomaly/ModLibrary$Entry;,
        Lru/stalker/anomaly/ModLibrary$Profile;
    }
.end annotation


# static fields
.field static final CP1251:Ljava/nio/charset/Charset;

.field static final IGNORE:Ljava/lang/String; = ".xrignore"

.field static final ORDER:Ljava/lang/String; = "load_order.txt"

.field private static final PREF_PROFILES:Ljava/lang/String; = "mod_profiles"


# instance fields
.field final gameDir:Ljava/io/File;

.field final mods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Mod;",
            ">;"
        }
    .end annotation
.end field

.field final root:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-string v0, "windows-1251"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .locals 3

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    .line 80
    iput-object p1, p0, Lru/stalker/anomaly/ModLibrary;->gameDir:Ljava/io/File;

    .line 81
    const-string v0, "db"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    invoke-static {p1, v0}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    :goto_0
    if-nez v2, :cond_1

    if-eqz p1, :cond_1

    .line 82
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 83
    :cond_1
    const-string p1, "mobile_mods"

    if-nez v2, :cond_2

    move-object v0, v1

    goto :goto_1

    :cond_2
    invoke-static {v2, p1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_3

    move-object v1, v0

    goto :goto_2

    :cond_3
    if-nez v2, :cond_4

    goto :goto_2

    .line 84
    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_2
    iput-object v1, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    .line 85
    invoke-virtual {p0}, Lru/stalker/anomaly/ModLibrary;->reload()V

    return-void
.end method

.method static activeKey(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 4

    .line 358
    const-string v0, "main"

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "mod_profiles"

    const-string v3, "{}"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "active"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method static archiveName(Ljava/lang/String;)Z
    .locals 1

    .line 89
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 90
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

.method static synthetic lambda$reload$0(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 114
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static profiles(Landroid/content/SharedPreferences;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;"
        }
    .end annotation

    .line 329
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 331
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "mod_profiles"

    const-string v4, "{}"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 332
    const-string p0, "list"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    move v2, v1

    :goto_0
    if-eqz p0, :cond_3

    .line 333
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 334
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 335
    new-instance v4, Lru/stalker/anomaly/ModLibrary$Profile;

    invoke-direct {v4}, Lru/stalker/anomaly/ModLibrary$Profile;-><init>()V

    .line 336
    const-string v5, "key"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    .line 337
    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    .line 338
    const-string v5, "ownSaves"

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, v4, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    .line 339
    const-string v5, "order"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    move v6, v1

    :goto_1
    if-eqz v5, :cond_0

    .line 340
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_0

    iget-object v7, v4, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 341
    :cond_0
    const-string v5, "enabled"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move v5, v1

    :goto_2
    if-eqz v3, :cond_1

    .line 342
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    iget-object v6, v4, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 343
    :cond_1
    iget-object v3, v4, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    const-string v5, "[a-z0-9_]+"

    invoke-virtual {v3, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v4, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 346
    :catch_0
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 347
    new-instance p0, Lru/stalker/anomaly/ModLibrary$Profile;

    invoke-direct {p0}, Lru/stalker/anomaly/ModLibrary$Profile;-><init>()V

    .line 348
    const-string v2, "main"

    iput-object v2, p0, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    .line 349
    const-string v2, "\u041e\u0441\u043d\u043e\u0432\u043d\u0430\u044f"

    iput-object v2, p0, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    .line 350
    iput-boolean v1, p0, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    .line 351
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    return-object v0
.end method

.method static read(Lru/stalker/anomaly/ModLibrary$Entry;I)[B
    .locals 6

    .line 315
    iget-boolean v0, p0, Lru/stalker/anomaly/ModLibrary$Entry;->packed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-wide v2, p0, Lru/stalker/anomaly/ModLibrary$Entry;->size:J

    int-to-long v4, p1

    cmp-long p1, v2, v4

    if-lez p1, :cond_0

    goto :goto_1

    .line 316
    :cond_0
    :try_start_0
    new-instance p1, Ljava/io/RandomAccessFile;

    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary$Entry;->archive:Ljava/io/File;

    const-string v2, "r"

    invoke-direct {p1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 317
    :try_start_1
    iget-wide v2, p0, Lru/stalker/anomaly/ModLibrary$Entry;->size:J

    long-to-int v0, v2

    new-array v0, v0, [B

    .line 318
    iget-wide v2, p0, Lru/stalker/anomaly/ModLibrary$Entry;->offset:J

    invoke-virtual {p1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 319
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    :try_start_2
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 316
    :try_start_3
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_1
    :goto_1
    return-object v1
.end method

.method static readIndex(Ljava/io/File;Ljava/util/List;)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 268
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 269
    :try_start_0
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const/16 v4, 0x8

    .line 270
    new-array v5, v4, [B

    const-wide/16 v8, 0x0

    :goto_0
    const-wide/16 v10, 0x8

    add-long v12, v8, v10

    cmp-long v12, v12, v2

    if-gtz v12, :cond_9

    .line 272
    invoke-virtual {v1, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 273
    invoke-virtual {v1, v5}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v12, 0x0

    .line 274
    invoke-static {v5, v12}, Lru/stalker/anomaly/ModLibrary;->u32([BI)J

    move-result-wide v13

    const/4 v15, 0x4

    const-wide/16 v16, 0x0

    invoke-static {v5, v15}, Lru/stalker/anomaly/ModLibrary;->u32([BI)J

    move-result-wide v6

    const-wide/32 v18, 0x7fffffff

    and-long v18, v13, v18

    const-wide/16 v20, 0x1

    cmp-long v15, v18, v20

    if-nez v15, :cond_8

    const-wide v2, 0x80000000L

    and-long/2addr v2, v13

    cmp-long v2, v2, v16

    if-nez v2, :cond_7

    const-wide/32 v2, 0x4000000

    cmp-long v2, v6, v2

    if-gtz v2, :cond_6

    long-to-int v2, v6

    .line 278
    new-array v3, v2, [B

    .line 279
    invoke-virtual {v1, v3}, Ljava/io/RandomAccessFile;->readFully([B)V

    move v5, v12

    :goto_1
    add-int/lit8 v6, v5, 0x2

    if-gt v6, v2, :cond_5

    .line 282
    aget-byte v7, v3, v5

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v8, v5, 0x1

    aget-byte v8, v3, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v4

    or-int/2addr v7, v8

    const/16 v8, 0x10

    if-lt v7, v8, :cond_5

    add-int v8, v6, v7

    if-le v8, v2, :cond_0

    goto/16 :goto_5

    .line 285
    :cond_0
    invoke-static {v3, v6}, Lru/stalker/anomaly/ModLibrary;->u32([BI)J

    move-result-wide v9

    add-int/lit8 v6, v5, 0x6

    invoke-static {v3, v6}, Lru/stalker/anomaly/ModLibrary;->u32([BI)J

    move-result-wide v13

    add-int/lit8 v6, v5, 0xa

    move v11, v5

    .line 286
    invoke-static {v3, v6}, Lru/stalker/anomaly/ModLibrary;->u32([BI)J

    move-result-wide v4

    long-to-int v4, v4

    add-int/lit8 v7, v7, -0x10

    .line 288
    new-instance v5, Ljava/lang/String;

    add-int/lit8 v6, v11, 0xe

    sget-object v11, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v5, v3, v6, v7, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    add-int/2addr v6, v7

    .line 289
    invoke-static {v3, v6}, Lru/stalker/anomaly/ModLibrary;->u32([BI)J

    move-result-wide v6

    .line 291
    const-string v11, "\\"

    invoke-virtual {v5, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    const-string v11, "/"

    invoke-virtual {v5, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    cmp-long v11, v9, v16

    if-nez v11, :cond_1

    cmp-long v11, v6, v16

    if-nez v11, :cond_1

    const/16 v11, 0x2e

    invoke-virtual {v5, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-gez v11, :cond_1

    goto :goto_3

    .line 292
    :cond_1
    new-instance v11, Lru/stalker/anomaly/ModLibrary$Entry;

    invoke-direct {v11}, Lru/stalker/anomaly/ModLibrary$Entry;-><init>()V

    const/16 v12, 0x5c

    const/16 v15, 0x2f

    .line 293
    invoke-virtual {v5, v12, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    .line 294
    iget-object v5, v11, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    const-string v12, "gamedata/"

    invoke-virtual {v5, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v11, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    const/16 v12, 0x9

    invoke-virtual {v5, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v11, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    .line 295
    :cond_2
    iput-wide v9, v11, Lru/stalker/anomaly/ModLibrary$Entry;->size:J

    .line 296
    iput-wide v6, v11, Lru/stalker/anomaly/ModLibrary$Entry;->offset:J

    .line 297
    iput v4, v11, Lru/stalker/anomaly/ModLibrary$Entry;->crc:I

    cmp-long v4, v13, v9

    if-eqz v4, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    .line 298
    :goto_2
    iput-boolean v4, v11, Lru/stalker/anomaly/ModLibrary$Entry;->packed:Z

    .line 299
    iput-object v0, v11, Lru/stalker/anomaly/ModLibrary$Entry;->archive:Ljava/io/File;

    move-object/from16 v4, p1

    .line 300
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :cond_4
    :goto_3
    move-object/from16 v4, p1

    :goto_4
    move v5, v8

    const/16 v4, 0x8

    const/4 v12, 0x0

    goto/16 :goto_1

    .line 306
    :cond_5
    :goto_5
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-void

    .line 277
    :cond_6
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0431\u043e\u043b\u044c\u0448\u0435 64 \u041c\u0411"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0441\u0436\u0430\u0442\u043e\u0435 \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_8
    move-object/from16 v4, p1

    add-long/2addr v6, v10

    add-long/2addr v8, v6

    const/16 v4, 0x8

    goto/16 :goto_0

    .line 306
    :cond_9
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 268
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v2
.end method

.method static saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 366
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 367
    const-string v1, "active"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 368
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 369
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModLibrary$Profile;

    .line 370
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 371
    const-string v3, "key"

    iget-object v4, v1, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 372
    const-string v3, "name"

    iget-object v4, v1, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 373
    const-string v3, "ownSaves"

    iget-boolean v4, v1, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 374
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 375
    iget-object v4, v1, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 376
    :cond_0
    const-string v4, "order"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 377
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 378
    iget-object v1, v1, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_2

    .line 379
    :cond_1
    const-string v1, "enabled"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 380
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 382
    :cond_2
    const-string p1, "list"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 383
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "mod_profiles"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static slug(Ljava/lang/String;)Ljava/lang/String;
    .locals 35

    .line 453
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 454
    const-string v32, "\u044e"

    const-string v33, "\u044f"

    const-string v1, "\u0430"

    const-string v2, "\u0431"

    const-string v3, "\u0432"

    const-string v4, "\u0433"

    const-string v5, "\u0434"

    const-string v6, "\u0435"

    const-string v7, "\u0451"

    const-string v8, "\u0436"

    const-string v9, "\u0437"

    const-string v10, "\u0438"

    const-string v11, "\u0439"

    const-string v12, "\u043a"

    const-string v13, "\u043b"

    const-string v14, "\u043c"

    const-string v15, "\u043d"

    const-string v16, "\u043e"

    const-string v17, "\u043f"

    const-string v18, "\u0440"

    const-string v19, "\u0441"

    const-string v20, "\u0442"

    const-string v21, "\u0443"

    const-string v22, "\u0444"

    const-string v23, "\u0445"

    const-string v24, "\u0446"

    const-string v25, "\u0447"

    const-string v26, "\u0448"

    const-string v27, "\u0449"

    const-string v28, "\u044a"

    const-string v29, "\u044b"

    const-string v30, "\u044c"

    const-string v31, "\u044d"

    filled-new-array/range {v1 .. v33}, [Ljava/lang/String;

    move-result-object v1

    .line 456
    const-string v33, "yu"

    const-string v34, "ya"

    const-string v2, "a"

    const-string v3, "b"

    const-string v4, "v"

    const-string v5, "g"

    const-string v6, "d"

    const-string v7, "e"

    const-string v8, "e"

    const-string v9, "zh"

    const-string v10, "z"

    const-string v11, "i"

    const-string v12, "y"

    const-string v13, "k"

    const-string v14, "l"

    const-string v15, "m"

    const-string v16, "n"

    const-string v17, "o"

    const-string v18, "p"

    const-string v19, "r"

    const-string v20, "s"

    const-string v21, "t"

    const-string v22, "u"

    const-string v23, "f"

    const-string v24, "h"

    const-string v25, "c"

    const-string v26, "ch"

    const-string v27, "sh"

    const-string v28, "sch"

    const-string v29, ""

    const-string v30, "y"

    const-string v31, ""

    const-string v32, "e"

    filled-new-array/range {v2 .. v34}, [Ljava/lang/String;

    move-result-object v2

    .line 458
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    .line 459
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    add-int/lit8 v6, v5, 0x1

    .line 460
    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/4 v7, -0x1

    move v8, v4

    :goto_1
    const/16 v9, 0x21

    if-ge v8, v9, :cond_1

    .line 462
    aget-object v9, v1, v8

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    move v7, v8

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    if-ltz v7, :cond_2

    .line 463
    aget-object v5, v2, v7

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 464
    :cond_2
    const-string v7, "[a-z0-9]"

    invoke-virtual {v5, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 465
    :cond_3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_4

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    const/16 v7, 0x5f

    if-eq v5, v7, :cond_4

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    :goto_2
    move v5, v6

    goto :goto_0

    .line 467
    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "^_+|_+$"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 468
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x20

    if-le v1, v3, :cond_6

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_+$"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 469
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "mod"

    :cond_7
    return-object v0
.end method

.method private static stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J
    .locals 7

    .line 147
    iget-object p0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    const-wide/16 v3, 0x1f

    mul-long/2addr v0, v3

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x7

    mul-long/2addr v3, v5

    add-long/2addr v0, v3

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method static u32([BI)J
    .locals 7

    .line 310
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


# virtual methods
.method allOff()Z
    .locals 3

    .line 204
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    const-string v2, ".xrignore"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method capture(Lru/stalker/anomaly/ModLibrary$Profile;)V
    .locals 4

    .line 389
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 390
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 391
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 392
    iget-object v2, p1, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    iget-object v3, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 393
    iget-boolean v2, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v2, :cond_0

    iget-object v2, p1, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    iget-object v1, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method enabled()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Mod;",
            ">;"
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 221
    invoke-virtual {p0}, Lru/stalker/anomaly/ModLibrary;->allOff()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 222
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-boolean v3, v2, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;
    .locals 3

    .line 227
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method freeId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 474
    invoke-static {p1}, Lru/stalker/anomaly/ModLibrary;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "u_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    move-object v1, p1

    .line 476
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method index(Lru/stalker/anomaly/ModLibrary$Mod;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModLibrary$Mod;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Entry;",
            ">;"
        }
    .end annotation

    .line 247
    invoke-static {p1}, Lru/stalker/anomaly/ModLibrary;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v0

    .line 248
    iget-object v2, p1, Lru/stalker/anomaly/ModLibrary$Mod;->index:Ljava/util/List;

    if-eqz v2, :cond_0

    iget-wide v2, p1, Lru/stalker/anomaly/ModLibrary$Mod;->indexStamp:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_0

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->index:Ljava/util/List;

    return-object p1

    .line 249
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 250
    iget-object v3, p1, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 252
    :try_start_0
    invoke-static {v4, v2}, Lru/stalker/anomaly/ModLibrary;->readIndex(Ljava/io/File;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v5

    .line 254
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ModLibrary"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 257
    :cond_1
    iput-object v2, p1, Lru/stalker/anomaly/ModLibrary$Mod;->index:Ljava/util/List;

    .line 258
    iput-wide v0, p1, Lru/stalker/anomaly/ModLibrary$Mod;->indexStamp:J

    return-object v2
.end method

.method move(Lru/stalker/anomaly/ModLibrary$Mod;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 195
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-ne v0, p2, :cond_1

    :goto_0
    return-void

    .line 197
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 198
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 199
    invoke-virtual {p0}, Lru/stalker/anomaly/ModLibrary;->saveOrder()V

    return-void
.end method

.method profileSaves(Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 402
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lru/stalker/anomaly/ModLibrary;->gameDir:Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "mod_profiles"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/savedgames"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method readOrder()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 153
    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-nez v1, :cond_0

    goto :goto_1

    .line 154
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    const-string v3, "load_order.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 155
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 157
    :cond_1
    :try_start_0
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 158
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 159
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_3
    :goto_1
    return-object v0
.end method

.method reload()V
    .locals 19

    move-object/from16 v0, p0

    .line 94
    const-string v1, ""

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 95
    iget-object v3, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v5, v4, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 96
    :cond_0
    iget-object v3, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 97
    iget-object v3, v0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-eqz v3, :cond_d

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_8

    .line 98
    :cond_1
    iget-object v3, v0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_2

    goto/16 :goto_8

    .line 100
    :cond_2
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 101
    array-length v5, v3

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_a

    aget-object v8, v3, v7

    .line 102
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-nez v9, :cond_3

    :goto_2
    move/from16 v16, v7

    goto/16 :goto_5

    .line 103
    :cond_3
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 104
    const-string v10, "[a-z0-9_]+"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_2

    .line 105
    :cond_4
    new-instance v10, Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-direct {v10}, Lru/stalker/anomaly/ModLibrary$Mod;-><init>()V

    .line 106
    iput-object v9, v10, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    .line 107
    iput-object v8, v10, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    .line 108
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_6

    .line 109
    array-length v12, v11

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v12, :cond_6

    aget-object v14, v11, v13

    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lru/stalker/anomaly/ModLibrary;->archiveName(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_5

    .line 110
    iget-object v15, v10, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    invoke-interface {v15, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v16, v7

    .line 111
    iget-wide v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->size:J

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v17

    add-long v6, v6, v17

    iput-wide v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->size:J

    goto :goto_4

    :cond_5
    move/from16 v16, v7

    :goto_4
    add-int/lit8 v13, v13, 0x1

    move/from16 v7, v16

    goto :goto_3

    :cond_6
    move/from16 v16, v7

    .line 113
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    goto/16 :goto_5

    .line 114
    :cond_7
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    new-instance v7, Lru/stalker/anomaly/ModLibrary$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lru/stalker/anomaly/ModLibrary$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v6, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 115
    new-instance v6, Ljava/io/File;

    const-string v7, ".xrignore"

    invoke-direct {v6, v8, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    iput-boolean v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    .line 116
    new-instance v6, Ljava/io/File;

    const-string v7, ".mod.json"

    invoke-direct {v6, v8, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 117
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 119
    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v6

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v6, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v7, v10, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    .line 120
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    const-string v7, "title"

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->title:Ljava/lang/String;

    .line 121
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    const-string v7, "version"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->version:Ljava/lang/String;

    .line 122
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    const-string v7, "local"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    .line 123
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    const-string v7, "source"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->source:Ljava/lang/String;

    .line 124
    iget-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    const-string v7, "author"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->author:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    :catch_0
    :cond_8
    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModLibrary$Mod;

    if-eqz v6, :cond_9

    .line 128
    iget-object v7, v6, Lru/stalker/anomaly/ModLibrary$Mod;->index:Ljava/util/List;

    if-eqz v7, :cond_9

    iget-wide v7, v6, Lru/stalker/anomaly/ModLibrary$Mod;->indexStamp:J

    invoke-static {v10}, Lru/stalker/anomaly/ModLibrary;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v11

    cmp-long v7, v7, v11

    if-nez v7, :cond_9

    .line 129
    iget-object v7, v6, Lru/stalker/anomaly/ModLibrary$Mod;->index:Ljava/util/List;

    iput-object v7, v10, Lru/stalker/anomaly/ModLibrary$Mod;->index:Ljava/util/List;

    .line 130
    iget-wide v6, v6, Lru/stalker/anomaly/ModLibrary$Mod;->indexStamp:J

    iput-wide v6, v10, Lru/stalker/anomaly/ModLibrary$Mod;->indexStamp:J

    .line 132
    :cond_9
    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    add-int/lit8 v7, v16, 0x1

    goto/16 :goto_1

    .line 135
    :cond_a
    invoke-virtual {v0}, Lru/stalker/anomaly/ModLibrary;->readOrder()Ljava/util/List;

    move-result-object v1

    .line 136
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 137
    invoke-interface {v4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    if-eqz v2, :cond_b

    .line 138
    iget-object v3, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 140
    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 141
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 142
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_d
    :goto_8
    return-void
.end method

.method remove(Lru/stalker/anomaly/ModLibrary$Mod;)Z
    .locals 5

    .line 233
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-eqz v0, :cond_3

    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 234
    :cond_0
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 235
    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_2

    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 236
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 237
    :cond_2
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    .line 238
    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 239
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ModLibrary;->saveOrder()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method saveOrder()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_1

    .line 169
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 171
    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 172
    :cond_1
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    const-string v3, "load_order.txt.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 173
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 174
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 176
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    const-string v3, "load_order.txt"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_1
    return-void

    :cond_2
    new-instance v1, Ljava/io/IOException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0438\u0441\u0430\u0442\u044c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_0
    move-exception v0

    .line 173
    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
.end method

.method savesDir()Ljava/io/File;
    .locals 4

    .line 398
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModLibrary;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "savedgames"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method setAllOff(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-nez v0, :cond_0

    goto :goto_1

    .line 210
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 211
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    const-string v2, ".xrignore"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 212
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 213
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 214
    :try_start_0
    const-string v0, "\u0432\u0441\u0435 \u043c\u043e\u0434\u044b \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u044b \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435\n"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 215
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    .line 213
    :try_start_1
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0

    :cond_1
    if-nez p1, :cond_3

    .line 216
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0434\u044b"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    return-void
.end method

.method setEnabled(Lru/stalker/anomaly/ModLibrary$Mod;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    const-string v2, ".xrignore"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 183
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 184
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    .line 185
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 186
    :try_start_0
    const-string v0, "\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430\n"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 187
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 185
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1

    .line 189
    :cond_2
    :goto_1
    iput-boolean p2, p1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    return-void
.end method

.method switchProfile(Lru/stalker/anomaly/ModLibrary$Profile;Lru/stalker/anomaly/ModLibrary$Profile;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 410
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModLibrary;->capture(Lru/stalker/anomaly/ModLibrary$Profile;)V

    .line 411
    iget-boolean v0, p1, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    if-nez v0, :cond_0

    iget-boolean v0, p2, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    if-eqz v0, :cond_7

    .line 413
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ModLibrary;->savesDir()Ljava/io/File;

    move-result-object v0

    .line 414
    iget-object v1, p1, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModLibrary;->profileSaves(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 415
    iget-object v2, p2, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModLibrary;->profileSaves(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 417
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 418
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 420
    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "savedgames-"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 421
    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/io/IOException;

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043f\u0430\u043f\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439 \u0441\u0431\u043e\u0440\u043a\u0438 \u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00bb \u0437\u0430\u043d\u044f\u0442\u0430"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 423
    :cond_2
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    const-string v4, "\u00bb"

    if-eqz v3, :cond_4

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/io/IOException;

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0431\u0440\u0430\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0441\u0431\u043e\u0440\u043a\u0438 \u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 424
    :cond_4
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 425
    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_2

    .line 427
    :cond_5
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 428
    new-instance p1, Ljava/io/IOException;

    iget-object p2, p2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0434\u043e\u0441\u0442\u0430\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0441\u0431\u043e\u0440\u043a\u0438 \u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 432
    :cond_6
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 436
    :cond_7
    :goto_2
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 437
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 438
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 439
    iget-object v1, p2, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 440
    invoke-interface {p1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    if-eqz v2, :cond_9

    .line 441
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 443
    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 444
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 445
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 446
    :cond_b
    iget-object p1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 447
    iget-object p1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 448
    iget-object p1, p0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v1, p2, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    iget-object v2, v0, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ModLibrary;->setEnabled(Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    goto :goto_6

    .line 449
    :cond_c
    invoke-virtual {p0}, Lru/stalker/anomaly/ModLibrary;->saveOrder()V

    return-void
.end method
