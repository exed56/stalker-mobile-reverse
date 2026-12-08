.class final Lru/stalker/anomaly/ModImport;
.super Ljava/lang/Object;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModImport$Archive;,
        Lru/stalker/anomaly/ModImport$Item;,
        Lru/stalker/anomaly/ModImport$Option;,
        Lru/stalker/anomaly/ModImport$StopDecode;,
        Lru/stalker/anomaly/ModImport$Result;,
        Lru/stalker/anomaly/ModImport$Progress;,
        Lru/stalker/anomaly/ModImport$DbWriter;,
        Lru/stalker/anomaly/ModImport$ChunkFeeder;,
        Lru/stalker/anomaly/ModImport$DdsCap;
    }
.end annotation


# static fields
.field private static final CAP:I = 0x800

.field private static final MAIN:Ljava/util/regex/Pattern;

.field private static final PART_LIMIT:J = 0x713fb300L

.field private static final TEXT_LIMIT:I = 0x400000

.field private static final TOP:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smle([BII)J
    .locals 0

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smtextual(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/ModImport;->textual(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 51
    const-string v8, "levels"

    const-string v9, "ai"

    const-string v0, "configs"

    const-string v1, "scripts"

    const-string v2, "textures"

    const-string v3, "meshes"

    const-string v4, "sounds"

    const-string v5, "anims"

    const-string v6, "shaders"

    const-string v7, "spawns"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModImport;->TOP:[Ljava/lang/String;

    .line 323
    const-string v0, "(?i)^(0+[ ._-]|00|main|core|base|required|\u043e\u0441\u043d\u043e\u0432)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModImport;->MAIN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\\s*=\\s*\"([^\"]*)\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 495
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method static cleanTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 154
    const-string v0, "\\.(zip|7z|rar)$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(?i)\\.(zip|7z)$"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5f

    const/16 v1, 0x20

    .line 155
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 156
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u041c\u043e\u0439 \u043c\u043e\u0434"

    :cond_0
    return-object p0
.end method

.method private static decode([B)Ljava/lang/String;
    .locals 6

    .line 499
    array-length v0, p0

    const/4 v1, 0x1

    const/16 v2, 0xfe

    const/4 v3, 0x0

    const/16 v4, 0xff

    const/4 v5, 0x2

    if-lt v0, v5, :cond_0

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    if-ne v0, v4, :cond_0

    aget-byte v0, p0, v1

    and-int/2addr v0, v4

    if-ne v0, v2, :cond_0

    new-instance v0, Ljava/lang/String;

    array-length v1, p0

    sub-int/2addr v1, v5

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v5, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    .line 500
    :cond_0
    array-length v0, p0

    if-lt v0, v5, :cond_1

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    if-ne v0, v2, :cond_1

    aget-byte v0, p0, v1

    and-int/2addr v0, v4

    if-ne v0, v4, :cond_1

    new-instance v0, Ljava/lang/String;

    array-length v1, p0

    sub-int/2addr v1, v5

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v5, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    .line 501
    :cond_1
    array-length v0, p0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_2

    aget-byte v0, p0, v3

    and-int/2addr v0, v4

    const/16 v2, 0xef

    if-ne v0, v2, :cond_2

    new-instance v0, Ljava/lang/String;

    array-length v2, p0

    sub-int/2addr v2, v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    .line 502
    :cond_2
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static decodeSevenFolder(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/SevenZip$Folder;Ljava/util/List;Lru/stalker/anomaly/ModImport$DbWriter;Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModImport$Progress;[JJ)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModImport$Archive;",
            "Lru/stalker/anomaly/SevenZip$Folder;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Option;",
            ">;",
            "Lru/stalker/anomaly/ModImport$DbWriter;",
            "Lru/stalker/anomaly/ModImport$Result;",
            "Lru/stalker/anomaly/ModImport$Progress;",
            "[JJ)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v6, p4

    .line 977
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 978
    iget-object v2, v0, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/SevenZip$Entry;

    iget-boolean v4, v3, Lru/stalker/anomaly/SevenZip$Entry;->dir:Z

    if-nez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 979
    :cond_1
    new-instance v2, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v2, 0x1

    .line 980
    new-array v7, v2, [I

    .line 981
    new-instance v8, Lru/stalker/anomaly/ModImport$ChunkFeeder;

    const/4 v2, 0x0

    invoke-direct {v8, v2}, Lru/stalker/anomaly/ModImport$ChunkFeeder;-><init>(Lru/stalker/anomaly/ModImport-IA;)V

    .line 983
    new-instance v9, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;

    move-object/from16 v3, p0

    move-object/from16 v10, p5

    invoke-direct {v2, v0, v3, v10, v8}, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/SevenZip$Folder;Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Progress;Lru/stalker/anomaly/ModImport$ChunkFeeder;)V

    const-string v0, "mod-7z"

    invoke-direct {v9, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 998
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    const-wide/16 v2, 0x1388

    .line 1001
    :try_start_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const-wide/16 v0, 0x0

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/SevenZip$Entry;

    .line 1002
    iget-wide v11, v4, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    cmp-long v5, v11, v0

    if-lez v5, :cond_2

    iget-wide v11, v4, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    sub-long/2addr v11, v0

    invoke-virtual {v8, v11, v12}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->skip(J)V

    .line 1003
    :cond_2
    iget-wide v0, v4, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    .line 1004
    iget-object v5, v4, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    const/16 v11, 0x5c

    const/16 v12, 0x2f

    invoke-virtual {v5, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v11, p2

    invoke-static {v5, v11, v7}, Lru/stalker/anomaly/ModImport;->target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;

    move-result-object v5

    .line 1005
    iget-wide v12, v4, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    invoke-virtual {v8, v12, v13}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->limited(J)Ljava/io/InputStream;

    move-result-object v17

    if-eqz v5, :cond_4

    .line 1006
    invoke-static {v5, v6}, Lru/stalker/anomaly/ModImport;->skipped(Ljava/lang/String;Lru/stalker/anomaly/ModImport$Result;)Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_2

    .line 1010
    :cond_3
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u044e: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/16 v18, 0x0

    aget-wide v13, p6, v18

    move-object v11, v12

    move-wide v12, v13

    move-wide/from16 v14, p7

    invoke-interface/range {v10 .. v15}, Lru/stalker/anomaly/ModImport$Progress;->stage(Ljava/lang/String;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-wide v10, v2

    move-object v2, v4

    .line 1011
    :try_start_1
    iget-wide v3, v2, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    move-wide v12, v0

    move-object v1, v5

    aget v5, v7, v18
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v0, p3

    move-wide v14, v10

    move-object v10, v2

    move-object/from16 v2, v17

    :try_start_2
    invoke-static/range {v0 .. v6}, Lru/stalker/anomaly/ModImport;->put(Lru/stalker/anomaly/ModImport$DbWriter;Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V

    .line 1012
    aget-wide v0, p6, v18

    iget-wide v2, v10, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    add-long/2addr v0, v2

    aput-wide v0, p6, v18

    goto :goto_3

    :catchall_0
    move-exception v0

    move-wide v14, v10

    goto/16 :goto_5

    :cond_4
    :goto_2
    move-wide v12, v0

    move-wide v14, v2

    move-object v10, v4

    move-object v1, v5

    if-eqz v1, :cond_5

    .line 1007
    iget-object v0, v6, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    iget-wide v2, v10, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    :cond_5
    iget-wide v0, v10, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    invoke-virtual {v8, v0, v1}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->skip(J)V

    .line 1014
    :goto_3
    iget-wide v0, v10, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    add-long/2addr v0, v12

    move-object/from16 v10, p5

    move-wide v2, v14

    goto/16 :goto_1

    :cond_6
    move-wide v14, v2

    .line 1016
    invoke-virtual {v8}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->drain()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1018
    invoke-virtual {v8}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cancel()V

    .line 1019
    :try_start_3
    invoke-virtual {v9, v14, v15}, Ljava/lang/Thread;->join(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    .line 1021
    :catch_0
    iget-object v0, v8, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    if-eqz v0, :cond_a

    .line 1022
    iget-object v0, v8, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    iget-object v0, v8, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_7
    iget-object v0, v8, Lru/stalker/anomaly/ModImport$ChunkFeeder;->error:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1026
    :goto_4
    const-string v1, "LZMA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "7z: LZMA2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "\u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 1027
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0410\u0440\u0445\u0438\u0432 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d: \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0441\u0431\u0438\u043b\u0430\u0441\u044c \u0432\u043d\u0443\u0442\u0440\u0438 \u0441\u0436\u0430\u0442\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). \u0422\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442, \u043a\u043e\u0433\u0434\u0430 \u0430\u0440\u0445\u0438\u0432 \u0441\u043a\u0430\u0447\u0430\u043d \u0441 \u043e\u0431\u0440\u044b\u0432\u043e\u043c \u0438\u043b\u0438 \u043a\u0430\u0447\u0430\u043b\u043a\u043e\u0439 \u0432 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043f\u043e\u0442\u043e\u043a\u043e\u0432. \u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0437\u0430\u043d\u043e\u0432\u043e (\u043b\u0443\u0447\u0448\u0435 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u043e\u043c \u0438\u043b\u0438 \u0441 ModDB) \u0438 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0441\u043d\u043e\u0432\u0430."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1029
    :cond_9
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a
    return-void

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-wide v14, v2

    .line 1018
    :goto_5
    invoke-virtual {v8}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->cancel()V

    .line 1019
    :try_start_4
    invoke-virtual {v9, v14, v15}, Ljava/lang/Thread;->join(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    .line 1020
    :catch_1
    throw v0
.end method

.method static deleteTree(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 1160
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1161
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1162
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lru/stalker/anomaly/ModImport;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1164
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static detectOptions(Lru/stalker/anomaly/ModImport$Archive;)V
    .locals 16

    move-object/from16 v1, p0

    .line 327
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModImport$Item;

    .line 328
    iget-object v5, v4, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 329
    const-string v6, "fomod/moduleconfig.xml"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    if-eqz v3, :cond_2

    .line 333
    :try_start_0
    invoke-static {v1, v3}, Lru/stalker/anomaly/ModImport;->readFomod(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)V

    .line 334
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 335
    iput-boolean v4, v1, Lru/stalker/anomaly/ModImport$Archive;->fomod:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 339
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "fomod: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ModImport"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 343
    :cond_2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 344
    iget-object v3, v1, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ModImport$Item;

    .line 345
    iget-boolean v6, v5, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    if-eqz v6, :cond_3

    goto :goto_1

    .line 346
    :cond_3
    iget-object v5, v5, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/anomaly/ModImport;->rootOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_4

    goto :goto_1

    .line 348
    :cond_4
    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-nez v6, :cond_5

    move v6, v4

    goto :goto_2

    .line 349
    :cond_5
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/2addr v6, v4

    :goto_2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 351
    :cond_6
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 352
    new-instance v5, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v3, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 355
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x2f

    const/4 v7, 0x0

    if-le v5, v4, :cond_8

    .line 356
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 357
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    :goto_3
    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x2

    invoke-virtual {v2, v6, v9}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v9

    add-int/2addr v9, v4

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-virtual {v2, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 359
    :cond_8
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v8, " "

    const-string v9, "\u041c\u043e\u0434 \u0446\u0435\u043b\u0438\u043a\u043e\u043c"

    if-eqz v5, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 360
    new-instance v10, Lru/stalker/anomaly/ModImport$Option;

    invoke-direct {v10}, Lru/stalker/anomaly/ModImport$Option;-><init>()V

    if-eqz v2, :cond_9

    .line 361
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v5, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_5

    :cond_9
    move-object v11, v5

    :goto_5
    const-string v12, "(?i)/?gamedata/$"

    const-string v13, ""

    invoke-virtual {v11, v12, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 362
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_a

    goto :goto_6

    :cond_a
    const/16 v9, 0x20

    invoke-virtual {v11, v6, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x5f

    invoke-virtual {v11, v12, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    :goto_6
    iput-object v9, v10, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    .line 363
    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    int-to-long v11, v11

    const-string v14, "\u0444\u0430\u0439\u043b\u0430"

    const-string v15, "\u0444\u0430\u0439\u043b\u043e\u0432"

    const-string v6, "\u0444\u0430\u0439\u043b"

    invoke-static {v11, v12, v6, v14, v15}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Lru/stalker/anomaly/ModImport$Option;->about:Ljava/lang/String;

    .line 364
    iget-object v6, v10, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    filled-new-array {v5, v13}, [Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    iget-object v5, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x2f

    goto/16 :goto_4

    .line 367
    :cond_b
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v4, :cond_c

    .line 368
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModImport$Option;

    iput-boolean v4, v0, Lru/stalker/anomaly/ModImport$Option;->required:Z

    .line 369
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModImport$Option;

    iput-boolean v4, v0, Lru/stalker/anomaly/ModImport$Option;->def:Z

    goto :goto_8

    .line 374
    :cond_c
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v7

    :cond_d
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModImport$Option;

    sget-object v5, Lru/stalker/anomaly/ModImport;->MAIN:Ljava/util/regex/Pattern;

    iget-object v6, v3, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_e

    iget-object v5, v3, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    :cond_e
    iput-boolean v4, v3, Lru/stalker/anomaly/ModImport$Option;->def:Z

    move v2, v4

    goto :goto_7

    :cond_f
    if-nez v2, :cond_10

    .line 375
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModImport$Option;

    iput-boolean v4, v0, Lru/stalker/anomaly/ModImport$Option;->def:Z

    .line 379
    :cond_10
    :goto_8
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModImport$Item;

    iget-boolean v3, v2, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    if-nez v3, :cond_11

    iget-object v2, v2, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/ModImport;->isDb(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    :cond_12
    if-lez v7, :cond_14

    .line 381
    new-instance v0, Lru/stalker/anomaly/ModImport$Option;

    invoke-direct {v0}, Lru/stalker/anomaly/ModImport$Option;-><init>()V

    .line 382
    const-string v2, "\u0410\u0440\u0445\u0438\u0432\u044b \u0438\u0433\u0440\u044b (.db)"

    iput-object v2, v0, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    int-to-long v2, v7

    .line 383
    const-string v5, "\u0430\u0440\u0445\u0438\u0432\u0430"

    const-string v6, "\u0430\u0440\u0445\u0438\u0432\u043e\u0432"

    const-string v9, "\u0430\u0440\u0445\u0438\u0432"

    invoke-static {v2, v3, v9, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/ModImport$Option;->about:Ljava/lang/String;

    .line 384
    iget-object v2, v0, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    const-string v3, "@db"

    filled-new-array {v3, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    iput-boolean v4, v0, Lru/stalker/anomaly/ModImport$Option;->def:Z

    .line 386
    iget-object v2, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    iput-boolean v4, v0, Lru/stalker/anomaly/ModImport$Option;->required:Z

    .line 387
    :cond_13
    iget-object v2, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 389
    :cond_14
    iget-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "\u0412 \u0430\u0440\u0445\u0438\u0432\u0435 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b (\u043f\u0430\u043f\u043a\u0438 gamedata, configs, scripts, textures\u2026). \u0412\u043e\u0437\u043c\u043e\u0436\u043d\u043e, \u044d\u0442\u043e \u043d\u0435 \u043c\u043e\u0434 \u0434\u043b\u044f \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0438\u043b\u0438 \u043e\u043d \u0443\u043f\u0430\u043a\u043e\u0432\u0430\u043d \u0432\u043d\u0443\u0442\u0440\u044c \u0435\u0449\u0451 \u043e\u0434\u043d\u043e\u0433\u043e \u0430\u0440\u0445\u0438\u0432\u0430 \u2014 \u0440\u0430\u0441\u043f\u0430\u043a\u0443\u0439\u0442\u0435 \u0435\u0433\u043e."

    iput-object v0, v1, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    :cond_15
    return-void
.end method

.method static displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 143
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "_display_name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    :try_start_1
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz p0, :cond_2

    .line 144
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 145
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 146
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_2

    if-eqz p0, :cond_0

    .line 148
    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :cond_0
    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_1

    .line 143
    :try_start_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    :cond_2
    if-eqz p0, :cond_3

    .line 148
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_1

    :catch_0
    move-object v1, p1

    .line 149
    :catch_1
    :cond_3
    :goto_1
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_4

    .line 150
    const-string p0, "\u043c\u043e\u0434"

    goto :goto_2

    :cond_4
    const/16 p1, 0x2f

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method static files(Lru/stalker/anomaly/ModImport$Result;)Lru/stalker/anomaly/ModCheck$Files;
    .locals 1

    .line 1127
    new-instance v0, Lru/stalker/anomaly/ModImport$4;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ModImport$4;-><init>(Lru/stalker/anomaly/ModImport$Result;)V

    return-object v0
.end method

.method static files(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)Lru/stalker/anomaly/ModCheck$Files;
    .locals 2

    .line 1141
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModLibrary;->index(Lru/stalker/anomaly/ModLibrary$Mod;)Ljava/util/List;

    move-result-object p0

    .line 1142
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 1143
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModLibrary$Entry;

    iget-object v1, v0, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1144
    :cond_0
    new-instance p0, Lru/stalker/anomaly/ModImport$5;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModImport$5;-><init>(Ljava/util/Map;)V

    return-object p0
.end method

.method private static folders(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/ModImport$Option;)V
    .locals 7

    .line 477
    const-string v0, "<(folder|file)\\s+([^>]*?)/?>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 478
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x2

    .line 479
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "source"

    invoke-static {v1, v2}, Lru/stalker/anomaly/ModImport;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5c

    const/16 v3, 0x2f

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 480
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "destination"

    invoke-static {v0, v4}, Lru/stalker/anomaly/ModImport;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 481
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 482
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 483
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "folder"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "/"

    if-eqz v3, :cond_1

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 484
    :cond_1
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 485
    const-string v6, "gamedata"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 486
    :cond_2
    const-string v3, "^/+"

    const-string v6, ""

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 487
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 489
    :cond_3
    iget-object v2, p2, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method static install(Landroid/content/Context;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/ModImport$Progress;)Lru/stalker/anomaly/ModImport$Result;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lru/stalker/anomaly/ModImport$Archive;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Option;",
            ">;",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Lru/stalker/anomaly/ModImport$Progress;",
            ")",
            "Lru/stalker/anomaly/ModImport$Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p6

    .line 817
    new-instance v4, Lru/stalker/anomaly/ModImport$Result;

    invoke-direct {v4}, Lru/stalker/anomaly/ModImport$Result;-><init>()V

    .line 818
    iget-object v1, v9, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    if-eqz v1, :cond_25

    .line 820
    iget-object v1, v9, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    const/4 v1, 0x1

    .line 822
    new-array v3, v1, [I

    .line 823
    iget-object v5, v0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v6, 0x0

    move-wide v15, v6

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/anomaly/ModImport$Item;

    iget-boolean v11, v8, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    if-nez v11, :cond_0

    iget-object v11, v8, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    invoke-static {v11, v2, v3}, Lru/stalker/anomaly/ModImport;->target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_0

    iget-wide v11, v8, Lru/stalker/anomaly/ModImport$Item;->size:J

    add-long/2addr v15, v11

    goto :goto_0

    :cond_1
    cmp-long v5, v15, v6

    if-eqz v5, :cond_24

    .line 825
    iget-object v5, v9, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v11

    cmp-long v5, v11, v6

    if-lez v5, :cond_3

    const-wide/32 v13, 0xc800000

    add-long/2addr v13, v15

    cmp-long v5, v11, v13

    if-ltz v5, :cond_2

    goto :goto_1

    .line 827
    :cond_2
    new-instance v0, Ljava/io/IOException;

    invoke-static {v13, v14}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v1

    .line 828
    invoke-static {v11, v12}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430: \u043d\u0443\u0436\u043d\u043e \u043e\u043a\u043e\u043b\u043e "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_1
    if-eqz p5, :cond_4

    move-object/from16 v5, p5

    goto :goto_2

    .line 829
    :cond_4
    invoke-virtual/range {p3 .. p4}, Lru/stalker/anomaly/ModLibrary;->freeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 830
    :goto_2
    new-instance v8, Ljava/io/File;

    iget-object v11, v9, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    const-string v12, "mobile_mods_import"

    invoke-direct {v8, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 832
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 833
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 834
    invoke-static {v11}, Lru/stalker/anomaly/ModImport;->deleteTree(Ljava/io/File;)V

    .line 836
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .line 837
    new-instance v12, Lru/stalker/anomaly/ModImport$DbWriter;

    invoke-direct {v12, v11, v5}, Lru/stalker/anomaly/ModImport$DbWriter;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 839
    new-array v13, v1, [J

    const/16 v18, 0x0

    aput-wide v6, v13, v18

    .line 841
    :try_start_0
    iget-boolean v14, v0, Lru/stalker/anomaly/ModImport$Archive;->rar:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_12

    const-string v6, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u044e: "

    const-string v7, "\u043e\u0442\u043c\u0435\u043d\u0435\u043d\u043e"

    if-eqz v14, :cond_a

    .line 842
    :try_start_1
    new-instance v14, Lru/stalker/anomaly/ModRar;

    iget-object v1, v0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    invoke-direct {v14, v1}, Lru/stalker/anomaly/ModRar;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 843
    :goto_3
    :try_start_2
    invoke-virtual {v14}, Lru/stalker/anomaly/ModRar;->next()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 844
    invoke-interface/range {p7 .. p7}, Lru/stalker/anomaly/ModImport$Progress;->cancelled()Z

    move-result v1

    if-nez v1, :cond_8

    .line 845
    iget-boolean v1, v14, Lru/stalker/anomaly/ModRar;->dir:Z

    if-eqz v1, :cond_5

    goto :goto_3

    .line 846
    :cond_5
    iget-object v1, v14, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lru/stalker/anomaly/ModImport;->target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    goto :goto_3

    .line 848
    :cond_6
    invoke-static {v1, v4}, Lru/stalker/anomaly/ModImport;->skipped(Ljava/lang/String;Lru/stalker/anomaly/ModImport$Result;)Z

    move-result v17
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    if-eqz v17, :cond_7

    move-object/from16 v22, v5

    :try_start_3
    iget-object v5, v4, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    :try_start_4
    iget-wide v11, v14, Lru/stalker/anomaly/ModRar;->size:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v5, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v11, v17

    move-object/from16 v5, v22

    move-object/from16 v12, v23

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    :goto_4
    move-object v1, v0

    move-object/from16 v24, v14

    goto/16 :goto_8

    :cond_7
    move-object/from16 v22, v5

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    .line 849
    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aget-wide v24, v13, v18
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    move-object/from16 v11, p7

    move-object/from16 v5, v17

    move-object/from16 v17, v1

    move-object v1, v6

    move-object v6, v13

    move-wide/from16 v27, v24

    move-object/from16 v24, v14

    move-wide/from16 v13, v27

    :try_start_6
    invoke-interface/range {v11 .. v16}, Lru/stalker/anomaly/ModImport$Progress;->stage(Ljava/lang/String;JJ)V

    move-wide/from16 v25, v15

    .line 850
    invoke-virtual/range {v24 .. v24}, Lru/stalker/anomaly/ModRar;->stream()Ljava/io/InputStream;

    move-result-object v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    move-object/from16 v11, v24

    :try_start_7
    iget-wide v14, v11, Lru/stalker/anomaly/ModRar;->size:J

    aget v16, v3, v18
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    move-object/from16 v12, v17

    move-object/from16 v17, v4

    move-object v4, v11

    move-object/from16 v11, v23

    :try_start_8
    invoke-static/range {v11 .. v17}, Lru/stalker/anomaly/ModImport;->put(Lru/stalker/anomaly/ModImport$DbWriter;Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move-object/from16 v23, v11

    move-object/from16 v11, v17

    .line 851
    :try_start_9
    aget-wide v12, v6, v18

    iget-wide v14, v4, Lru/stalker/anomaly/ModRar;->size:J
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v24, v4

    move-object/from16 v17, v5

    const-wide/16 v4, 0x0

    :try_start_a
    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    add-long/2addr v12, v14

    aput-wide v12, v6, v18

    move-object v13, v6

    move-object v4, v11

    move-object/from16 v11, v17

    move-object/from16 v5, v22

    move-object/from16 v12, v23

    move-object/from16 v14, v24

    move-wide/from16 v15, v25

    move-object v6, v1

    goto/16 :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v24, v4

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object/from16 v24, v4

    move-object/from16 v17, v5

    move-object/from16 v23, v11

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object/from16 v17, v5

    move-object/from16 v24, v11

    goto :goto_7

    :catchall_5
    move-exception v0

    :goto_5
    move-object/from16 v17, v5

    goto :goto_7

    :catchall_6
    move-exception v0

    goto :goto_6

    :cond_8
    move-object/from16 v17, v11

    move-object/from16 v23, v12

    move-object/from16 v24, v14

    .line 844
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    :catchall_7
    move-exception v0

    goto :goto_7

    :cond_9
    move-object/from16 v22, v5

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    move-object/from16 v24, v14

    move-wide/from16 v25, v15

    move-object v11, v4

    .line 853
    :try_start_b
    invoke-virtual/range {v24 .. v24}, Lru/stalker/anomaly/ModRar;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_11
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_10

    move-object v4, v11

    move-object/from16 v13, v17

    move-object/from16 v1, v23

    move-wide/from16 v15, v25

    move-object/from16 v17, v8

    const/4 v8, 0x1

    goto/16 :goto_12

    :catchall_8
    move-exception v0

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    :goto_6
    move-object/from16 v24, v14

    :goto_7
    move-object v1, v0

    .line 842
    :goto_8
    :try_start_c
    invoke-virtual/range {v24 .. v24}, Lru/stalker/anomaly/ModRar;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    goto :goto_9

    :catchall_9
    move-exception v0

    :try_start_d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v1

    :catch_0
    move-exception v0

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    goto/16 :goto_1e

    :catch_1
    move-exception v0

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    goto/16 :goto_20

    :cond_a
    move-object/from16 v22, v5

    move-object v1, v6

    move-object/from16 v17, v11

    move-object/from16 v23, v12

    move-object v6, v13

    move-wide/from16 v25, v15

    move-object v11, v4

    .line 854
    iget-object v4, v0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_11
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_10

    if-eqz v4, :cond_13

    .line 855
    :try_start_e
    iget-object v1, v0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;

    iget-object v1, v1, Lru/stalker/anomaly/SevenZip;->folders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_a
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SevenZip$Folder;

    .line 857
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move/from16 v5, v18

    :cond_b
    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_5
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4

    const/16 v13, 0x2f

    const/16 v14, 0x5c

    if-eqz v7, :cond_c

    :try_start_f
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/SevenZip$Entry;

    iget-boolean v15, v7, Lru/stalker/anomaly/SevenZip$Entry;->dir:Z

    if-nez v15, :cond_b

    iget-object v7, v7, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    invoke-virtual {v7, v14, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2, v3}, Lru/stalker/anomaly/ModImport;->target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;

    move-result-object v7
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_11
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_10

    if-eqz v7, :cond_b

    const/4 v5, 0x1

    goto :goto_b

    :cond_c
    if-nez v5, :cond_d

    goto :goto_a

    .line 859
    :cond_d
    :try_start_10
    invoke-virtual {v1}, Lru/stalker/anomaly/SevenZip$Folder;->supported()Z

    move-result v4
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_5
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4

    if-nez v4, :cond_11

    .line 862
    :try_start_11
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x1

    :cond_e
    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/SevenZip$Entry;

    .line 863
    iget-object v7, v7, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    invoke-virtual {v7, v14, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2, v3}, Lru/stalker/anomaly/ModImport;->target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_e

    .line 864
    const-string v15, "bin/"

    invoke-virtual {v7, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_e

    const-string v15, ".dll"

    invoke-virtual {v7, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_e

    const-string v15, ".exe"

    invoke-virtual {v7, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_e

    move/from16 v5, v18

    goto :goto_c

    :cond_f
    if-eqz v5, :cond_10

    .line 866
    iget v4, v11, Lru/stalker/anomaly/ModImport$Result;->skippedBin:I

    iget-object v1, v1, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v4, v1

    iput v4, v11, Lru/stalker/anomaly/ModImport$Result;->skippedBin:I

    goto/16 :goto_a

    .line 867
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u0441\u043f\u043e\u0441\u043e\u0431 \u0441\u0436\u0430\u0442\u0438\u044f \u044d\u0442\u043e\u0433\u043e \u0430\u0440\u0445\u0438\u0432\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043d\u0435 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u0435\u0442. \u041f\u0435\u0440\u0435\u043f\u0430\u043a\u0443\u0439\u0442\u0435 \u0435\u0433\u043e \u0432 7z \u0441 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u0436\u0430\u0442\u0438\u0435\u043c LZMA2 \u0438\u043b\u0438 \u0432 zip."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_10

    :cond_11
    move-object/from16 v5, p7

    move-object v4, v11

    move-object/from16 v13, v17

    const/16 v21, 0x1

    move-object v11, v3

    move-object/from16 v17, v8

    move-object/from16 v3, v23

    move-wide/from16 v7, v25

    .line 870
    :try_start_12
    invoke-static/range {v0 .. v8}, Lru/stalker/anomaly/ModImport;->decodeSevenFolder(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/SevenZip$Folder;Ljava/util/List;Lru/stalker/anomaly/ModImport$DbWriter;Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModImport$Progress;[JJ)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_3
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_2

    move-object/from16 v19, v6

    move-wide v15, v7

    move-object v8, v2

    move-object v2, v8

    move-object v3, v11

    move-wide/from16 v25, v15

    move-object/from16 v8, v17

    move-object/from16 v6, v19

    move-object v11, v4

    move-object/from16 v17, v13

    goto/16 :goto_a

    :catch_2
    move-exception v0

    move-object/from16 v23, v3

    goto/16 :goto_1c

    :catch_3
    move-exception v0

    move-object/from16 v23, v3

    goto/16 :goto_1d

    :cond_12
    move-object/from16 v13, v17

    const/16 v21, 0x1

    move-object/from16 v17, v8

    move-object v8, v2

    move-object v4, v11

    move/from16 v8, v21

    move-object/from16 v1, v23

    move-wide/from16 v15, v25

    goto/16 :goto_12

    :catch_4
    move-exception v0

    move-object/from16 v13, v17

    goto/16 :goto_1c

    :catch_5
    move-exception v0

    move-object/from16 v13, v17

    goto/16 :goto_1d

    :cond_13
    move-object/from16 v19, v6

    move-object v4, v11

    move-object/from16 v13, v17

    move-wide/from16 v15, v25

    const/16 v21, 0x1

    move-object v11, v3

    move-object/from16 v17, v8

    move-object v8, v2

    .line 873
    :try_start_13
    iget-object v2, v0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_d
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_f
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_e

    if-eqz v2, :cond_1a

    :try_start_14
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModImport$Item;

    .line 874
    iget-boolean v3, v2, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    if-eqz v3, :cond_14

    goto :goto_d

    .line 875
    :cond_14
    invoke-interface/range {p7 .. p7}, Lru/stalker/anomaly/ModImport$Progress;->cancelled()Z

    move-result v3

    if-nez v3, :cond_19

    .line 876
    iget-object v3, v2, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    invoke-static {v3, v8, v11}, Lru/stalker/anomaly/ModImport;->target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_15

    goto :goto_d

    .line 878
    :cond_15
    invoke-static {v3, v4}, Lru/stalker/anomaly/ModImport;->skipped(Ljava/lang/String;Lru/stalker/anomaly/ModImport$Result;)Z

    move-result v5
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_9
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_8

    if-eqz v5, :cond_16

    :try_start_15
    iget-object v5, v4, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    move-object/from16 v24, v7

    iget-wide v6, v2, Lru/stalker/anomaly/ModImport$Item;->size:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v5, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_f
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_e

    move-object/from16 v7, v24

    goto :goto_d

    :cond_16
    move-object/from16 v24, v7

    .line 879
    :try_start_16
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aget-wide v5, v19, v18
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_9
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_8

    move-wide/from16 v27, v5

    move-object v5, v13

    move-wide/from16 v13, v27

    move/from16 v6, v21

    move-object/from16 v21, v11

    move-object/from16 v11, p7

    :try_start_17
    invoke-interface/range {v11 .. v16}, Lru/stalker/anomaly/ModImport$Progress;->stage(Ljava/lang/String;JJ)V

    move-object v7, v3

    .line 880
    invoke-static {v0, v2}, Lru/stalker/anomaly/ModImport;->zipEntry(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_7
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_6

    move-object v11, v4

    move-object v13, v5

    .line 881
    :try_start_18
    iget-wide v4, v2, Lru/stalker/anomaly/ModImport$Item;->size:J

    move v12, v6

    aget v6, v21, v18
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    move-object v8, v11

    move-object v11, v2

    move-object v2, v7

    move-object v7, v8

    move v8, v12

    move-object/from16 v14, v24

    move-object v12, v1

    move-object/from16 v1, v23

    :try_start_19
    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/ModImport;->put(Lru/stalker/anomaly/ModImport$DbWriter;Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    move-object v4, v7

    if-eqz v3, :cond_17

    .line 882
    :try_start_1a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 883
    :cond_17
    aget-wide v2, v19, v18

    iget-wide v5, v11, Lru/stalker/anomaly/ModImport$Item;->size:J

    add-long/2addr v2, v5

    aput-wide v2, v19, v18
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_d
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_c

    move-object/from16 v23, v1

    move-object v1, v12

    move-object v7, v14

    move-object/from16 v11, v21

    move/from16 v21, v8

    move-object/from16 v8, p2

    goto/16 :goto_d

    :catchall_a
    move-exception v0

    goto :goto_e

    :catchall_b
    move-exception v0

    move-object/from16 v1, v23

    :goto_e
    move-object v2, v0

    if-eqz v3, :cond_18

    .line 880
    :try_start_1b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    goto :goto_f

    :catchall_c
    move-exception v0

    :try_start_1c
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_18
    :goto_f
    throw v2

    :catch_6
    move-exception v0

    move-object v13, v5

    goto :goto_10

    :catch_7
    move-exception v0

    move-object v13, v5

    goto :goto_11

    :cond_19
    move-object v14, v7

    move-object/from16 v1, v23

    .line 875
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_8
    move-exception v0

    :goto_10
    move-object/from16 v1, v23

    goto/16 :goto_1a

    :catch_9
    move-exception v0

    :goto_11
    move-object/from16 v1, v23

    goto/16 :goto_1b

    :cond_1a
    move/from16 v8, v21

    move-object/from16 v1, v23

    .line 886
    :goto_12
    invoke-virtual {v1}, Lru/stalker/anomaly/ModImport$DbWriter;->finish()V

    .line 887
    iget-object v2, v1, Lru/stalker/anomaly/ModImport$DbWriter;->done:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    iget v2, v4, Lru/stalker/anomaly/ModImport$Result;->rawDb:I

    if-eqz v2, :cond_1b

    goto :goto_13

    :cond_1b
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0432 \u0430\u0440\u0445\u0438\u0432\u0435 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 889
    :cond_1c
    :goto_13
    const-string v12, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c\u2026"
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_d
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_c

    move-wide/from16 v25, v15

    move-wide/from16 v15, v25

    move-object/from16 v11, p7

    move-object v2, v13

    move-object/from16 v5, v22

    move-wide/from16 v13, v25

    :try_start_1d
    invoke-interface/range {v11 .. v16}, Lru/stalker/anomaly/ModImport$Progress;->stage(Ljava/lang/String;JJ)V

    .line 890
    invoke-static {v4}, Lru/stalker/anomaly/ModImport;->files(Lru/stalker/anomaly/ModImport$Result;)Lru/stalker/anomaly/ModCheck$Files;

    move-result-object v3

    move-object/from16 v6, p0

    invoke-static {v6, v3}, Lru/stalker/anomaly/ModCheck;->check(Landroid/content/Context;Lru/stalker/anomaly/ModCheck$Files;)Lru/stalker/anomaly/ModCheck$Report;

    move-result-object v3

    iput-object v3, v4, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    .line 892
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 893
    const-string v6, "id"

    invoke-virtual {v3, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 894
    const-string v6, "title"

    move-object/from16 v7, p4

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 895
    const-string v6, "local"

    invoke-virtual {v3, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 896
    const-string v6, "source"

    iget-object v0, v0, Lru/stalker/anomaly/ModImport$Archive;->fileName:Ljava/lang/String;

    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 897
    const-string v0, "complete"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 898
    const-string v0, "installed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v3, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 899
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 900
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_14
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModImport$Option;

    iget-object v7, v7, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_14

    .line 901
    :cond_1d
    const-string v6, "options"

    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 902
    const-string v0, "files"

    iget v6, v4, Lru/stalker/anomaly/ModImport$Result;->files:I

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 903
    const-string v0, "capped"

    iget v6, v4, Lru/stalker/anomaly/ModImport$Result;->capped:I

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-eqz v10, :cond_1e

    .line 904
    invoke-virtual {v10}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e

    .line 905
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 906
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_15

    .line 908
    :cond_1e
    new-instance v6, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    const-string v7, ".mod.json"

    invoke-direct {v0, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v6, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_b
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_a

    .line 909
    :try_start_1e
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_f

    .line 910
    :try_start_1f
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 911
    new-instance v0, Ljava/io/File;

    iget-object v3, v9, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-direct {v0, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p5, :cond_20

    .line 912
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_20

    .line 913
    invoke-virtual {v9, v5}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v3

    if-eqz v3, :cond_1f

    .line 914
    invoke-virtual {v9, v3}, Lru/stalker/anomaly/ModLibrary;->remove(Lru/stalker/anomaly/ModLibrary$Mod;)Z

    goto :goto_16

    .line 915
    :cond_1f
    invoke-static {v0}, Lru/stalker/anomaly/ModImport;->deleteTree(Ljava/io/File;)V

    .line 917
    :cond_20
    :goto_16
    iget-object v3, v4, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    iget v3, v3, Lru/stalker/anomaly/ModCheck$Report;->verdict:I

    const/4 v6, 0x3

    if-ne v3, v6, :cond_21

    .line 918
    new-instance v3, Ljava/io/FileOutputStream;

    new-instance v6, Ljava/io/File;

    const-string v7, ".xrignore"

    invoke-direct {v6, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_1f} :catch_b
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_a

    .line 919
    :try_start_20
    const-string v6, "\u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0432 \u043c\u043e\u0434\u0435 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435\u0442\n"

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/OutputStream;->write([B)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_d

    .line 920
    :try_start_21
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_b
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_a

    goto :goto_18

    :catchall_d
    move-exception v0

    move-object v4, v0

    .line 918
    :try_start_22
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_e

    goto :goto_17

    :catchall_e
    move-exception v0

    :try_start_23
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17
    throw v4

    .line 922
    :cond_21
    :goto_18
    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 924
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 925
    iput-object v5, v4, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    .line 926
    invoke-virtual {v9}, Lru/stalker/anomaly/ModLibrary;->reload()V

    .line 927
    invoke-virtual {v9}, Lru/stalker/anomaly/ModLibrary;->saveOrder()V

    return-object v4

    .line 922
    :cond_22
    new-instance v0, Ljava/io/IOException;

    const-string v3, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0442\u0438 \u043c\u043e\u0434 \u0432 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_b
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_a

    :catchall_f
    move-exception v0

    move-object v3, v0

    .line 908
    :try_start_24
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_10

    goto :goto_19

    :catchall_10
    move-exception v0

    :try_start_25
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_19
    throw v3
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_25} :catch_b
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_a

    :catch_a
    move-exception v0

    goto :goto_22

    :catch_b
    move-exception v0

    goto :goto_24

    :catch_c
    move-exception v0

    :goto_1a
    move-object v2, v13

    goto :goto_22

    :catch_d
    move-exception v0

    :goto_1b
    move-object v2, v13

    goto :goto_24

    :catch_e
    move-exception v0

    :goto_1c
    move-object v2, v13

    goto :goto_1f

    :catch_f
    move-exception v0

    :goto_1d
    move-object v2, v13

    goto :goto_21

    :catch_10
    move-exception v0

    :goto_1e
    move-object/from16 v2, v17

    :goto_1f
    move-object/from16 v1, v23

    goto :goto_22

    :catch_11
    move-exception v0

    :goto_20
    move-object/from16 v2, v17

    :goto_21
    move-object/from16 v1, v23

    goto :goto_24

    :catch_12
    move-exception v0

    move-object v2, v11

    move-object v1, v12

    .line 934
    :goto_22
    invoke-virtual {v1}, Lru/stalker/anomaly/ModImport$DbWriter;->abort()V

    .line 935
    invoke-static {v2}, Lru/stalker/anomaly/ModImport;->deleteTree(Ljava/io/File;)V

    .line 936
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_23

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    :cond_23
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_23
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_13
    move-exception v0

    move-object v2, v11

    move-object v1, v12

    .line 930
    :goto_24
    invoke-virtual {v1}, Lru/stalker/anomaly/ModImport$DbWriter;->abort()V

    .line 931
    invoke-static {v2}, Lru/stalker/anomaly/ModImport;->deleteTree(Ljava/io/File;)V

    .line 932
    throw v0

    .line 824
    :cond_24
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0432 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0445 \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u0430\u0445 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 818
    :cond_25
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static install(Landroid/content/Context;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;Lru/stalker/anomaly/ModImport$Progress;)Lru/stalker/anomaly/ModImport$Result;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lru/stalker/anomaly/ModImport$Archive;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Option;",
            ">;",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/ModImport$Progress;",
            ")",
            "Lru/stalker/anomaly/ModImport$Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v7, p5

    .line 811
    invoke-static/range {v0 .. v7}, Lru/stalker/anomaly/ModImport;->install(Landroid/content/Context;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/ModImport$Progress;)Lru/stalker/anomaly/ModImport$Result;

    move-result-object p0

    return-object p0
.end method

.method static isDb(Ljava/lang/String;)Z
    .locals 2

    .line 508
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 509
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 510
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".*\\.(x?db[0-9a-z]?)$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ".dbf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$decodeSevenFolder$1(Lru/stalker/anomaly/SevenZip$Entry;Lru/stalker/anomaly/SevenZip$Entry;)I
    .locals 2

    .line 979
    iget-wide v0, p0, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    iget-wide p0, p1, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$decodeSevenFolder$2(Lru/stalker/anomaly/SevenZip$Folder;Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Progress;Lru/stalker/anomaly/ModImport$ChunkFeeder;)V
    .locals 4

    .line 985
    :try_start_0
    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    iget-wide v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->packPos:J

    iget-wide v2, p0, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    invoke-static {p1, v0, v1, v2, v3}, Lru/stalker/anomaly/ModImport;->stream(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/ModImport$3;

    invoke-direct {v0, p2, p3}, Lru/stalker/anomaly/ModImport$3;-><init>(Lru/stalker/anomaly/ModImport$Progress;Lru/stalker/anomaly/ModImport$ChunkFeeder;)V

    const-wide/16 v1, 0x0

    invoke-static {p0, p1, v1, v2, v0}, Lru/stalker/anomaly/SevenZip;->decodeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/SevenZip$FolderSink;)V

    const/4 p0, 0x0

    .line 993
    invoke-virtual {p3, p0}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->end(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 995
    invoke-virtual {p3, p0}, Lru/stalker/anomaly/ModImport$ChunkFeeder;->end(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$read7z$0(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 263
    invoke-static {p0, p1, p2, p3, p4}, Lru/stalker/anomaly/ModImport;->stream(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method private static le([BII)J
    .locals 4

    add-int/lit8 p2, p2, -0x1

    const-wide/16 v0, 0x0

    :goto_0
    if-ltz p2, :cond_0

    const/16 v2, 0x8

    shl-long/2addr v0, v2

    add-int v2, p1, p2

    .line 193
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method static le32(I)[B
    .locals 5

    int-to-byte v0, p0

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    shr-int/lit8 v2, p0, 0x10

    int-to-byte v2, v2

    shr-int/lit8 p0, p0, 0x18

    int-to-byte p0, p0

    const/4 v3, 0x4

    .line 714
    new-array v3, v3, [B

    const/4 v4, 0x0

    aput-byte v0, v3, v4

    const/4 v0, 0x1

    aput-byte v1, v3, v0

    const/4 v0, 0x2

    aput-byte v2, v3, v0

    const/4 v0, 0x3

    aput-byte p0, v3, v0

    return-object v3
.end method

.method static open(Landroid/content/Context;Landroid/net/Uri;)Lru/stalker/anomaly/ModImport$Archive;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    new-instance v0, Lru/stalker/anomaly/ModImport$Archive;

    invoke-direct {v0}, Lru/stalker/anomaly/ModImport$Archive;-><init>()V

    .line 122
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModImport;->displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ModImport$Archive;->fileName:Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "r"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    iput-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    .line 124
    iget-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    if-eqz p0, :cond_3

    .line 125
    new-instance p0, Ljava/io/FileInputStream;

    iget-object p1, v0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-virtual {p0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    iput-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    .line 126
    iget-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide p0

    iput-wide p0, v0, Lru/stalker/anomaly/ModImport$Archive;->fileSize:J

    .line 127
    iget-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->fileName:Ljava/lang/String;

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 128
    iget-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->fileName:Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/anomaly/ModImport;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->title:Ljava/lang/String;

    const/4 p0, 0x6

    .line 129
    new-array v4, p0, [B

    .line 130
    iget-object v1, v0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    const/4 v5, 0x0

    const/4 v6, 0x6

    const-wide/16 v2, 0x0

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/ModImport;->readAt(Ljava/nio/channels/FileChannel;J[BII)V

    const/4 p0, 0x0

    .line 131
    aget-byte p0, v4, p0

    const/16 p1, 0x50

    const/4 v1, 0x1

    if-ne p0, p1, :cond_0

    aget-byte p1, v4, v1

    const/16 v2, 0x4b

    if-ne p1, v2, :cond_0

    invoke-static {v0}, Lru/stalker/anomaly/ModImport;->readZip(Lru/stalker/anomaly/ModImport$Archive;)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x37

    if-ne p0, p1, :cond_1

    .line 132
    aget-byte p1, v4, v1

    const/16 v2, 0x7a

    if-ne p1, v2, :cond_1

    invoke-static {v0}, Lru/stalker/anomaly/ModImport;->read7z(Lru/stalker/anomaly/ModImport$Archive;)V

    goto :goto_0

    :cond_1
    const/16 p1, 0x52

    if-ne p0, p1, :cond_2

    .line 133
    aget-byte p0, v4, v1

    const/16 p1, 0x61

    if-ne p0, p1, :cond_2

    const/4 p0, 0x2

    aget-byte p0, v4, p0

    const/16 p1, 0x72

    if-ne p0, p1, :cond_2

    invoke-static {v0}, Lru/stalker/anomaly/ModImport;->readRar(Lru/stalker/anomaly/ModImport$Archive;)V

    .line 138
    :goto_0
    invoke-static {v0}, Lru/stalker/anomaly/ModImport;->detectOptions(Lru/stalker/anomaly/ModImport$Archive;)V

    return-object v0

    .line 135
    :cond_2
    const-string p0, "\u042d\u0442\u043e \u043d\u0435 \u0430\u0440\u0445\u0438\u0432 zip, 7z \u0438\u043b\u0438 rar."

    iput-object p0, v0, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    return-object v0

    .line 124
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0444\u0430\u0439\u043b \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static put(Lru/stalker/anomaly/ModImport$DbWriter;Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-wide v3, p3

    move-object/from16 v6, p6

    .line 941
    const-string v1, "@db/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f \u043d\u0430 "

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    .line 943
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dir:Ljava/io/File;

    const/4 v7, 0x4

    invoke-virtual {p1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, p0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 944
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v1, 0x10000

    .line 945
    :try_start_0
    new-array v7, v1, [B

    move-wide v8, v3

    :goto_0
    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-lez v10, :cond_1

    int-to-long v10, v1

    .line 948
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    invoke-virtual {p2, v7, v5, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v10

    if-lez v10, :cond_0

    .line 950
    invoke-virtual {p0, v7, v5, v10}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v10, v10

    sub-long/2addr v8, v10

    goto :goto_0

    .line 949
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 953
    :cond_1
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 954
    iget p0, v6, Lru/stalker/anomaly/ModImport$Result;->rawDb:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v6, Lru/stalker/anomaly/ModImport$Result;->rawDb:I

    .line 955
    iget p0, v6, Lru/stalker/anomaly/ModImport$Result;->files:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v6, Lru/stalker/anomaly/ModImport$Result;->files:I

    .line 956
    iget-wide v0, v6, Lru/stalker/anomaly/ModImport$Result;->bytes:J

    add-long/2addr v0, v3

    iput-wide v0, v6, Lru/stalker/anomaly/ModImport$Result;->bytes:J

    .line 957
    iget-object p0, v6, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 944
    :try_start_1
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1

    .line 960
    :cond_2
    invoke-static {p1}, Lru/stalker/anomaly/ModImport;->textual(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-wide/32 v7, 0x400000

    cmp-long v1, v3, v7

    if-gtz v1, :cond_4

    long-to-int v1, v3

    .line 961
    new-array v7, v1, [B

    .line 962
    invoke-static {p2, v7, v5, v1}, Lru/stalker/anomaly/ModImport;->readFully(Ljava/io/InputStream;[BII)I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 964
    iget-object v0, v6, Lru/stalker/anomaly/ModImport$Result;->texts:Ljava/util/Map;

    invoke-interface {v0, p1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 965
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, p0

    move-object v1, p1

    move/from16 v5, p5

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/ModImport$DbWriter;->add(Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V

    goto :goto_2

    .line 963
    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 967
    :cond_4
    invoke-virtual/range {p0 .. p6}, Lru/stalker/anomaly/ModImport$DbWriter;->add(Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V

    .line 969
    :goto_2
    iget-object p0, v6, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    iget p0, v6, Lru/stalker/anomaly/ModImport$Result;->files:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v6, Lru/stalker/anomaly/ModImport$Result;->files:I

    .line 970
    :cond_5
    iget-object p0, v6, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 971
    iget-wide p0, v6, Lru/stalker/anomaly/ModImport$Result;->bytes:J

    add-long/2addr p0, p3

    iput-wide p0, v6, Lru/stalker/anomaly/ModImport$Result;->bytes:J

    return-void
.end method

.method private static read7z(Lru/stalker/anomaly/ModImport$Archive;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    .line 263
    new-instance v1, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda3;-><init>(Ljava/nio/channels/FileChannel;)V

    invoke-static {v1}, Lru/stalker/anomaly/SevenZip;->read(Lru/stalker/anomaly/SevenZip$Ranges;)Lru/stalker/anomaly/SevenZip;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;

    .line 267
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;

    iget-object v1, v1, Lru/stalker/anomaly/SevenZip;->folders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/SevenZip$Folder;

    iget-wide v5, v4, Lru/stalker/anomaly/SevenZip$Folder;->packPos:J

    iget-wide v7, v4, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    add-long/2addr v5, v7

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_0

    .line 268
    :cond_0
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0

    cmp-long v4, v2, v0

    if-gtz v4, :cond_2

    .line 272
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;

    iget-object v0, v0, Lru/stalker/anomaly/SevenZip;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SevenZip$Entry;

    .line 273
    new-instance v2, Lru/stalker/anomaly/ModImport$Item;

    invoke-direct {v2}, Lru/stalker/anomaly/ModImport$Item;-><init>()V

    .line 274
    iget-object v3, v1, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    const/16 v4, 0x5c

    const/16 v5, 0x2f

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    .line 275
    iget-wide v3, v1, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    iput-wide v3, v2, Lru/stalker/anomaly/ModImport$Item;->size:J

    .line 276
    iget-boolean v3, v1, Lru/stalker/anomaly/SevenZip$Entry;->dir:Z

    iput-boolean v3, v2, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    .line 277
    iput-object v1, v2, Lru/stalker/anomaly/ModImport$Item;->seven:Lru/stalker/anomaly/SevenZip$Entry;

    .line 278
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    return-void

    .line 270
    :cond_2
    new-instance p0, Ljava/io/IOException;

    sub-long/2addr v2, v0

    const/16 v0, 0x14

    shr-long v0, v2, v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0410\u0440\u0445\u0438\u0432 \u0441\u043a\u0430\u0447\u0430\u043d \u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430: \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043e\u043a\u043e\u043b\u043e "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u041c\u0411. \u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0437\u0430\u043d\u043e\u0432\u043e \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u0438 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0441\u043d\u043e\u0432\u0430."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readAt(Ljava/nio/channels/FileChannel;J[BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-static {p3, p4, p5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 161
    :goto_0
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p5

    if-eqz p5, :cond_1

    .line 162
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->position()I

    move-result p5

    sub-int/2addr p5, p4

    int-to-long v0, p5

    add-long/2addr v0, p1

    invoke-virtual {p0, p3, v0, v1}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result p5

    if-ltz p5, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0444\u0430\u0439\u043b \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void
.end method

.method private static readFomod(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModImport;->readSmall(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)[B

    move-result-object v0

    .line 444
    invoke-static {v0}, Lru/stalker/anomaly/ModImport;->decode([B)Ljava/lang/String;

    move-result-object v0

    .line 445
    iget-object v1, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "fomod/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 446
    new-instance v1, Lru/stalker/anomaly/ModImport$Option;

    invoke-direct {v1}, Lru/stalker/anomaly/ModImport$Option;-><init>()V

    .line 447
    const-string v3, "\u041e\u0441\u043d\u043e\u0432\u0430"

    iput-object v3, v1, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    const/4 v3, 0x1

    .line 448
    iput-boolean v3, v1, Lru/stalker/anomaly/ModImport$Option;->def:Z

    iput-boolean v3, v1, Lru/stalker/anomaly/ModImport$Option;->required:Z

    .line 449
    const-string v4, "(?s)<requiredInstallFiles>(.*?)</requiredInstallFiles>"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 450
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1, v1}, Lru/stalker/anomaly/ModImport;->folders(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/ModImport$Option;)V

    .line 451
    :cond_0
    iget-object v4, v1, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 452
    :cond_1
    const-string v1, "(?s)<group\\s+([^>]*)>(.*?)</group>"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 453
    :cond_2
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 454
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "name"

    invoke-static {v1, v4}, Lru/stalker/anomaly/ModImport;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 455
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "type"

    invoke-static {v5, v6}, Lru/stalker/anomaly/ModImport;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 456
    const-string v6, "(?s)<plugin\\s+([^>]*)>(.*?)</plugin>"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    move v8, v3

    .line 458
    :goto_0
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 459
    new-instance v9, Lru/stalker/anomaly/ModImport$Option;

    invoke-direct {v9}, Lru/stalker/anomaly/ModImport$Option;-><init>()V

    .line 460
    invoke-virtual {v6, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v4}, Lru/stalker/anomaly/ModImport;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    .line 461
    iput-object v1, v9, Lru/stalker/anomaly/ModImport$Option;->group:Ljava/lang/String;

    .line 462
    const-string v10, "(?s)<description>(.*?)</description>"

    invoke-static {v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 463
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-virtual {v10, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "<[^>]+>"

    const-string v12, ""

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "\\s+"

    const-string v12, " "

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lru/stalker/anomaly/ModImport$Option;->about:Ljava/lang/String;

    .line 464
    :cond_3
    const-string v10, "<type\\s+name=\"([A-Za-z]+)\""

    invoke-static {v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 465
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v10, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    :cond_4
    const-string v10, "Optional"

    .line 466
    :goto_1
    const-string v11, "Required"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    iput-boolean v11, v9, Lru/stalker/anomaly/ModImport$Option;->required:Z

    .line 467
    iget-boolean v11, v9, Lru/stalker/anomaly/ModImport$Option;->required:Z

    if-nez v11, :cond_6

    const-string v11, "Recommended"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    if-eqz v8, :cond_5

    const-string v8, "SelectExactlyOne"

    .line 468
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "SelectAtLeastOne"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_2

    :cond_5
    move v8, v2

    goto :goto_3

    :cond_6
    :goto_2
    move v8, v3

    :goto_3
    iput-boolean v8, v9, Lru/stalker/anomaly/ModImport$Option;->def:Z

    .line 469
    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, p1, v9}, Lru/stalker/anomaly/ModImport;->folders(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/ModImport$Option;)V

    .line 471
    iget-object v8, v9, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    iget-object v8, p0, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    move v8, v2

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method static readFully(Ljava/io/InputStream;[BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    add-int v1, p2, v0

    sub-int v2, p3, v0

    .line 706
    invoke-virtual {p0, p1, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private static readRar(Lru/stalker/anomaly/ModImport$Archive;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 285
    iput-boolean v0, p0, Lru/stalker/anomaly/ModImport$Archive;->rar:Z

    .line 286
    new-instance v0, Lru/stalker/anomaly/ModRar;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModRar;-><init>(Landroid/os/ParcelFileDescriptor;)V

    .line 287
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->next()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 288
    new-instance v1, Lru/stalker/anomaly/ModImport$Item;

    invoke-direct {v1}, Lru/stalker/anomaly/ModImport$Item;-><init>()V

    .line 289
    iget-object v2, v0, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    iput-object v2, v1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    .line 290
    iget-wide v2, v0, Lru/stalker/anomaly/ModRar;->size:J

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lru/stalker/anomaly/ModImport$Item;->size:J

    .line 291
    iget-boolean v2, v0, Lru/stalker/anomaly/ModRar;->dir:Z

    iput-boolean v2, v1, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    .line 292
    iget-boolean v2, v0, Lru/stalker/anomaly/ModRar;->encrypted:Z

    if-nez v2, :cond_0

    .line 293
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 292
    :cond_0
    new-instance p0, Ljava/io/IOException;

    iget-object v1, v0, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0430\u0440\u0445\u0438\u0432 \u043f\u043e\u0434 \u043f\u0430\u0440\u043e\u043b\u0435\u043c: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    :cond_1
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 286
    :try_start_1
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static readSmall(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    iget-wide v0, p1, Lru/stalker/anomaly/ModImport$Item;->size:J

    const-wide/32 v2, 0x400000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_8

    .line 395
    iget-boolean v0, p0, Lru/stalker/anomaly/ModImport$Archive;->rar:Z

    const/4 v1, 0x0

    const v2, 0x8000

    if-eqz v0, :cond_3

    .line 396
    new-instance v0, Lru/stalker/anomaly/ModRar;

    iget-object p0, p0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ModRar;-><init>(Landroid/os/ParcelFileDescriptor;)V

    .line 397
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->next()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 398
    iget-object p0, v0, Lru/stalker/anomaly/ModRar;->name:Ljava/lang/String;

    iget-object v3, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 399
    :cond_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    iget-wide v3, p1, Lru/stalker/anomaly/ModImport$Item;->size:J

    long-to-int p1, v3

    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 400
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->stream()Ljava/io/InputStream;

    move-result-object p1

    .line 401
    new-array v2, v2, [B

    .line 403
    :goto_1
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {p0, v2, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 404
    :cond_1
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 406
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->close()V

    return-object p0

    :cond_2
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->close()V

    .line 407
    new-instance p0, Ljava/io/IOException;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u0430 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    .line 396
    :try_start_1
    invoke-virtual {v0}, Lru/stalker/anomaly/ModRar;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    .line 409
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;

    if-eqz v0, :cond_4

    .line 410
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 411
    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Item;->seven:Lru/stalker/anomaly/SevenZip$Entry;

    .line 412
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$Archive;->seven:Lru/stalker/anomaly/SevenZip;

    iget-object v1, v1, Lru/stalker/anomaly/SevenZip;->folders:Ljava/util/List;

    iget v2, p1, Lru/stalker/anomaly/SevenZip$Entry;->folder:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SevenZip$Folder;

    .line 415
    :try_start_2
    iget-object p0, p0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    iget-wide v2, v1, Lru/stalker/anomaly/SevenZip$Folder;->packPos:J

    iget-wide v4, v1, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    invoke-static {p0, v2, v3, v4, v5}, Lru/stalker/anomaly/ModImport;->stream(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;

    move-result-object p0

    new-instance v2, Lru/stalker/anomaly/ModImport$2;

    invoke-direct {v2, p1, v0}, Lru/stalker/anomaly/ModImport$2;-><init>(Lru/stalker/anomaly/SevenZip$Entry;Ljava/io/ByteArrayOutputStream;)V

    const-wide/16 v3, 0x0

    invoke-static {v1, p0, v3, v4, v2}, Lru/stalker/anomaly/SevenZip;->decodeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/SevenZip$FolderSink;)V
    :try_end_2
    .catch Lru/stalker/anomaly/ModImport$StopDecode; {:try_start_2 .. :try_end_2} :catch_0

    .line 428
    :catch_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 430
    :cond_4
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModImport;->zipEntry(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)Ljava/io/InputStream;

    move-result-object p0

    .line 431
    :try_start_3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    iget-wide v3, p1, Lru/stalker/anomaly/ModImport$Item;->size:J

    long-to-int p1, v3

    invoke-direct {v0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 432
    new-array p1, v2, [B

    .line 434
    :goto_3
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {v0, p1, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3

    .line 435
    :cond_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_6

    .line 436
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_6
    return-object p1

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_7

    .line 430
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw p1

    .line 394
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readZip(Lru/stalker/anomaly/ModImport$Archive;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 198
    iget-wide v1, v0, Lru/stalker/anomaly/ModImport$Archive;->fileSize:J

    const-wide/32 v3, 0x10015

    .line 199
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v10, v3

    .line 200
    new-array v8, v10, [B

    .line 201
    iget-object v5, v0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    int-to-long v3, v10

    sub-long v6, v1, v3

    const/4 v9, 0x0

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/ModImport;->readAt(Ljava/nio/channels/FileChannel;J[BII)V

    add-int/lit8 v10, v10, -0x16

    :goto_0
    const/4 v1, 0x6

    const/16 v2, 0x4b

    const/16 v3, 0x50

    if-ltz v10, :cond_1

    .line 204
    aget-byte v4, v8, v10

    if-ne v4, v3, :cond_0

    add-int/lit8 v4, v10, 0x1

    aget-byte v4, v8, v4

    if-ne v4, v2, :cond_0

    add-int/lit8 v4, v10, 0x2

    aget-byte v4, v8, v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v10, 0x3

    aget-byte v4, v8, v4

    if-ne v4, v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v10, v10, -0x1

    goto :goto_0

    :cond_1
    const/4 v10, -0x1

    :goto_1
    if-ltz v10, :cond_c

    add-int/lit8 v4, v10, 0xa

    const/4 v5, 0x2

    .line 206
    invoke-static {v8, v4, v5}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v6

    add-int/lit8 v4, v10, 0xc

    const/4 v9, 0x4

    invoke-static {v8, v4, v9}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v11

    add-int/lit8 v4, v10, 0x10

    invoke-static {v8, v4, v9}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    const/16 v4, 0x14

    const/16 v15, 0x8

    if-lt v10, v4, :cond_2

    add-int/lit8 v4, v10, -0x14

    .line 207
    aget-byte v4, v8, v4

    if-ne v4, v3, :cond_2

    add-int/lit8 v3, v10, -0x13

    aget-byte v3, v8, v3

    if-ne v3, v2, :cond_2

    add-int/lit8 v2, v10, -0x12

    aget-byte v2, v8, v2

    if-ne v2, v1, :cond_2

    add-int/lit8 v1, v10, -0x11

    aget-byte v1, v8, v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_2

    add-int/lit8 v10, v10, -0xc

    .line 208
    invoke-static {v8, v10, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v17

    const/16 v1, 0x38

    .line 209
    new-array v1, v1, [B

    .line 210
    iget-object v2, v0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    const/16 v20, 0x0

    const/16 v21, 0x38

    move-object/from16 v19, v1

    move-object/from16 v16, v2

    invoke-static/range {v16 .. v21}, Lru/stalker/anomaly/ModImport;->readAt(Ljava/nio/channels/FileChannel;J[BII)V

    const/16 v2, 0x20

    .line 211
    invoke-static {v1, v2, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v6

    const/16 v2, 0x28

    .line 212
    invoke-static {v1, v2, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v11

    const/16 v2, 0x30

    .line 213
    invoke-static {v1, v2, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    :cond_2
    move-wide/from16 v17, v13

    const-wide/32 v1, 0x10000000

    cmp-long v1, v11, v1

    if-gtz v1, :cond_b

    long-to-int v1, v11

    .line 216
    new-array v2, v1, [B

    .line 217
    iget-object v3, v0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    const/16 v20, 0x0

    move/from16 v21, v1

    move-object/from16 v19, v2

    move-object/from16 v16, v3

    invoke-static/range {v16 .. v21}, Lru/stalker/anomaly/ModImport;->readAt(Ljava/nio/channels/FileChannel;J[BII)V

    .line 218
    const-string v3, "IBM866"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    const/4 v4, 0x0

    const-wide/16 v10, 0x0

    :goto_2
    cmp-long v8, v10, v6

    if-gez v8, :cond_a

    add-int/lit8 v8, v4, 0x2e

    if-gt v8, v1, :cond_a

    .line 221
    invoke-static {v2, v4, v9}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v12

    const-wide/32 v16, 0x2014b50    # 1.6619997E-316

    cmp-long v12, v12, v16

    if-nez v12, :cond_9

    .line 222
    new-instance v12, Lru/stalker/anomaly/ModImport$Item;

    invoke-direct {v12}, Lru/stalker/anomaly/ModImport$Item;-><init>()V

    add-int/lit8 v13, v4, 0x8

    .line 223
    invoke-static {v2, v13, v5}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    long-to-int v13, v13

    iput v13, v12, Lru/stalker/anomaly/ModImport$Item;->flags:I

    add-int/lit8 v13, v4, 0xa

    .line 224
    invoke-static {v2, v13, v5}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    long-to-int v13, v13

    iput v13, v12, Lru/stalker/anomaly/ModImport$Item;->method:I

    add-int/lit8 v13, v4, 0x14

    .line 225
    invoke-static {v2, v13, v9}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    iput-wide v13, v12, Lru/stalker/anomaly/ModImport$Item;->csize:J

    add-int/lit8 v13, v4, 0x18

    .line 226
    invoke-static {v2, v13, v9}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    iput-wide v13, v12, Lru/stalker/anomaly/ModImport$Item;->size:J

    add-int/lit8 v13, v4, 0x1c

    .line 227
    invoke-static {v2, v13, v5}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v13

    long-to-int v13, v13

    add-int/lit8 v14, v4, 0x1e

    move-wide/from16 v17, v10

    invoke-static {v2, v14, v5}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v9

    long-to-int v9, v9

    add-int/lit8 v10, v4, 0x20

    invoke-static {v2, v10, v5}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v10

    long-to-int v10, v10

    add-int/lit8 v11, v4, 0x2a

    move-wide/from16 v20, v6

    const/4 v14, 0x4

    .line 228
    invoke-static {v2, v11, v14}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v5

    iput-wide v5, v12, Lru/stalker/anomaly/ModImport$Item;->localHeader:J

    .line 229
    new-instance v5, Ljava/lang/String;

    iget v6, v12, Lru/stalker/anomaly/ModImport$Item;->flags:I

    and-int/lit16 v6, v6, 0x800

    if-eqz v6, :cond_3

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    goto :goto_3

    :cond_3
    move-object v6, v3

    :goto_3
    invoke-direct {v5, v2, v8, v13, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/16 v6, 0x5c

    const/16 v7, 0x2f

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v12, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    add-int/2addr v8, v13

    add-int v5, v8, v9

    :goto_4
    add-int/lit8 v6, v8, 0x4

    if-gt v6, v5, :cond_8

    move-object v11, v3

    move v14, v4

    const/4 v7, 0x2

    .line 232
    invoke-static {v2, v8, v7}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v3

    long-to-int v3, v3

    add-int/lit8 v4, v8, 0x2

    move/from16 v19, v5

    invoke-static {v2, v4, v7}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x1

    if-ne v3, v5, :cond_6

    move v3, v8

    .line 235
    iget-wide v7, v12, Lru/stalker/anomaly/ModImport$Item;->size:J

    const-wide v22, 0xffffffffL

    cmp-long v7, v7, v22

    if-nez v7, :cond_4

    invoke-static {v2, v6, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v6

    iput-wide v6, v12, Lru/stalker/anomaly/ModImport$Item;->size:J

    add-int/lit8 v6, v3, 0xc

    .line 236
    :cond_4
    iget-wide v7, v12, Lru/stalker/anomaly/ModImport$Item;->csize:J

    cmp-long v7, v7, v22

    if-nez v7, :cond_5

    invoke-static {v2, v6, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v7

    iput-wide v7, v12, Lru/stalker/anomaly/ModImport$Item;->csize:J

    add-int/lit8 v6, v6, 0x8

    .line 237
    :cond_5
    iget-wide v7, v12, Lru/stalker/anomaly/ModImport$Item;->localHeader:J

    cmp-long v7, v7, v22

    if-nez v7, :cond_7

    invoke-static {v2, v6, v15}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v6

    iput-wide v6, v12, Lru/stalker/anomaly/ModImport$Item;->localHeader:J

    goto :goto_5

    :cond_6
    move v3, v8

    :cond_7
    :goto_5
    const/16 v16, 0x4

    add-int/lit8 v4, v4, 0x4

    add-int v8, v3, v4

    move-object v3, v11

    move v4, v14

    move/from16 v5, v19

    goto :goto_4

    :cond_8
    move-object v11, v3

    move v14, v4

    const/16 v16, 0x4

    .line 241
    iget-object v3, v12, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v12, Lru/stalker/anomaly/ModImport$Item;->dir:Z

    .line 242
    iget-object v3, v0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x2e

    add-int/2addr v13, v9

    add-int/2addr v13, v10

    add-int v4, v14, v13

    const-wide/16 v6, 0x1

    add-long v6, v17, v6

    move-object v3, v11

    move/from16 v9, v16

    const/4 v5, 0x2

    move-wide v10, v6

    move-wide/from16 v6, v20

    goto/16 :goto_2

    .line 221
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "zip: \u0438\u0441\u043f\u043e\u0440\u0447\u0435\u043d\u043e \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    return-void

    .line 215
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "zip: \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0435"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "zip: \u043d\u0435\u0442 \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u2014 \u0430\u0440\u0445\u0438\u0432 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d \u0438\u043b\u0438 \u043d\u0435\u0434\u043e\u043a\u0430\u0447\u0430\u043d"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static rootOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 310
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 311
    const-string v1, "gamedata/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    :goto_0
    if-lez v2, :cond_0

    add-int/lit8 v3, v2, -0x1

    .line 312
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2f

    if-eq v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    if-ltz v2, :cond_1

    add-int/lit8 v2, v2, 0x9

    .line 313
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 314
    :cond_1
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move v2, v1

    move v3, v2

    .line 316
    :goto_1
    array-length v4, v0

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_4

    .line 317
    sget-object v4, Lru/stalker/anomaly/ModImport;->TOP:[Ljava/lang/String;

    array-length v5, v4

    move v6, v1

    :goto_2
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    aget-object v8, v0, v2

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 318
    :cond_3
    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static skipped(Ljava/lang/String;Lru/stalker/anomaly/ModImport$Result;)Z
    .locals 2

    .line 801
    const-string v0, "shaders/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v0, "shaders/gl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget p0, p1, Lru/stalker/anomaly/ModImport$Result;->skippedShaders:I

    add-int/2addr p0, v1

    iput p0, p1, Lru/stalker/anomaly/ModImport$Result;->skippedShaders:I

    return v1

    .line 802
    :cond_0
    const-string v0, "bin/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".dll"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".exe"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".pdb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 803
    :cond_1
    const-string p1, "fsgame.ltx"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "appdata/"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    return v1

    .line 802
    :cond_4
    :goto_1
    iget p0, p1, Lru/stalker/anomaly/ModImport$Result;->skippedBin:I

    add-int/2addr p0, v1

    iput p0, p1, Lru/stalker/anomaly/ModImport$Result;->skippedBin:I

    return v1
.end method

.method private static stream(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;
    .locals 6

    .line 169
    new-instance v0, Lru/stalker/anomaly/ModImport$1;

    move-object v5, p0

    move-wide v1, p1

    move-wide v3, p3

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModImport$1;-><init>(JJLjava/nio/channels/FileChannel;)V

    return-object v0
.end method

.method private static target(Ljava/lang/String;Ljava/util/List;[I)Ljava/lang/String;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Option;",
            ">;[I)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    .line 516
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    move-object/from16 v3, p1

    .line 517
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModImport$Option;

    iget-object v4, v4, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 518
    aget-object v6, v5, v1

    const-string v7, "@db"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/16 v7, 0x2f

    const/4 v8, 0x1

    if-eqz v6, :cond_1

    .line 519
    invoke-static {p0}, Lru/stalker/anomaly/ModImport;->isDb(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 520
    invoke-virtual {p0, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/2addr v0, v8

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "@db/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 521
    aput v2, p2, v1

    goto :goto_1

    .line 525
    :cond_1
    aget-object v12, v5, v1

    .line 526
    const-string v6, "/"

    invoke-virtual {v12, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_2

    .line 527
    :cond_2
    invoke-virtual {p0, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    move v10, v9

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v13, 0x0

    .line 526
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v10, 0x1

    const/4 v11, 0x0

    move-object v9, p0

    invoke-virtual/range {v9 .. v14}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v10

    :goto_3
    if-nez v10, :cond_4

    goto :goto_1

    .line 529
    :cond_4
    invoke-virtual {v12, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {p0, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/2addr v7, v8

    goto :goto_5

    :cond_6
    :goto_4
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v7

    :goto_5
    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 531
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 532
    const-string v11, "gamedata/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    const/16 v10, 0x9

    invoke-virtual {v7, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 533
    :cond_7
    aget-object v5, v5, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "^/+"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 534
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_0

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto/16 :goto_1

    .line 536
    :cond_8
    aput v2, p2, v1

    move-object v0, v5

    goto/16 :goto_1

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_a
    return-object v0
.end method

.method private static textual(Ljava/lang/String;)Z
    .locals 1

    .line 797
    const-string v0, ".script"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".ltx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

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

.method private static topIndex(Ljava/lang/String;)I
    .locals 3

    .line 301
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 302
    :goto_0
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_1

    .line 303
    aget-object v1, p0, v0

    const-string v2, "gamedata"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static zipEntry(Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Item;)Ljava/io/InputStream;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    iget v0, p1, Lru/stalker/anomaly/ModImport$Item;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_3

    const/16 v0, 0x1e

    .line 249
    new-array v5, v0, [B

    .line 250
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    iget-wide v3, p1, Lru/stalker/anomaly/ModImport$Item;->localHeader:J

    const/4 v6, 0x0

    const/16 v7, 0x1e

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/ModImport;->readAt(Ljava/nio/channels/FileChannel;J[BII)V

    const/4 v0, 0x0

    const/4 v2, 0x4

    .line 251
    invoke-static {v5, v0, v2}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v2

    const-wide/32 v6, 0x4034b50

    cmp-long v0, v2, v6

    if-nez v0, :cond_2

    .line 252
    iget-wide v2, p1, Lru/stalker/anomaly/ModImport$Item;->localHeader:J

    const-wide/16 v6, 0x1e

    add-long/2addr v2, v6

    const/16 v0, 0x1a

    const/4 v4, 0x2

    invoke-static {v5, v0, v4}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v6

    add-long/2addr v2, v6

    const/16 v0, 0x1c

    invoke-static {v5, v0, v4}, Lru/stalker/anomaly/ModImport;->le([BII)J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 253
    iget-object p0, p0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    iget-wide v4, p1, Lru/stalker/anomaly/ModImport$Item;->csize:J

    invoke-static {p0, v2, v3, v4, v5}, Lru/stalker/anomaly/ModImport;->stream(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;

    move-result-object p0

    .line 254
    iget v0, p1, Lru/stalker/anomaly/ModImport$Item;->method:I

    if-nez v0, :cond_0

    return-object p0

    .line 255
    :cond_0
    iget v0, p1, Lru/stalker/anomaly/ModImport$Item;->method:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_1

    new-instance p1, Ljava/util/zip/InflaterInputStream;

    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    const/high16 v1, 0x10000

    invoke-direct {p1, p0, v0, v1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    return-object p1

    .line 256
    :cond_1
    new-instance p0, Ljava/io/IOException;

    iget v0, p1, Lru/stalker/anomaly/ModImport$Item;->method:I

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "zip: \u0441\u043f\u043e\u0441\u043e\u0431 \u0441\u0436\u0430\u0442\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442\u0441\u044f ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "). \u041f\u0435\u0440\u0435\u043f\u0430\u043a\u0443\u0439\u0442\u0435 \u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u044b\u0447\u043d\u044b\u043c zip \u0438\u043b\u0438 7z."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 251
    :cond_2
    new-instance p0, Ljava/io/IOException;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "zip: \u0438\u0441\u043f\u043e\u0440\u0447\u0435\u043d \u0444\u0430\u0439\u043b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 248
    :cond_3
    new-instance p0, Ljava/io/IOException;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Item;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0444\u0430\u0439\u043b \u0432 \u0430\u0440\u0445\u0438\u0432\u0435 \u043f\u043e\u0434 \u043f\u0430\u0440\u043e\u043b\u0435\u043c: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
