.class final Lru/stalker/anomaly/ArchiveCheck;
.super Ljava/lang/Object;
.source "ArchiveCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ArchiveCheck$Entry;,
        Lru/stalker/anomaly/ArchiveCheck$Result;,
        Lru/stalker/anomaly/ArchiveCheck$Progress;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static verify(Ljava/io/InputStream;Ljava/util/function/Function;Ljava/util/function/BooleanSupplier;Lru/stalker/anomaly/ArchiveCheck$Progress;)Lru/stalker/anomaly/ArchiveCheck$Result;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/function/BooleanSupplier;",
            "Lru/stalker/anomaly/ArchiveCheck$Progress;",
            ")",
            "Lru/stalker/anomaly/ArchiveCheck$Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 44
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v4, p0

    invoke-direct {v0, v4, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 45
    :goto_0
    :try_start_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 46
    const-string v4, "db/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    const-string v4, "\\t"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 48
    array-length v4, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1

    .line 50
    :try_start_1
    new-instance v6, Lru/stalker/anomaly/ArchiveCheck$Entry;

    aget-object v7, v0, v3

    const/4 v3, 0x1

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    const/4 v3, 0x2

    aget-object v0, v0, v3

    const/16 v3, 0x10

    invoke-static {v0, v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v10

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/ArchiveCheck$Entry;-><init>(Ljava/lang/String;JJ)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    goto :goto_0

    :catch_0
    move-exception v0

    .line 52
    :try_start_2
    new-instance v1, Ljava/io/IOException;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0440\u0430\u0437\u043c\u0435\u0440 \u0438\u043b\u0438 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u0443\u044e \u0441\u0443\u043c\u043c\u0443 \u0430\u0440\u0445\u0438\u0432\u0430."

    invoke-direct {v1, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 48
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0412 \u0442\u0430\u0431\u043b\u0438\u0446\u0435 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u044b \u0440\u0430\u0437\u043c\u0435\u0440 \u0438\u043b\u0438 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u0430\u044f \u0441\u0443\u043c\u043c\u0430."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 55
    :cond_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 56
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    const/high16 v0, 0x20000

    .line 58
    new-array v2, v0, [B

    .line 59
    new-instance v4, Lru/stalker/anomaly/ArchiveCheck$Result;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v4, v0}, Lru/stalker/anomaly/ArchiveCheck$Result;-><init>(I)V

    move v5, v3

    .line 60
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_a

    .line 61
    invoke-interface/range {p2 .. p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_3

    return-object v6

    .line 62
    :cond_3
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lru/stalker/anomaly/ArchiveCheck$Entry;

    .line 63
    iget-object v0, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    move-object/from16 v9, p3

    invoke-interface {v9, v0, v5, v8}, Lru/stalker/anomaly/ArchiveCheck$Progress;->checking(Ljava/lang/String;II)V

    .line 64
    iget-object v0, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    move-object/from16 v8, p1

    invoke-interface {v8, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    if-nez v0, :cond_4

    .line 66
    iget-object v0, v4, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    iget-object v6, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u2014 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u0430"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4

    .line 69
    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v10

    iget-wide v12, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->bytes:J

    cmp-long v10, v10, v12

    if-eqz v10, :cond_5

    .line 70
    iget-object v0, v4, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    iget-object v6, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u2014 \u0440\u0430\u0437\u043c\u0435\u0440 \u043e\u0442\u043b\u0438\u0447\u0430\u0435\u0442\u0441\u044f"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4

    .line 74
    :cond_5
    new-instance v10, Ljava/util/zip/CRC32;

    invoke-direct {v10}, Ljava/util/zip/CRC32;-><init>()V

    .line 76
    :try_start_3
    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    const-wide/16 v12, 0x0

    .line 77
    :goto_2
    :try_start_4
    invoke-virtual {v11, v2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v14, -0x1

    if-eq v0, v14, :cond_7

    .line 78
    invoke-interface/range {p2 .. p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v14, :cond_6

    .line 82
    :try_start_5
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    return-object v6

    .line 79
    :cond_6
    :try_start_6
    invoke-virtual {v10, v2, v3, v0}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    int-to-long v14, v0

    add-long/2addr v12, v14

    goto :goto_2

    .line 82
    :cond_7
    :try_start_7
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    .line 86
    iget-wide v14, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->bytes:J

    cmp-long v0, v12, v14

    if-nez v0, :cond_8

    invoke-virtual {v10}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v10

    iget-wide v12, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->crc:J

    cmp-long v0, v10, v12

    if-eqz v0, :cond_9

    .line 87
    :cond_8
    iget-object v0, v4, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    iget-object v6, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u2014 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u0430\u044f \u0441\u0443\u043c\u043c\u0430 \u043e\u0442\u043b\u0438\u0447\u0430\u0435\u0442\u0441\u044f"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v6, v0

    .line 76
    :try_start_8
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v6
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    .line 83
    :catch_1
    iget-object v0, v4, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    iget-object v6, v7, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u2014 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_a
    return-object v4

    .line 56
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0422\u0430\u0431\u043b\u0438\u0446\u0430 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u043f\u0443\u0441\u0442\u0430."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_2
    move-exception v0

    move-object v1, v0

    .line 44
    :try_start_a
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v1
.end method
