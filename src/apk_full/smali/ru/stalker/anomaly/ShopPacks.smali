.class final Lru/stalker/anomaly/ShopPacks;
.super Ljava/lang/Object;
.source "ShopPacks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ShopPacks$Pack;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/lang/String; = "shop_packs.json"

.field private static final LOCKS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final SAFE_PATH:Ljava/lang/String; = "[A-Za-z0-9_.\\-/]+"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/ShopPacks;->LOCKS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 193
    sget-object v1, Lru/stalker/anomaly/ShopPacks;->LOCKS:Ljava/util/Map;

    monitor-enter v1

    .line 194
    :try_start_0
    iget-object v0, p2, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 195
    iget-object v0, p2, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v2, v0

    .line 196
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 197
    monitor-enter v2

    .line 198
    :try_start_1
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPacks;->installed(Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;)Z

    move-result v0

    if-eqz v0, :cond_1

    monitor-exit v2

    return-void

    .line 199
    :cond_1
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 200
    iget-object v0, p2, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v0, v0, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModDownload$Part;

    iget-object v1, v1, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v6, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 201
    :cond_2
    new-instance v3, Lru/stalker/anomaly/ModDownload;

    iget-object v5, p2, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    move-object v4, p1

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v3 .. v8}, Lru/stalker/anomaly/ModDownload;-><init>(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/Set;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {v3}, Lru/stalker/anomaly/ModDownload;->run()V

    .line 202
    iget-object p1, p2, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-static {v4, p1}, Lru/stalker/anomaly/ModDownload;->modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object p1

    .line 204
    new-instance p2, Ljava/io/File;

    const-string p3, ".xrignore"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    if-eqz p0, :cond_3

    .line 205
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModTrust;->record(Landroid/content/Context;Ljava/io/File;)V

    .line 206
    :cond_3
    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception v0

    move-object p0, v0

    .line 196
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 191
    :cond_4
    new-instance p0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string p1, "\u041d\u0435\u0442 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static icon(Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    .line 230
    iget-object v0, p1, Lru/stalker/anomaly/ShopPacks$Pack;->icon:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 232
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "packs"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 233
    new-instance p0, Ljava/io/File;

    iget-object v3, p1, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/anomaly/ShopPacks$Pack;->version:Ljava/lang/String;

    const-string v4, "[^A-Za-z0-9_.\\-]"

    const-string v5, "_"

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".png"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_8

    .line 237
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 238
    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 p2, 0x3a98

    .line 239
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 p2, 0x7530

    .line 240
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    :try_start_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    div-int/lit8 p2, p2, 0x64
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    .line 258
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v1

    .line 243
    :cond_2
    :try_start_3
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 244
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const v3, 0x8000

    .line 245
    :try_start_4
    new-array v3, v3, [B

    .line 247
    :cond_3
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    const/4 v5, 0x0

    .line 248
    invoke-virtual {p2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 249
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const/high16 v5, 0x400000

    if-le v4, v5, :cond_3

    if-eqz v0, :cond_1

    .line 251
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 252
    :cond_5
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 253
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 254
    :try_start_6
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 255
    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 256
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-nez p2, :cond_6

    goto :goto_0

    .line 258
    :cond_6
    :try_start_8
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 253
    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_a
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_2
    move-exception p0

    if-eqz v0, :cond_7

    .line 244
    :try_start_b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p2

    :try_start_c
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_2
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception p0

    .line 258
    :try_start_d
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 259
    throw p0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0

    :catch_0
    return-object v1

    .line 264
    :cond_8
    :goto_3
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_4
    return-object v1
.end method

.method static installed(Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    iget-object v1, p1, Lru/stalker/anomaly/ShopPacks$Pack;->dir:Ljava/lang/String;

    invoke-static {p0, v1}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    .line 181
    :cond_1
    iget-boolean v2, v1, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    return v3

    .line 182
    :cond_2
    iget-object v2, p1, Lru/stalker/anomaly/ShopPacks$Pack;->version:Ljava/lang/String;

    iget-object v1, v1, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 183
    :cond_3
    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDownload;->modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object p0

    const-string p1, ".xrignore"

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    xor-int/2addr p0, v3

    return p0

    :cond_4
    :goto_0
    return v0
.end method

.method static known(Ljava/io/File;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPacks$Pack;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 146
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "shop_packs.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    if-eqz v0, :cond_1

    .line 147
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x1b7740

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    goto :goto_2

    .line 150
    :cond_1
    :try_start_0
    const-string v1, "prices?pv=2"

    invoke-static {p0, v1}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v1

    .line 151
    invoke-virtual {v1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "anomaly"

    iget-object v3, v1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "game"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 152
    iget-object v1, v1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "dl"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_2

    .line 153
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    goto :goto_1

    :cond_2
    move-object v2, v1

    :goto_1
    invoke-static {p0, v2}, Lru/stalker/anomaly/ShopPacks;->saveCache(Ljava/io/File;Lorg/json/JSONArray;)V

    .line 154
    invoke-static {v1}, Lru/stalker/anomaly/ShopPacks;->parse(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_3
    :goto_2
    if-eqz v0, :cond_4

    .line 158
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 160
    :try_start_1
    new-instance p0, Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lru/stalker/anomaly/ShopPacks;->parse(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    .line 163
    :catch_1
    :cond_4
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static mb(J)Ljava/lang/String;
    .locals 2

    long-to-double p0, p0

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    cmpg-double v0, p0, v0

    if-gez v0, :cond_0

    .line 270
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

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

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u041c\u0411"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPacks$Pack;",
            ">;",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPacks$Pack;",
            ">;"
        }
    .end annotation

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 216
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ShopPacks$Pack;

    .line 217
    iget-object v3, v2, Lru/stalker/anomaly/ShopPacks$Pack;->dir:Ljava/lang/String;

    invoke-static {p0, v3}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    .line 218
    iget-boolean v6, v3, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    if-nez v6, :cond_2

    iget-object v6, v2, Lru/stalker/anomaly/ShopPacks$Pack;->version:Ljava/lang/String;

    iget-object v3, v3, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    move v3, v5

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    if-nez v3, :cond_4

    if-eqz p2, :cond_4

    .line 219
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_4

    .line 220
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 221
    const-string v7, "s"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6}, Lru/stalker/anomaly/ShopPacks;->of(Ljava/util/List;Ljava/lang/String;)Lru/stalker/anomaly/ShopPacks$Pack;

    move-result-object v6

    if-ne v6, v2, :cond_3

    invoke-static {p0, v2}, Lru/stalker/anomaly/ShopPacks;->installed(Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;)Z

    move-result v6

    if-nez v6, :cond_3

    move v3, v5

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    if-eqz v3, :cond_1

    .line 223
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    :goto_2
    return-object v0
.end method

.method static of(Ljava/util/List;Ljava/lang/String;)Lru/stalker/anomaly/ShopPacks$Pack;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPacks$Pack;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lru/stalker/anomaly/ShopPacks$Pack;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ShopPacks$Pack;

    iget-object v2, v1, Lru/stalker/anomaly/ShopPacks$Pack;->cat:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lru/stalker/anomaly/ShopPacks$Pack;->icon:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lru/stalker/anomaly/ShopPacks$Pack;->hit:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_2
    return-object v1

    :cond_3
    :goto_0
    return-object v0
.end method

.method static parse(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPacks$Pack;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 67
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_0
    if-eqz v0, :cond_d

    .line 68
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_d

    .line 69
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_0

    goto/16 :goto_5

    .line 71
    :cond_0
    new-instance v5, Lru/stalker/anomaly/ShopPacks$Pack;

    invoke-direct {v5}, Lru/stalker/anomaly/ShopPacks$Pack;-><init>()V

    .line 72
    const-string v6, "id"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    .line 73
    const-string v6, "version"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/anomaly/ShopPacks$Pack;->version:Ljava/lang/String;

    .line 74
    const-string v6, "title"

    iget-object v7, v5, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    .line 75
    const-string v6, "dir"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x5c

    const/16 v8, 0x2f

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/anomaly/ShopPacks$Pack;->dir:Ljava/lang/String;

    .line 76
    const-string v6, "hit"

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/anomaly/ShopPacks$Pack;->hit:Ljava/lang/String;

    .line 77
    const-string v6, "size"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v5, Lru/stalker/anomaly/ShopPacks$Pack;->size:J

    .line 78
    const-string v7, "base"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 79
    iget-object v8, v5, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    const-string v9, "[a-z0-9_]+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    iget-object v8, v5, Lru/stalker/anomaly/ShopPacks$Pack;->dir:Ljava/lang/String;

    const-string v9, "db/mobile_mods/[a-z0-9_]+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    const-string v8, "https://stalker-mobile.ru/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    goto/16 :goto_5

    .line 81
    :cond_1
    new-instance v8, Lru/stalker/anomaly/ModDownload$Mod;

    invoke-direct {v8}, Lru/stalker/anomaly/ModDownload$Mod;-><init>()V

    .line 82
    iget-object v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->id:Ljava/lang/String;

    iput-object v9, v8, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    .line 83
    iget-object v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    iput-object v9, v8, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    .line 84
    iget-object v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->version:Ljava/lang/String;

    iput-object v9, v8, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    .line 85
    iget-object v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->dir:Ljava/lang/String;

    iput-object v9, v8, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    .line 86
    const-string v9, "/"

    invoke-virtual {v7, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_1

    :cond_2
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_1
    iput-object v7, v8, Lru/stalker/anomaly/ModDownload$Mod;->base:Ljava/lang/String;

    .line 87
    iget-wide v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->size:J

    iput-wide v9, v8, Lru/stalker/anomaly/ModDownload$Mod;->size:J

    .line 88
    const-string v7, "stalker-mobile.ru"

    iput-object v7, v8, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    .line 89
    new-instance v7, Lru/stalker/anomaly/ModDownload$Part;

    invoke-direct {v7}, Lru/stalker/anomaly/ModDownload$Part;-><init>()V

    .line 90
    const-string v9, "main"

    iput-object v9, v7, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    .line 91
    iget-object v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    iput-object v9, v7, Lru/stalker/anomaly/ModDownload$Part;->title:Ljava/lang/String;

    const/4 v9, 0x1

    .line 92
    iput-boolean v9, v7, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    .line 93
    iput-boolean v9, v7, Lru/stalker/anomaly/ModDownload$Part;->def:Z

    .line 94
    const-string v9, "files"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v10, 0x0

    .line 95
    :goto_2
    const-string v11, "[A-Za-z0-9_.\\-/]+"

    const-string v12, ".."

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v10, v13, :cond_6

    .line 96
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_3

    move/from16 v16, v3

    goto :goto_3

    .line 98
    :cond_3
    new-instance v14, Lru/stalker/anomaly/ModDownload$FileEntry;

    invoke-direct {v14}, Lru/stalker/anomaly/ModDownload$FileEntry;-><init>()V

    .line 99
    const-string v15, "name"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    .line 100
    const-string v15, "path"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->path:Ljava/lang/String;

    move/from16 v16, v3

    .line 101
    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    .line 102
    const-string v2, "gz"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    .line 103
    const-string v2, "crc"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->crc:Ljava/lang/String;

    .line 104
    iget-object v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    const-string v3, "[A-Za-z0-9_.\\-]+\\.x?db[0-9a-z]?"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->name:Ljava/lang/String;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->path:Ljava/lang/String;

    invoke-virtual {v2, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->path:Ljava/lang/String;

    .line 105
    invoke-virtual {v2, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-wide v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->size:J

    const-wide/16 v11, 0x0

    cmp-long v2, v2, v11

    if-lez v2, :cond_5

    iget-wide v2, v14, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    cmp-long v2, v2, v11

    if-gtz v2, :cond_4

    goto :goto_3

    .line 106
    :cond_4
    iget-object v2, v7, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_3
    add-int/lit8 v10, v10, 0x1

    move/from16 v3, v16

    goto :goto_2

    :cond_6
    move/from16 v16, v3

    .line 108
    iget-object v2, v7, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    goto/16 :goto_6

    .line 109
    :cond_7
    iget-object v2, v8, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    iput-object v8, v5, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    .line 111
    const-string v2, "items"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 112
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 113
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 114
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_9

    goto :goto_4

    .line 116
    :cond_9
    const-string v7, "cat"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_a

    .line 118
    :try_start_0
    const-string v9, "s"

    invoke-virtual {v7, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    :catch_0
    iget-object v9, v5, Lru/stalker/anomaly/ShopPacks$Pack;->cat:Ljava/util/Map;

    invoke-interface {v9, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    :cond_a
    const-string v7, "icon"

    const-string v9, ""

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 122
    invoke-virtual {v6, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_8

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v9, ".png"

    invoke-virtual {v7, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v7, v5, Lru/stalker/anomaly/ShopPacks$Pack;->icon:Ljava/util/Map;

    iget-object v9, v8, Lru/stalker/anomaly/ModDownload$Mod;->base:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 124
    :cond_b
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_c
    :goto_5
    move/from16 v16, v3

    :goto_6
    add-int/lit8 v3, v16, 0x1

    goto/16 :goto_0

    :cond_d
    return-object v1
.end method

.method static saveCache(Ljava/io/File;Lorg/json/JSONArray;)V
    .locals 3

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 134
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 135
    new-instance v0, Ljava/io/File;

    const-string v1, "shop_packs.json.tmp"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 136
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    :try_start_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 138
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 140
    new-instance p1, Ljava/io/File;

    const-string v1, "shop_packs.json"

    invoke-direct {p1, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p0

    .line 136
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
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
    return-void
.end method
