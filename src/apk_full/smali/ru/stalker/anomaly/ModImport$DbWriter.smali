.class final Lru/stalker/anomaly/ModImport$DbWriter;
.super Ljava/lang/Object;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DbWriter"
.end annotation


# instance fields
.field final buf:[B

.field cur:Ljava/io/File;

.field dataStart:J

.field final dir:Ljava/io/File;

.field final done:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final id:Ljava/lang/String;

.field out:Ljava/io/RandomAccessFile;

.field part:I

.field final toc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final tocIndex:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final tocPrio:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 556
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 546
    iput v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->part:I

    .line 550
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    .line 551
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->tocIndex:Ljava/util/Map;

    .line 552
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->tocPrio:Ljava/util/Map;

    .line 553
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->done:Ljava/util/List;

    const/high16 v0, 0x10000

    .line 554
    new-array v0, v0, [B

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->buf:[B

    .line 557
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dir:Ljava/io/File;

    .line 558
    iput-object p2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->id:Ljava/lang/String;

    return-void
.end method

.method private begin()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 562
    iget v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->part:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->part:I

    .line 563
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dir:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/anomaly/ModImport$DbWriter;->id:Ljava/lang/String;

    iget v4, p0, Lru/stalker/anomaly/ModImport$DbWriter;->part:I

    if-ne v4, v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "_"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".db.part"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->cur:Ljava/io/File;

    .line 564
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->cur:Ljava/io/File;

    const-string v2, "rw"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    const-wide/16 v1, 0x0

    .line 565
    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 566
    const-string v0, "[header]\r\nauto_load = true\r\ncreator = \"stalker-mobile.ru (\u0442\u0435\u043b\u0435\u0444\u043e\u043d)\"\r\nentry_point = $fs_root$\\gamedata\\\r\n"

    sget-object v1, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    .line 567
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 568
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    const/16 v2, 0x29a

    invoke-static {v2}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 569
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    array-length v2, v0

    invoke-static {v2}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 570
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 571
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dataStart:J

    .line 572
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    const/4 v1, 0x0

    invoke-static {v1}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 573
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-static {v1}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->write([B)V

    .line 574
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 575
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->tocIndex:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 576
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->tocPrio:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private copy(Ljava/io/InputStream;JLjava/util/zip/CRC32;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-wide v0, p2

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 605
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->buf:[B

    array-length v3, v2

    int-to-long v3, v3

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-lez v2, :cond_0

    .line 607
    iget-object v3, p0, Lru/stalker/anomaly/ModImport$DbWriter;->buf:[B

    invoke-virtual {p4, v3, v4, v2}, Ljava/util/zip/CRC32;->update([BII)V

    .line 608
    iget-object v3, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    iget-object v5, p0, Lru/stalker/anomaly/ModImport$DbWriter;->buf:[B

    invoke-virtual {v3, v5, v4, v2}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v2, v2

    sub-long/2addr v0, v2

    goto :goto_0

    .line 606
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-wide p2
.end method

.method private static entry(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;JIJ)V
    .locals 2

    .line 683
    sget-object v0, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 684
    array-length v0, p1

    add-int/lit8 v0, v0, 0x10

    and-int/lit16 v1, v0, 0xff

    .line 685
    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 686
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    long-to-int p2, p2

    .line 687
    invoke-static {p2}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object p3

    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-virtual {p0, p3, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 688
    invoke-static {p2}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object p2

    invoke-virtual {p0, p2, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 689
    invoke-static {p4}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object p2

    invoke-virtual {p0, p2, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 690
    array-length p2, p1

    invoke-virtual {p0, p1, v0, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    long-to-int p1, p5

    .line 691
    invoke-static {p1}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return-void
.end method

.method private static skip(Ljava/io/InputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8000

    .line 615
    new-array v1, v0, [B

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_1

    int-to-long v2, v0

    .line 617
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    int-to-long v2, v2

    sub-long/2addr p1, v2

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private writeDds(Ljava/io/InputStream;JLjava/util/zip/CRC32;Lru/stalker/anomaly/ModImport$Result;)J
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x94

    .line 625
    new-array v0, v0, [B

    const-wide/16 v1, 0x94

    .line 626
    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lru/stalker/anomaly/ModImport;->readFully(Ljava/io/InputStream;[BII)I

    move-result v1

    int-to-long v3, v1

    sub-long v5, p2, v3

    const/16 v7, 0x80

    if-lt v1, v7, :cond_0

    .line 628
    invoke-static {v0, v1, p2, p3}, Lru/stalker/anomaly/ModImport$DdsCap;->plan([BIJ)Lru/stalker/anomaly/ModImport$DdsCap;

    move-result-object v7

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    if-nez v7, :cond_1

    .line 629
    invoke-static {v0, v1, p2, p3}, Lru/stalker/anomaly/ModImport$DdsCap;->rawHeavy([BIJ)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 630
    iget v8, p5, Lru/stalker/anomaly/ModImport$Result;->rawHeavy:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p5, Lru/stalker/anomaly/ModImport$Result;->rawHeavy:I

    .line 631
    iget-wide v8, p5, Lru/stalker/anomaly/ModImport$Result;->rawHeavyBytes:J

    add-long/2addr v8, p2

    iput-wide v8, p5, Lru/stalker/anomaly/ModImport$Result;->rawHeavyBytes:J

    :cond_1
    if-nez v7, :cond_2

    .line 634
    invoke-virtual {p4, v0, v2, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 635
    iget-object p2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {p2, v0, v2, v1}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 636
    invoke-direct {p0, p1, v5, v6, p4}, Lru/stalker/anomaly/ModImport$DbWriter;->copy(Ljava/io/InputStream;JLjava/util/zip/CRC32;)J

    move-result-wide p1

    add-long/2addr v3, p1

    return-wide v3

    .line 638
    :cond_2
    iget v3, p5, Lru/stalker/anomaly/ModImport$Result;->capped:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p5, Lru/stalker/anomaly/ModImport$Result;->capped:I

    .line 639
    iget-object p5, v7, Lru/stalker/anomaly/ModImport$DdsCap;->header:[B

    .line 640
    array-length v3, p5

    invoke-virtual {p4, p5, v2, v3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 641
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, p5}, Ljava/io/RandomAccessFile;->write([B)V

    .line 643
    new-instance v2, Ljava/io/SequenceInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget v4, v7, Lru/stalker/anomaly/ModImport$DdsCap;->head:I

    iget v5, v7, Lru/stalker/anomaly/ModImport$DdsCap;->head:I

    sub-int/2addr v1, v5

    invoke-direct {v3, v0, v4, v1}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v2, v3, p1}, Ljava/io/SequenceInputStream;-><init>(Ljava/io/InputStream;Ljava/io/InputStream;)V

    .line 644
    iget p1, v7, Lru/stalker/anomaly/ModImport$DdsCap;->head:I

    int-to-long v0, p1

    sub-long/2addr p2, v0

    .line 645
    iget-wide v0, v7, Lru/stalker/anomaly/ModImport$DdsCap;->skip:J

    invoke-static {v2, v0, v1}, Lru/stalker/anomaly/ModImport$DbWriter;->skip(Ljava/io/InputStream;J)V

    .line 646
    iget-wide v0, v7, Lru/stalker/anomaly/ModImport$DdsCap;->keep:J

    invoke-direct {p0, v2, v0, v1, p4}, Lru/stalker/anomaly/ModImport$DbWriter;->copy(Ljava/io/InputStream;JLjava/util/zip/CRC32;)J

    .line 647
    iget-wide v0, v7, Lru/stalker/anomaly/ModImport$DdsCap;->skip:J

    sub-long/2addr p2, v0

    iget-wide v0, v7, Lru/stalker/anomaly/ModImport$DdsCap;->keep:J

    sub-long/2addr p2, v0

    invoke-static {v2, p2, p3}, Lru/stalker/anomaly/ModImport$DbWriter;->skip(Ljava/io/InputStream;J)V

    .line 648
    array-length p1, p5

    int-to-long p1, p1

    iget-wide p3, v7, Lru/stalker/anomaly/ModImport$DdsCap;->keep:J

    add-long/2addr p1, p3

    return-wide p1
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 695
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 696
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->cur:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 697
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 698
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->done:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 699
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method add(Ljava/lang/String;Ljava/io/InputStream;JILru/stalker/anomaly/ModImport$Result;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 581
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->tocPrio:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 582
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le v0, p5, :cond_0

    invoke-static {p2, p3, p4}, Lru/stalker/anomaly/ModImport$DbWriter;->skip(Ljava/io/InputStream;J)V

    return-void

    .line 583
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    add-long/2addr v0, p3

    const-wide/32 v2, 0x713fb300

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 584
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/ModImport$DbWriter;->finish()V

    .line 585
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/ModImport$DbWriter;->begin()V

    .line 587
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 588
    new-instance v6, Ljava/util/zip/CRC32;

    invoke-direct {v6}, Ljava/util/zip/CRC32;-><init>()V

    .line 590
    const-string v2, ".dds"

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-wide/16 v2, 0x80

    cmp-long v2, p3, v2

    if-lez v2, :cond_4

    move-object v2, p0

    move-object v3, p2

    move-wide v4, p3

    move-object v7, p6

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/ModImport$DbWriter;->writeDds(Ljava/io/InputStream;JLjava/util/zip/CRC32;Lru/stalker/anomaly/ModImport$Result;)J

    move-result-wide p2

    goto :goto_0

    :cond_4
    move-object v2, p0

    move-object v3, p2

    move-wide v4, p3

    .line 591
    invoke-direct {p0, v3, v4, v5, v6}, Lru/stalker/anomaly/ModImport$DbWriter;->copy(Ljava/io/InputStream;JLjava/util/zip/CRC32;)J

    move-result-wide p2

    .line 592
    :goto_0
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v6}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p3

    long-to-int p3, p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    .line 593
    iget-object p3, v2, Lru/stalker/anomaly/ModImport$DbWriter;->tocIndex:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    if-eqz p3, :cond_5

    .line 594
    iget-object p4, v2, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {p4, p3, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 596
    :cond_5
    iget-object p3, v2, Lru/stalker/anomaly/ModImport$DbWriter;->tocIndex:Ljava/util/Map;

    iget-object p4, v2, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p3, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    iget-object p3, v2, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 599
    :goto_1
    iget-object p2, v2, Lru/stalker/anomaly/ModImport$DbWriter;->tocPrio:Ljava/util/Map;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method finish()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 652
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    return-void

    .line 653
    :cond_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 654
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    iget-wide v3, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dataStart:J

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 655
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    const/4 v3, 0x0

    invoke-static {v3}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->write([B)V

    .line 656
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dataStart:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x8

    sub-long/2addr v4, v6

    long-to-int v4, v4

    invoke-static {v4}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->write([B)V

    .line 657
    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 658
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 659
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 660
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v11, 0x2f

    const/4 v12, 0x1

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    .line 661
    aget-object v2, v2, v3

    check-cast v2, Ljava/lang/String;

    .line 662
    const-string v5, "/"

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 663
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v6, v3

    .line 664
    :goto_0
    array-length v7, v2

    sub-int/2addr v7, v12

    if-ge v6, v7, :cond_1

    .line 665
    aget-object v7, v2, v6

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 666
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 669
    :cond_2
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v2, 0x5c

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v11, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v4 .. v10}, Lru/stalker/anomaly/ModImport$DbWriter;->entry(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;JIJ)V

    goto :goto_1

    .line 670
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->toc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    aget-object v5, v1, v3

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5, v11, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    aget-object v6, v1, v12

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    const/4 v8, 0x2

    aget-object v8, v1, v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x3

    aget-object v1, v1, v9

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-static/range {v4 .. v10}, Lru/stalker/anomaly/ModImport$DbWriter;->entry(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;JIJ)V

    goto :goto_2

    .line 671
    :cond_4
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 672
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-static {v12}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 673
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    array-length v2, v0

    invoke-static {v2}, Lru/stalker/anomaly/ModImport;->le32(I)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 674
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 675
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    const/4 v0, 0x0

    .line 676
    iput-object v0, p0, Lru/stalker/anomaly/ModImport$DbWriter;->out:Ljava/io/RandomAccessFile;

    .line 677
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->dir:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ModImport$DbWriter;->cur:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".db.part"

    const-string v4, ".db"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 678
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->cur:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 679
    iget-object v1, p0, Lru/stalker/anomaly/ModImport$DbWriter;->done:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 678
    :cond_5
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
