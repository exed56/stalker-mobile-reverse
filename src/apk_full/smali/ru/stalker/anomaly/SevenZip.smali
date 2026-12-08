.class final Lru/stalker/anomaly/SevenZip;
.super Ljava/lang/Object;
.source "SevenZip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SevenZip$RawFolder;,
        Lru/stalker/anomaly/SevenZip$Folder;,
        Lru/stalker/anomaly/SevenZip$Buf;,
        Lru/stalker/anomaly/SevenZip$Streams;,
        Lru/stalker/anomaly/SevenZip$Entry;,
        Lru/stalker/anomaly/SevenZip$Ranges;,
        Lru/stalker/anomaly/SevenZip$FolderSink;
    }
.end annotation


# static fields
.field private static final SIGNATURE:[B


# instance fields
.field final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SevenZip$Entry;",
            ">;"
        }
    .end annotation
.end field

.field final folders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SevenZip$Folder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    .line 77
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/anomaly/SevenZip;->SIGNATURE:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x37t
        0x7at
        -0x44t
        -0x51t
        0x27t
        0x1ct
    .end array-data
.end method

.method constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SevenZip;->folders:Ljava/util/List;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SevenZip;->entries:Ljava/util/List;

    return-void
.end method

.method static decodeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/SevenZip$FolderSink;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 464
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;

    invoke-direct {v0, p4}, Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SevenZip$FolderSink;)V

    .line 465
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isCopy()Z

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    const/high16 v0, 0x10000

    .line 466
    new-array v1, v0, [B

    .line 467
    iget-wide v7, p0, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    sub-long/2addr v7, p2

    :goto_0
    cmp-long p0, v7, v2

    if-lez p0, :cond_1

    int-to-long v9, v0

    .line 469
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int p0, v9

    invoke-virtual {p1, v1, v4, p0}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    if-lez p0, :cond_0

    .line 471
    invoke-interface {p4, v1, v4, p0}, Lru/stalker/anomaly/SevenZip$FolderSink;->data([BII)V

    int-to-long v9, p0

    sub-long/2addr v7, v9

    goto :goto_0

    .line 470
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void

    .line 476
    :cond_2
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->dictSize()I

    move-result v1

    const/4 v5, -0x1

    if-eq v1, v5, :cond_6

    const/high16 v5, 0x40000000    # 2.0f

    if-gt v1, v5, :cond_6

    .line 478
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isLzma()Z

    move-result v5

    const-wide/16 v7, 0x1000

    if-eqz v5, :cond_4

    cmp-long v2, p2, v2

    if-nez v2, :cond_3

    .line 480
    new-instance v2, Lru/stalker/anomaly/LzmaDecoder;

    int-to-long v5, v1

    iget-wide v9, p0, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v1, v5

    invoke-direct {v2, v1}, Lru/stalker/anomaly/LzmaDecoder;-><init>(I)V

    .line 481
    iget-object v1, p0, Lru/stalker/anomaly/SevenZip$Folder;->props:[B

    aget-byte v1, v1, v4

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v2, v1}, Lru/stalker/anomaly/LzmaDecoder;->setProps(I)V

    .line 482
    invoke-virtual {v2}, Lru/stalker/anomaly/LzmaDecoder;->resetDict()V

    .line 483
    invoke-virtual {v2}, Lru/stalker/anomaly/LzmaDecoder;->resetState()V

    .line 484
    iget-wide v3, p0, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    invoke-virtual {v2, p1, v3, v4}, Lru/stalker/anomaly/LzmaDecoder;->begin(Ljava/io/InputStream;J)V

    .line 485
    iget-wide p0, p0, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    invoke-virtual {v2, p0, p1, v0}, Lru/stalker/anomaly/LzmaDecoder;->decode(JLru/stalker/anomaly/LzmaDecoder$Sink;)Z

    .line 486
    invoke-virtual {v2, v0}, Lru/stalker/anomaly/LzmaDecoder;->flush(Lru/stalker/anomaly/LzmaDecoder$Sink;)V

    return-void

    .line 479
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: LZMA \u043d\u0435\u043b\u044c\u0437\u044f \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c \u0441 \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u044b"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 489
    :cond_4
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isLzma2()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 490
    new-instance v3, Lru/stalker/anomaly/LzmaDecoder;

    int-to-long v0, v1

    iget-wide v4, p0, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p0, v0

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LzmaDecoder;-><init>(I)V

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p1

    move-wide v1, p2

    move-object v6, p4

    .line 491
    invoke-static/range {v0 .. v6}, Lru/stalker/anomaly/SevenZip;->lzma2(Ljava/io/InputStream;JLru/stalker/anomaly/LzmaDecoder;ZZLru/stalker/anomaly/SevenZip$FolderSink;)V

    return-void

    .line 489
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: \u0441\u043f\u043e\u0441\u043e\u0431 \u0441\u0436\u0430\u0442\u0438\u044f \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442\u0441\u044f"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 477
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: \u0441\u043b\u043e\u0432\u0430\u0440\u044c \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439 \u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static decodeFolderFrom(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JJLru/stalker/anomaly/SevenZip$FolderSink;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_0

    .line 558
    invoke-static {p0, p1, v0, v1, p6}, Lru/stalker/anomaly/SevenZip;->decodeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/SevenZip$FolderSink;)V

    return-void

    .line 561
    :cond_0
    new-instance v0, Lru/stalker/anomaly/SevenZip$2;

    invoke-direct {v0, p6, p4, p5}, Lru/stalker/anomaly/SevenZip$2;-><init>(Lru/stalker/anomaly/SevenZip$FolderSink;J)V

    invoke-static {p0, p1, p2, p3, v0}, Lru/stalker/anomaly/SevenZip;->decodeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/SevenZip$FolderSink;)V

    return-void
.end method

.method private static lzma2(Ljava/io/InputStream;JLru/stalker/anomaly/LzmaDecoder;ZZLru/stalker/anomaly/SevenZip$FolderSink;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 509
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;

    invoke-direct {v0, p6}, Lru/stalker/anomaly/SevenZip$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SevenZip$FolderSink;)V

    .line 513
    :goto_0
    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/16 v2, 0xe0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v1, v2, :cond_3

    if-ne v1, v4, :cond_1

    goto :goto_1

    :cond_1
    if-nez p4, :cond_2

    goto :goto_2

    .line 523
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: LZMA2 \u043d\u0430\u0447\u0438\u043d\u0430\u0435\u0442\u0441\u044f \u0431\u0435\u0437 \u0441\u0431\u0440\u043e\u0441\u0430 \u0441\u043b\u043e\u0432\u0430\u0440\u044f"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 517
    :cond_3
    :goto_1
    invoke-virtual {p3, v0}, Lru/stalker/anomaly/LzmaDecoder;->flush(Lru/stalker/anomaly/LzmaDecoder$Sink;)V

    .line 518
    iget-wide v5, p3, Lru/stalker/anomaly/LzmaDecoder;->total:J

    invoke-interface {p6, p1, p2, v5, v6}, Lru/stalker/anomaly/SevenZip$FolderSink;->checkpoint(JJ)V

    .line 519
    invoke-virtual {p3}, Lru/stalker/anomaly/LzmaDecoder;->resetDict()V

    move p4, v3

    if-ne v1, v4, :cond_4

    move p5, v4

    :cond_4
    :goto_2
    const/16 v2, 0x80

    if-lt v1, v2, :cond_8

    and-int/lit8 v2, v1, 0x1f

    shl-int/lit8 v2, v2, 0x10

    .line 526
    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    add-int/2addr v2, v5

    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v5

    add-int/2addr v2, v5

    add-int/2addr v2, v4

    .line 527
    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v6

    add-int/2addr v5, v6

    add-int/2addr v5, v4

    const-wide/16 v6, 0x5

    add-long/2addr v6, p1

    const/16 v4, 0xc0

    if-lt v1, v4, :cond_5

    .line 530
    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result p5

    invoke-virtual {p3, p5}, Lru/stalker/anomaly/LzmaDecoder;->setProps(I)V

    const-wide/16 v6, 0x6

    add-long/2addr v6, p1

    goto :goto_3

    :cond_5
    if-nez p5, :cond_7

    move v3, p5

    :goto_3
    const/16 p1, 0xa0

    if-lt v1, p1, :cond_6

    .line 536
    invoke-virtual {p3}, Lru/stalker/anomaly/LzmaDecoder;->resetState()V

    :cond_6
    int-to-long p1, v5

    .line 537
    invoke-virtual {p3, p0, p1, p2}, Lru/stalker/anomaly/LzmaDecoder;->begin(Ljava/io/InputStream;J)V

    int-to-long v1, v2

    .line 538
    invoke-virtual {p3, v1, v2, v0}, Lru/stalker/anomaly/LzmaDecoder;->decode(JLru/stalker/anomaly/LzmaDecoder$Sink;)Z

    .line 539
    invoke-virtual {p3}, Lru/stalker/anomaly/LzmaDecoder;->skipRest()V

    add-long/2addr v6, p1

    move p5, v3

    move-wide p1, v6

    goto :goto_4

    .line 534
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: LZMA2 \u0431\u0435\u0437 \u0441\u0432\u043e\u0439\u0441\u0442\u0432"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    const/4 v2, 0x2

    if-gt v1, v2, :cond_9

    .line 542
    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    invoke-static {p0}, Lru/stalker/anomaly/SevenZip;->u8(Ljava/io/InputStream;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v1, v4

    const-wide/16 v2, 0x3

    add-long/2addr p1, v2

    .line 544
    invoke-virtual {p3, p0, v1, v0}, Lru/stalker/anomaly/LzmaDecoder;->copy(Ljava/io/InputStream;ILru/stalker/anomaly/LzmaDecoder$Sink;)V

    int-to-long v1, v1

    add-long/2addr p1, v1

    .line 549
    :goto_4
    invoke-virtual {p3, v0}, Lru/stalker/anomaly/LzmaDecoder;->flush(Lru/stalker/anomaly/LzmaDecoder$Sink;)V

    .line 550
    invoke-interface {p6, p1, p2, p3}, Lru/stalker/anomaly/SevenZip$FolderSink;->boundary(JLru/stalker/anomaly/LzmaDecoder;)V

    goto/16 :goto_0

    .line 547
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0439 \u043a\u0443\u0441\u043e\u043a LZMA2"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static newDecoder(Lru/stalker/anomaly/SevenZip$Folder;)Lru/stalker/anomaly/LzmaDecoder;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 496
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->dictSize()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/high16 v1, 0x40000000    # 2.0f

    if-gt v0, v1, :cond_0

    .line 498
    new-instance v1, Lru/stalker/anomaly/LzmaDecoder;

    int-to-long v2, v0

    iget-wide v4, p0, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    const-wide/16 v6, 0x1000

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LzmaDecoder;-><init>(I)V

    return-object v1

    .line 497
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "7z: \u0441\u043b\u043e\u0432\u0430\u0440\u044c \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439 \u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static read(Lru/stalker/anomaly/SevenZip$Ranges;)Lru/stalker/anomaly/SevenZip;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 398
    new-instance v0, Lru/stalker/anomaly/SevenZip$Buf;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x20

    invoke-interface {p0, v1, v2, v3, v4}, Lru/stalker/anomaly/SevenZip$Ranges;->open(JJ)Ljava/io/InputStream;

    move-result-object v5

    const/16 v6, 0x20

    invoke-static {v5, v6}, Lru/stalker/anomaly/SevenZip;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v5

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SevenZip$Buf;-><init>([B)V

    .line 399
    sget-object v5, Lru/stalker/anomaly/SevenZip;->SIGNATURE:[B

    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_1

    aget-byte v9, v5, v8

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v10

    int-to-byte v10, v10

    if-ne v10, v9, :cond_0

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u042d\u0442\u043e \u043d\u0435 \u0430\u0440\u0445\u0438\u0432 7z"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 400
    :cond_1
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    .line 401
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    .line 402
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u32()J

    .line 403
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u64()J

    move-result-wide v5

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u64()J

    move-result-wide v8

    cmp-long v0, v8, v1

    if-lez v0, :cond_c

    const-wide/32 v10, 0x10000000

    cmp-long v0, v8, v10

    if-gtz v0, :cond_c

    add-long/2addr v5, v3

    .line 405
    invoke-interface {p0, v5, v6, v8, v9}, Lru/stalker/anomaly/SevenZip$Ranges;->open(JJ)Ljava/io/InputStream;

    move-result-object v0

    long-to-int v3, v8

    invoke-static {v0, v3}, Lru/stalker/anomaly/SevenZip;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    .line 406
    new-instance v3, Lru/stalker/anomaly/SevenZip;

    invoke-direct {v3}, Lru/stalker/anomaly/SevenZip;-><init>()V

    move v4, v7

    :goto_1
    const/4 v5, 0x4

    if-ge v4, v5, :cond_b

    .line 408
    new-instance v6, Lru/stalker/anomaly/SevenZip$Buf;

    invoke-direct {v6, v0}, Lru/stalker/anomaly/SevenZip$Buf;-><init>([B)V

    .line 409
    invoke-virtual {v6}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v0

    const/16 v8, 0x17

    if-ne v0, v8, :cond_3

    .line 411
    invoke-static {v6}, Lru/stalker/anomaly/SevenZip;->readStreams(Lru/stalker/anomaly/SevenZip$Buf;)Lru/stalker/anomaly/SevenZip$Streams;

    move-result-object v0

    .line 412
    iget-object v5, v0, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 413
    iget-object v0, v0, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SevenZip$Folder;

    .line 414
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    iget-wide v8, v0, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    const-wide/32 v10, 0x4000000

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v6, v8

    invoke-direct {v5, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 415
    iget-wide v8, v0, Lru/stalker/anomaly/SevenZip$Folder;->packPos:J

    iget-wide v10, v0, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    invoke-interface {p0, v8, v9, v10, v11}, Lru/stalker/anomaly/SevenZip$Ranges;->open(JJ)Ljava/io/InputStream;

    move-result-object v6

    new-instance v8, Lru/stalker/anomaly/SevenZip$1;

    invoke-direct {v8, v5}, Lru/stalker/anomaly/SevenZip$1;-><init>(Ljava/io/ByteArrayOutputStream;)V

    invoke-static {v0, v6, v1, v2, v8}, Lru/stalker/anomaly/SevenZip;->decodeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/SevenZip$FolderSink;)V

    .line 419
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 412
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "7z: \u043f\u0443\u0441\u0442\u043e\u0435 \u0441\u0436\u0430\u0442\u043e\u0435 \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    const/4 p0, 0x1

    if-ne v0, p0, :cond_a

    .line 424
    invoke-virtual {v6}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result p0

    const/4 v0, 0x0

    move-object v1, v0

    :goto_2
    if-eqz p0, :cond_9

    const/4 v2, 0x2

    if-ne p0, v2, :cond_4

    .line 425
    invoke-static {v6}, Lru/stalker/anomaly/SevenZip;->skipArchiveProperties(Lru/stalker/anomaly/SevenZip$Buf;)V

    goto :goto_4

    :cond_4
    const/4 v2, 0x3

    if-ne p0, v2, :cond_5

    .line 426
    invoke-static {v6}, Lru/stalker/anomaly/SevenZip;->readStreams(Lru/stalker/anomaly/SevenZip$Buf;)Lru/stalker/anomaly/SevenZip$Streams;

    goto :goto_4

    :cond_5
    if-ne p0, v5, :cond_6

    .line 427
    invoke-static {v6}, Lru/stalker/anomaly/SevenZip;->readStreams(Lru/stalker/anomaly/SevenZip$Buf;)Lru/stalker/anomaly/SevenZip$Streams;

    move-result-object v1

    goto :goto_4

    :cond_6
    const/4 v2, 0x5

    if-ne p0, v2, :cond_8

    if-eqz v1, :cond_7

    move-object p0, v1

    goto :goto_3

    .line 428
    :cond_7
    new-instance p0, Lru/stalker/anomaly/SevenZip$Streams;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/SevenZip$Streams;-><init>(Lru/stalker/anomaly/SevenZip-IA;)V

    :goto_3
    invoke-direct {v3, v6, p0}, Lru/stalker/anomaly/SevenZip;->readFiles(Lru/stalker/anomaly/SevenZip$Buf;Lru/stalker/anomaly/SevenZip$Streams;)V

    .line 424
    :goto_4
    invoke-virtual {v6}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result p0

    goto :goto_2

    .line 429
    :cond_8
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "7z: \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e\u0435 \u043f\u043e\u043b\u0435 \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    return-object v3

    .line 422
    :cond_a
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "7z: \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e\u0435 \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 433
    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "7z: \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0441\u0436\u0430\u0442\u043e \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u0440\u0430\u0437"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 404
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "7z: \u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0440\u0430\u0437\u043c\u0435\u0440 \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readAll(Ljava/io/InputStream;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    :try_start_0
    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    sub-int v2, p1, v1

    .line 441
    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-lez v2, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    .line 442
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 447
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 448
    throw p1
.end method

.method private readFiles(Lru/stalker/anomaly/SevenZip$Buf;Lru/stalker/anomaly/SevenZip$Streams;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 329
    invoke-virtual {v1}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v3

    .line 330
    new-array v4, v3, [Z

    .line 331
    new-array v5, v3, [Ljava/lang/String;

    .line 333
    invoke-virtual {v1}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x1

    if-eqz v6, :cond_8

    .line 334
    invoke-virtual {v1}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v11

    .line 335
    iget v13, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    long-to-int v11, v11

    add-int/2addr v13, v11

    const/16 v11, 0xe

    if-eq v6, v11, :cond_5

    const/16 v11, 0xf

    if-eq v6, v11, :cond_4

    const/16 v11, 0x11

    if-eq v6, v11, :cond_0

    goto :goto_4

    .line 346
    :cond_0
    invoke-virtual {v1}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v6

    if-nez v6, :cond_3

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_7

    .line 348
    iget v11, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    .line 349
    :goto_2
    iget v12, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int/2addr v12, v10

    if-ge v12, v13, :cond_2

    iget-object v12, v1, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    iget v14, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    aget-byte v12, v12, v14

    if-nez v12, :cond_1

    iget-object v12, v1, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    iget v14, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int/2addr v14, v10

    aget-byte v12, v12, v14

    if-eqz v12, :cond_2

    :cond_1
    iget v12, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int/lit8 v12, v12, 0x2

    iput v12, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    goto :goto_2

    .line 350
    :cond_2
    new-instance v12, Ljava/lang/String;

    iget-object v14, v1, Lru/stalker/anomaly/SevenZip$Buf;->b:[B

    iget v15, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    sub-int/2addr v15, v11

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v12, v14, v11, v15, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    aput-object v12, v5, v6

    .line 351
    iget v8, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int/lit8 v8, v8, 0x2

    iput v8, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 346
    :cond_3
    new-instance v1, Ljava/io/IOException;

    const-string v2, "7z: \u0432\u043d\u0435\u0448\u043d\u0438\u0435 \u0438\u043c\u0435\u043d\u0430 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 343
    :cond_4
    invoke-virtual {v1, v9}, Lru/stalker/anomaly/SevenZip$Buf;->bits(I)[Z

    move-result-object v6

    move-object v7, v6

    goto :goto_4

    .line 338
    :cond_5
    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SevenZip$Buf;->bits(I)[Z

    move-result-object v4

    .line 340
    array-length v6, v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_3
    if-ge v8, v6, :cond_7

    aget-boolean v10, v4, v8

    if-eqz v10, :cond_6

    add-int/lit8 v9, v9, 0x1

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 358
    :cond_7
    :goto_4
    iput v13, v1, Lru/stalker/anomaly/SevenZip$Buf;->p:I

    .line 333
    invoke-virtual {v1}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v6

    goto :goto_0

    .line 361
    :cond_8
    iget-object v1, v2, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    array-length v1, v1

    new-array v1, v1, [I

    .line 362
    iget-object v6, v2, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    array-length v6, v6

    new-array v6, v6, [J

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 365
    :goto_5
    iget-object v11, v2, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v8, v11, :cond_a

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    .line 367
    :goto_6
    iget-object v14, v2, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    aget v14, v14, v8

    if-ge v11, v14, :cond_9

    .line 368
    aput v8, v1, v9

    .line 369
    aput-wide v12, v6, v9

    .line 370
    iget-object v14, v2, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    aget-wide v16, v14, v9

    add-long v12, v12, v16

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_a
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    :goto_7
    if-ge v8, v3, :cond_f

    .line 375
    new-instance v14, Lru/stalker/anomaly/SevenZip$Entry;

    invoke-direct {v14}, Lru/stalker/anomaly/SevenZip$Entry;-><init>()V

    .line 376
    aget-object v15, v5, v8

    if-nez v15, :cond_b

    const-string v15, ""

    move/from16 v16, v10

    goto :goto_8

    :cond_b
    move/from16 v16, v10

    const/16 v10, 0x5c

    const/16 v12, 0x2f

    invoke-virtual {v15, v10, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v15

    :goto_8
    iput-object v15, v14, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    .line 377
    aget-boolean v10, v4, v8

    if-eqz v10, :cond_d

    if-eqz v7, :cond_c

    .line 378
    aget-boolean v10, v7, v11

    if-eqz v10, :cond_c

    move/from16 v10, v16

    goto :goto_9

    :cond_c
    const/4 v10, 0x0

    :goto_9
    add-int/lit8 v11, v11, 0x1

    xor-int/lit8 v10, v10, 0x1

    .line 380
    iput-boolean v10, v14, Lru/stalker/anomaly/SevenZip$Entry;->dir:Z

    const-wide/16 v12, 0x0

    .line 381
    iput-wide v12, v14, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    goto :goto_a

    :cond_d
    const-wide/16 v12, 0x0

    .line 383
    iget-object v10, v2, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    array-length v10, v10

    if-ge v9, v10, :cond_e

    .line 384
    iget-object v10, v2, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    aget-wide v12, v10, v9

    iput-wide v12, v14, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    .line 385
    iget-object v10, v2, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    aget-wide v12, v10, v9

    iput-wide v12, v14, Lru/stalker/anomaly/SevenZip$Entry;->crc:J

    .line 386
    aget v10, v1, v9

    iput v10, v14, Lru/stalker/anomaly/SevenZip$Entry;->folder:I

    .line 387
    aget-wide v12, v6, v9

    iput-wide v12, v14, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    .line 388
    iget-object v10, v2, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    iget v12, v14, Lru/stalker/anomaly/SevenZip$Entry;->folder:I

    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/SevenZip$Folder;

    iget-object v10, v10, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    .line 391
    :goto_a
    iget-object v10, v0, Lru/stalker/anomaly/SevenZip;->entries:Ljava/util/List;

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move/from16 v10, v16

    goto :goto_7

    .line 383
    :cond_e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "7z: \u0444\u0430\u0439\u043b\u043e\u0432 \u0431\u043e\u043b\u044c\u0448\u0435, \u0447\u0435\u043c \u043f\u043e\u0442\u043e\u043a\u043e\u0432"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 393
    :cond_f
    iget-object v1, v0, Lru/stalker/anomaly/SevenZip;->folders:Ljava/util/List;

    iget-object v2, v2, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private static readFolder(Lru/stalker/anomaly/SevenZip$Buf;)Lru/stalker/anomaly/SevenZip$RawFolder;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    new-instance v0, Lru/stalker/anomaly/SevenZip$RawFolder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SevenZip$RawFolder;-><init>(Lru/stalker/anomaly/SevenZip-IA;)V

    .line 176
    new-instance v2, Lru/stalker/anomaly/SevenZip$Folder;

    invoke-direct {v2}, Lru/stalker/anomaly/SevenZip$Folder;-><init>()V

    .line 177
    iput-object v2, v0, Lru/stalker/anomaly/SevenZip$RawFolder;->f:Lru/stalker/anomaly/SevenZip$Folder;

    .line 178
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v3

    .line 179
    iput v3, v2, Lru/stalker/anomaly/SevenZip$Folder;->coders:I

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_0
    const/4 v8, 0x1

    if-ge v5, v3, :cond_4

    .line 182
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v9

    and-int/lit8 v10, v9, 0xf

    .line 183
    invoke-virtual {p0, v10}, Lru/stalker/anomaly/SevenZip$Buf;->bytes(I)[B

    move-result-object v10

    and-int/lit8 v11, v9, 0x10

    if-eqz v11, :cond_0

    .line 186
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v8

    .line 187
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v11

    goto :goto_1

    :cond_0
    move v11, v8

    :goto_1
    and-int/lit8 v12, v9, 0x20

    if-eqz v12, :cond_1

    .line 190
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v12

    invoke-virtual {p0, v12}, Lru/stalker/anomaly/SevenZip$Buf;->bytes(I)[B

    move-result-object v12

    goto :goto_2

    :cond_1
    move-object v12, v1

    :goto_2
    and-int/lit16 v9, v9, 0x80

    if-nez v9, :cond_3

    if-nez v5, :cond_2

    .line 193
    iput-object v10, v2, Lru/stalker/anomaly/SevenZip$Folder;->coderId:[B

    .line 194
    iput-object v12, v2, Lru/stalker/anomaly/SevenZip$Folder;->props:[B

    :cond_2
    add-int/2addr v7, v8

    add-int/2addr v6, v11

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 191
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "7z: \u0430\u043b\u044c\u0442\u0435\u0440\u043d\u0430\u0442\u0438\u0432\u043d\u044b\u0435 \u043c\u0435\u0442\u043e\u0434\u044b \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    add-int/lit8 v1, v6, -0x1

    .line 200
    new-array v2, v6, [Z

    .line 201
    new-array v3, v7, [Z

    move v5, v4

    :goto_3
    if-ge v5, v1, :cond_7

    .line 203
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v9

    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v10

    if-ge v9, v7, :cond_5

    .line 204
    aput-boolean v8, v3, v9

    :cond_5
    if-ge v10, v6, :cond_6

    .line 205
    aput-boolean v8, v2, v10

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    sub-int/2addr v7, v1

    .line 207
    iput v7, v0, Lru/stalker/anomaly/SevenZip$RawFolder;->packedStreams:I

    .line 208
    iget v1, v0, Lru/stalker/anomaly/SevenZip$RawFolder;->packedStreams:I

    if-le v1, v8, :cond_8

    move v1, v4

    :goto_4
    iget v3, v0, Lru/stalker/anomaly/SevenZip$RawFolder;->packedStreams:I

    if-ge v1, v3, :cond_8

    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    if-ge v4, v6, :cond_a

    .line 209
    aget-boolean p0, v2, v4

    if-nez p0, :cond_9

    iput v4, v0, Lru/stalker/anomaly/SevenZip$RawFolder;->mainOut:I

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 210
    :cond_a
    new-array p0, v6, [J

    iput-object p0, v0, Lru/stalker/anomaly/SevenZip$RawFolder;->outSizes:[J

    return-object v0
.end method

.method private static readStreams(Lru/stalker/anomaly/SevenZip$Buf;)Lru/stalker/anomaly/SevenZip$Streams;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 215
    new-instance v1, Lru/stalker/anomaly/SevenZip$Streams;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lru/stalker/anomaly/SevenZip$Streams;-><init>(Lru/stalker/anomaly/SevenZip-IA;)V

    .line 216
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 217
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    const/4 v4, 0x6

    const/16 v5, 0xa

    const/16 v6, 0x9

    if-ne v3, v4, :cond_5

    .line 219
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v3

    iput-wide v3, v1, Lru/stalker/anomaly/SevenZip$Streams;->packPos:J

    .line 220
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v3

    .line 221
    new-array v4, v3, [J

    iput-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->packSizes:[J

    .line 222
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v4

    if-eqz v4, :cond_4

    if-ne v4, v6, :cond_1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    .line 223
    iget-object v8, v1, Lru/stalker/anomaly/SevenZip$Streams;->packSizes:[J

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v9

    aput-wide v9, v8, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-ne v4, v5, :cond_3

    .line 225
    invoke-virtual {v0, v3}, Lru/stalker/anomaly/SevenZip$Buf;->defined(I)[Z

    move-result-object v4

    .line 226
    array-length v8, v4

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_0

    aget-boolean v10, v4, v9

    if-eqz v10, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u32()J

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 227
    :cond_3
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "7z: \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e\u0435 \u043f\u043e\u043b\u0435 \u0432 PackInfo "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_4
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    :cond_5
    const/4 v4, 0x7

    const-wide/16 v8, -0x1

    if-ne v3, v4, :cond_13

    .line 232
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    const/16 v4, 0xb

    if-ne v3, v4, :cond_12

    .line 233
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v3

    .line 234
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v4

    if-nez v4, :cond_11

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_6

    .line 235
    invoke-static {v0}, Lru/stalker/anomaly/SevenZip;->readFolder(Lru/stalker/anomaly/SevenZip$Buf;)Lru/stalker/anomaly/SevenZip$RawFolder;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 236
    :cond_6
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v4

    const/16 v12, 0xc

    if-ne v4, v12, :cond_10

    .line 237
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lru/stalker/anomaly/SevenZip$RawFolder;

    const/4 v13, 0x0

    :goto_3
    iget-object v14, v12, Lru/stalker/anomaly/SevenZip$RawFolder;->outSizes:[J

    array-length v14, v14

    if-ge v13, v14, :cond_7

    iget-object v14, v12, Lru/stalker/anomaly/SevenZip$RawFolder;->outSizes:[J

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v15

    aput-wide v15, v14, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 238
    :cond_8
    new-array v4, v3, [J

    iput-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    .line 239
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    invoke-static {v4, v8, v9}, Ljava/util/Arrays;->fill([JJ)V

    .line 240
    :cond_9
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v4

    if-eqz v4, :cond_c

    if-ne v4, v5, :cond_b

    .line 242
    invoke-virtual {v0, v3}, Lru/stalker/anomaly/SevenZip$Buf;->defined(I)[Z

    move-result-object v4

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v3, :cond_9

    .line 243
    aget-boolean v13, v4, v12

    if-eqz v13, :cond_a

    iget-object v13, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u32()J

    move-result-wide v14

    aput-wide v14, v13, v12

    :cond_a
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 244
    :cond_b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "7z: \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e\u0435 \u043f\u043e\u043b\u0435 \u0432 UnpackInfo "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 247
    :cond_c
    iget-wide v3, v1, Lru/stalker/anomaly/SevenZip$Streams;->packPos:J

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 248
    :goto_5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v14

    if-ge v12, v14, :cond_f

    .line 249
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/anomaly/SevenZip$RawFolder;

    .line 250
    iget-object v15, v14, Lru/stalker/anomaly/SevenZip$RawFolder;->f:Lru/stalker/anomaly/SevenZip$Folder;

    .line 251
    iput v12, v15, Lru/stalker/anomaly/SevenZip$Folder;->index:I

    .line 252
    iget-object v7, v14, Lru/stalker/anomaly/SevenZip$RawFolder;->outSizes:[J

    const-wide/16 v17, 0x0

    iget v10, v14, Lru/stalker/anomaly/SevenZip$RawFolder;->mainOut:I

    aget-wide v10, v7, v10

    iput-wide v10, v15, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    const-wide/16 v10, 0x20

    add-long/2addr v10, v3

    .line 253
    iput-wide v10, v15, Lru/stalker/anomaly/SevenZip$Folder;->packPos:J

    move-wide/from16 v10, v17

    const/4 v7, 0x0

    .line 255
    :goto_6
    iget v5, v14, Lru/stalker/anomaly/SevenZip$RawFolder;->packedStreams:I

    if-ge v7, v5, :cond_e

    .line 256
    iget-object v5, v1, Lru/stalker/anomaly/SevenZip$Streams;->packSizes:[J

    array-length v5, v5

    if-ge v13, v5, :cond_d

    .line 257
    iget-object v5, v1, Lru/stalker/anomaly/SevenZip$Streams;->packSizes:[J

    add-int/lit8 v19, v13, 0x1

    aget-wide v20, v5, v13

    add-long v10, v10, v20

    add-int/lit8 v7, v7, 0x1

    move/from16 v13, v19

    goto :goto_6

    .line 256
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043d\u0435 \u0441\u0445\u043e\u0434\u044f\u0442\u0441\u044f \u0441\u0436\u0430\u0442\u044b\u0435 \u043f\u043e\u0442\u043e\u043a\u0438"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 259
    :cond_e
    iput-wide v10, v15, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    add-long/2addr v3, v10

    .line 261
    iget-object v5, v1, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v5, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    const/16 v5, 0xa

    goto :goto_5

    :cond_f
    const-wide/16 v17, 0x0

    .line 263
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    goto :goto_7

    .line 236
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043e\u0436\u0438\u0434\u0430\u043b\u0438\u0441\u044c \u0440\u0430\u0437\u043c\u0435\u0440\u044b \u0431\u043b\u043e\u043a\u043e\u0432"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u0432\u043d\u0435\u0448\u043d\u0438\u0435 \u0431\u043b\u043e\u043a\u0438 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043e\u0436\u0438\u0434\u0430\u043b\u0441\u044f \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043b\u043e\u043a\u043e\u0432"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    const-wide/16 v17, 0x0

    .line 265
    :goto_7
    iget-object v2, v1, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 266
    new-array v4, v2, [I

    iput-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    .line 267
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    const/4 v5, 0x1

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    const/16 v4, 0x8

    if-ne v3, v4, :cond_25

    .line 269
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    const/16 v4, 0xd

    if-ne v3, v4, :cond_15

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v2, :cond_14

    .line 271
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->count()I

    move-result v7

    aput v7, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 272
    :cond_14
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    .line 275
    :cond_15
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    array-length v7, v4

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_9
    if-ge v10, v7, :cond_16

    aget v12, v4, v10

    add-int/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    .line 276
    :cond_16
    new-array v4, v11, [J

    iput-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_a
    if-ge v4, v2, :cond_1a

    .line 279
    iget-object v10, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    aget v10, v10, v4

    if-nez v10, :cond_17

    goto :goto_c

    :cond_17
    move-wide/from16 v13, v17

    const/4 v12, 0x0

    :goto_b
    add-int/lit8 v15, v10, -0x1

    if-ge v12, v15, :cond_19

    if-ne v3, v6, :cond_18

    .line 284
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v19

    .line 285
    iget-object v15, v1, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    add-int/lit8 v21, v7, 0x1

    aput-wide v19, v15, v7

    add-long v13, v13, v19

    add-int/lit8 v12, v12, 0x1

    move/from16 v7, v21

    goto :goto_b

    .line 283
    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043d\u0435\u0442 \u0440\u0430\u0437\u043c\u0435\u0440\u043e\u0432 \u0444\u0430\u0439\u043b\u043e\u0432 \u0432 \u0431\u043b\u043e\u043a\u0435"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 288
    :cond_19
    iget-object v10, v1, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    add-int/lit8 v12, v7, 0x1

    iget-object v15, v1, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v15, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lru/stalker/anomaly/SevenZip$Folder;

    iget-wide v8, v15, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    sub-long/2addr v8, v13

    aput-wide v8, v10, v7

    move v7, v12

    :goto_c
    add-int/lit8 v4, v4, 0x1

    const-wide/16 v8, -0x1

    goto :goto_a

    :cond_1a
    if-ne v3, v6, :cond_1b

    .line 290
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    .line 291
    :cond_1b
    new-array v4, v11, [J

    iput-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    .line 292
    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    const-wide/16 v6, -0x1

    invoke-static {v4, v6, v7}, Ljava/util/Arrays;->fill([JJ)V

    :goto_d
    if-eqz v3, :cond_24

    const/16 v4, 0xa

    if-ne v3, v4, :cond_23

    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_e
    if-ge v3, v2, :cond_1e

    .line 296
    iget-object v7, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    aget v7, v7, v3

    if-ne v7, v5, :cond_1c

    iget-object v7, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    aget-wide v8, v7, v3

    cmp-long v7, v8, v17

    if-gez v7, :cond_1d

    :cond_1c
    iget-object v7, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    aget v7, v7, v3

    add-int/2addr v6, v7

    :cond_1d
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 297
    :cond_1e
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/SevenZip$Buf;->defined(I)[Z

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_f
    if-ge v6, v2, :cond_22

    .line 301
    iget-object v9, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    aget v9, v9, v6

    if-ne v9, v5, :cond_1f

    iget-object v9, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    aget-wide v10, v9, v6

    cmp-long v9, v10, v17

    if-ltz v9, :cond_1f

    .line 302
    iget-object v9, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    add-int/lit8 v10, v7, 0x1

    iget-object v11, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    aget-wide v12, v11, v6

    aput-wide v12, v9, v7

    move v7, v10

    goto :goto_11

    :cond_1f
    const/4 v9, 0x0

    .line 305
    :goto_10
    iget-object v10, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCount:[I

    aget v10, v10, v6

    if-ge v9, v10, :cond_21

    add-int/lit8 v10, v8, 0x1

    aget-boolean v8, v3, v8

    if-eqz v8, :cond_20

    iget-object v8, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u32()J

    move-result-wide v11

    aput-wide v11, v8, v7

    :cond_20
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v7, v7, 0x1

    move v8, v10

    goto :goto_10

    :cond_21
    :goto_11
    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    .line 308
    :cond_22
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    goto :goto_d

    .line 307
    :cond_23
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "7z: \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e\u0435 \u043f\u043e\u043b\u0435 \u0432 SubStreamsInfo "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 310
    :cond_24
    invoke-virtual {v0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v3

    .line 312
    :cond_25
    iget-object v0, v1, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    if-nez v0, :cond_26

    .line 313
    new-array v0, v2, [J

    iput-object v0, v1, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    .line 314
    new-array v0, v2, [J

    iput-object v0, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    const/4 v7, 0x0

    :goto_12
    if-ge v7, v2, :cond_26

    .line 316
    iget-object v0, v1, Lru/stalker/anomaly/SevenZip$Streams;->subSizes:[J

    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/SevenZip$Folder;

    iget-wide v4, v4, Lru/stalker/anomaly/SevenZip$Folder;->unpackSize:J

    aput-wide v4, v0, v7

    .line 317
    iget-object v0, v1, Lru/stalker/anomaly/SevenZip$Streams;->subCrc:[J

    iget-object v4, v1, Lru/stalker/anomaly/SevenZip$Streams;->folderCrc:[J

    aget-wide v5, v4, v7

    aput-wide v5, v0, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    :cond_26
    if-nez v3, :cond_27

    return-object v1

    .line 320
    :cond_27
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "7z: \u043d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u043e\u0435 \u043f\u043e\u043b\u0435 \u0432 StreamsInfo "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static resumeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/LzmaDecoder;Lru/stalker/anomaly/SevenZip$FolderSink;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isLzma2()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    move-wide v1, p2

    move-object v3, p4

    move-object v6, p5

    .line 504
    invoke-static/range {v0 .. v6}, Lru/stalker/anomaly/SevenZip;->lzma2(Ljava/io/InputStream;JLru/stalker/anomaly/LzmaDecoder;ZZLru/stalker/anomaly/SevenZip$FolderSink;)V

    return-void

    .line 503
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "7z: \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0442\u043e\u043b\u044c\u043a\u043e LZMA2"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static skipArchiveProperties(Lru/stalker/anomaly/SevenZip$Buf;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 325
    :goto_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->u8()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Buf;->num()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/SevenZip$Buf;->skip(J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static u8(Ljava/io/InputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 454
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    .line 455
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
