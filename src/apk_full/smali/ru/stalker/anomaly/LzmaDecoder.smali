.class final Lru/stalker/anomaly/LzmaDecoder;
.super Ljava/lang/Object;
.source "LzmaDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/LzmaDecoder$Len;,
        Lru/stalker/anomaly/LzmaDecoder$Sink;
    }
.end annotation


# static fields
.field private static final ALIGN_BITS:I = 0x4

.field private static final END_POS_MODEL:I = 0xe

.field private static final FULL_DISTANCES:I = 0x80

.field private static final LEN_TO_POS_STATES:I = 0x4

.field private static final MATCH_MIN:I = 0x2

.field private static final POS_BITS_MAX:I = 0x4

.field private static final PROB_INIT:S = 0x400s

.field private static final STATES:I = 0xc


# instance fields
.field private final align:[S

.field private code:I

.field private final dictSize:I

.field private flushed:I

.field private full:Z

.field private in:Ljava/io/InputStream;

.field private final inBuf:[B

.field private inLeft:J

.field private inLen:I

.field private inPos:I

.field private final isMatch:[S

.field private final isRep:[S

.field private final isRep0Long:[S

.field private final isRepG0:[S

.field private final isRepG1:[S

.field private final isRepG2:[S

.field private lc:I

.field private final len:Lru/stalker/anomaly/LzmaDecoder$Len;

.field private literal:[S

.field private lp:I

.field private pb:I

.field private pos:J

.field private final posSlot:[S

.field private final posSpec:[S

.field private range:I

.field private rep0:I

.field private rep1:I

.field private rep2:I

.field private rep3:I

.field private final repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

.field private state:I

.field total:J

.field private final win:[B

.field private winPos:I


# direct methods
.method static bridge synthetic -$$Nest$mbit(Lru/stalker/anomaly/LzmaDecoder;[SI)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mtree(Lru/stalker/anomaly/LzmaDecoder;[SII)I
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/LzmaDecoder;->tree([SII)I

    move-result p0

    return p0
.end method

.method constructor <init>(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x10000

    .line 23
    new-array v0, v0, [B

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inBuf:[B

    const/16 v0, 0xc0

    .line 38
    new-array v1, v0, [S

    iput-object v1, p0, Lru/stalker/anomaly/LzmaDecoder;->isMatch:[S

    const/16 v1, 0xc

    .line 39
    new-array v2, v1, [S

    iput-object v2, p0, Lru/stalker/anomaly/LzmaDecoder;->isRep:[S

    new-array v2, v1, [S

    iput-object v2, p0, Lru/stalker/anomaly/LzmaDecoder;->isRepG0:[S

    new-array v2, v1, [S

    iput-object v2, p0, Lru/stalker/anomaly/LzmaDecoder;->isRepG1:[S

    new-array v1, v1, [S

    iput-object v1, p0, Lru/stalker/anomaly/LzmaDecoder;->isRepG2:[S

    .line 41
    new-array v0, v0, [S

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->isRep0Long:[S

    const/4 v0, 0x0

    .line 42
    new-array v0, v0, [S

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    const/16 v0, 0x100

    .line 43
    new-array v0, v0, [S

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->posSlot:[S

    const/16 v0, 0x73

    .line 44
    new-array v0, v0, [S

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->posSpec:[S

    const/16 v0, 0x10

    .line 45
    new-array v0, v0, [S

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->align:[S

    .line 46
    new-instance v0, Lru/stalker/anomaly/LzmaDecoder$Len;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/LzmaDecoder$Len;-><init>(Lru/stalker/anomaly/LzmaDecoder;Lru/stalker/anomaly/LzmaDecoder-IA;)V

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    new-instance v0, Lru/stalker/anomaly/LzmaDecoder$Len;

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/LzmaDecoder$Len;-><init>(Lru/stalker/anomaly/LzmaDecoder;Lru/stalker/anomaly/LzmaDecoder-IA;)V

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    const/16 v0, 0x1000

    .line 60
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    .line 63
    :try_start_0
    new-array p1, p1, [B
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 67
    :catch_0
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 69
    :try_start_1
    iget p1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    new-array p1, p1, [B
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1

    .line 75
    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder;->win:[B

    return-void

    .line 71
    :catch_1
    new-instance p1, Ljava/io/IOException;

    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    shr-int/lit8 v0, v0, 0x14

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043f\u0430\u043c\u044f\u0442\u0438 \u0434\u043b\u044f \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0438 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u041c\u0411). \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c\u00bb."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private bit([SI)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    aget-short v0, p1, p2

    .line 196
    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    ushr-int/lit8 v1, v1, 0xb

    mul-int/2addr v1, v0

    .line 198
    iget v2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    invoke-static {v2, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v2

    if-gez v2, :cond_0

    .line 199
    iput v1, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    rsub-int v1, v0, 0x800

    ushr-int/lit8 v1, v1, 0x5

    add-int/2addr v0, v1

    int-to-short v0, v0

    .line 200
    aput-short v0, p1, p2

    const/4 p1, 0x0

    goto :goto_0

    .line 203
    :cond_0
    iget v2, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    sub-int/2addr v2, v1

    iput v2, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    .line 204
    iget v2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    sub-int/2addr v2, v1

    iput v2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    ushr-int/lit8 v1, v0, 0x5

    sub-int/2addr v0, v1

    int-to-short v0, v0

    .line 205
    aput-short v0, p1, p2

    const/4 p1, 0x1

    .line 208
    :goto_0
    iget p2, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    ushr-int/lit8 v0, p2, 0x18

    if-nez v0, :cond_1

    shl-int/lit8 p2, p2, 0x8

    .line 209
    iput p2, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    .line 210
    iget p2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    shl-int/lit8 p2, p2, 0x8

    invoke-direct {p0}, Lru/stalker/anomaly/LzmaDecoder;->readByte()I

    move-result v0

    or-int/2addr p2, v0

    iput p2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    :cond_1
    return p1
.end method

.method private direct(I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v1, p1, -0x1

    if-lez p1, :cond_1

    .line 218
    iget p1, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    ushr-int/lit8 v2, p1, 0x1

    iput v2, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    .line 219
    iget v3, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    sub-int v4, v3, v2

    ushr-int/lit8 v4, v4, 0x1f

    add-int/lit8 v5, v4, -0x1

    and-int/2addr v5, v2

    sub-int/2addr v3, v5

    .line 220
    iput v3, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    shl-int/lit8 v0, v0, 0x1

    rsub-int/lit8 v4, v4, 0x1

    or-int/2addr v0, v4

    ushr-int/lit8 p1, p1, 0x19

    if-nez p1, :cond_0

    shl-int/lit8 p1, v2, 0x8

    .line 223
    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    shl-int/lit8 p1, v3, 0x8

    .line 224
    invoke-direct {p0}, Lru/stalker/anomaly/LzmaDecoder;->readByte()I

    move-result v2

    or-int/2addr p1, v2

    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    :cond_0
    move p1, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private get(I)B
    .locals 1

    .line 258
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_0

    .line 259
    iget p1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    add-int/2addr v0, p1

    .line 260
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/LzmaDecoder;->win:[B

    aget-byte p1, p1, v0

    return p1
.end method

.method private model()[[S
    .locals 20

    move-object/from16 v0, p0

    .line 112
    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->isMatch:[S

    iget-object v2, v0, Lru/stalker/anomaly/LzmaDecoder;->isRep:[S

    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG0:[S

    iget-object v4, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG1:[S

    iget-object v5, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG2:[S

    iget-object v6, v0, Lru/stalker/anomaly/LzmaDecoder;->isRep0Long:[S

    iget-object v7, v0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    iget-object v8, v0, Lru/stalker/anomaly/LzmaDecoder;->posSlot:[S

    iget-object v9, v0, Lru/stalker/anomaly/LzmaDecoder;->posSpec:[S

    iget-object v10, v0, Lru/stalker/anomaly/LzmaDecoder;->align:[S

    iget-object v11, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v11, v11, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    iget-object v12, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v12, v12, Lru/stalker/anomaly/LzmaDecoder$Len;->low:[S

    iget-object v13, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v13, v13, Lru/stalker/anomaly/LzmaDecoder$Len;->mid:[S

    iget-object v14, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v14, v14, Lru/stalker/anomaly/LzmaDecoder$Len;->high:[S

    iget-object v15, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v15, v15, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    move-object/from16 v16, v1

    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v1, v1, Lru/stalker/anomaly/LzmaDecoder$Len;->low:[S

    move-object/from16 v17, v1

    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v1, v1, Lru/stalker/anomaly/LzmaDecoder$Len;->mid:[S

    move-object/from16 v18, v1

    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v1, v1, Lru/stalker/anomaly/LzmaDecoder$Len;->high:[S

    move-object/from16 v19, v18

    move-object/from16 v18, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v19

    filled-new-array/range {v1 .. v18}, [[S

    move-result-object v1

    return-object v1
.end method

.method private put(BLru/stalker/anomaly/LzmaDecoder$Sink;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->win:[B

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    aput-byte p1, v0, v1

    .line 248
    iget-wide v3, p0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    .line 249
    iget-wide v3, p0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    add-long/2addr v3, v5

    iput-wide v3, p0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    .line 250
    iget p1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    if-ne v2, p1, :cond_0

    .line 251
    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->flushed:I

    sub-int/2addr p1, v1

    invoke-interface {p2, v0, v1, p1}, Lru/stalker/anomaly/LzmaDecoder$Sink;->write([BII)V

    const/4 p1, 0x0

    .line 252
    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->flushed:I

    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    const/4 p1, 0x1

    .line 253
    iput-boolean p1, p0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    :cond_0
    return-void
.end method

.method private readByte()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->inLen:I

    if-ne v0, v1, :cond_2

    .line 184
    iget-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 185
    iget-object v2, p0, Lru/stalker/anomaly/LzmaDecoder;->in:Ljava/io/InputStream;

    iget-object v3, p0, Lru/stalker/anomaly/LzmaDecoder;->inBuf:[B

    array-length v4, v3

    int-to-long v4, v4

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x0

    invoke-virtual {v2, v3, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_0

    .line 187
    iget-wide v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    .line 188
    iput v1, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    .line 189
    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inLen:I

    goto :goto_0

    .line 186
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 184
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "LZMA: \u0441\u0436\u0430\u0442\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u043a\u043e\u043d\u0447\u0438\u043b\u0438\u0441\u044c \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_2
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inBuf:[B

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method private reverse([SII)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    :goto_0
    if-ge v1, p3, :cond_0

    add-int v4, p2, v3

    .line 239
    invoke-direct {p0, p1, v4}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v4

    shl-int/2addr v3, v0

    or-int/2addr v3, v4

    shl-int/2addr v4, v1

    or-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method private tree([SII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    if-ge v1, p3, :cond_0

    shl-int/lit8 v3, v2, 0x1

    add-int/2addr v2, p2

    .line 232
    invoke-direct {p0, p1, v2}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v2

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    shl-int p1, v0, p3

    sub-int/2addr v2, p1

    return v2
.end method


# virtual methods
.method begin(Ljava/io/InputStream;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder;->in:Ljava/io/InputStream;

    .line 103
    iput-wide p2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    const/4 p1, 0x0

    .line 104
    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->inLen:I

    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    const/4 p2, -0x1

    .line 105
    iput p2, p0, Lru/stalker/anomaly/LzmaDecoder;->range:I

    .line 106
    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    .line 107
    invoke-direct {p0}, Lru/stalker/anomaly/LzmaDecoder;->readByte()I

    move-result p2

    if-nez p2, :cond_1

    :goto_0
    const/4 p2, 0x4

    if-ge p1, p2, :cond_0

    .line 108
    iget p2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    shl-int/lit8 p2, p2, 0x8

    invoke-direct {p0}, Lru/stalker/anomaly/LzmaDecoder;->readByte()I

    move-result p3

    or-int/2addr p2, p3

    iput p2, p0, Lru/stalker/anomaly/LzmaDecoder;->code:I

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 107
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "LZMA: \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u043e\u0435 \u043d\u0430\u0447\u0430\u043b\u043e \u043f\u043e\u0442\u043e\u043a\u0430"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method copy(Ljava/io/InputStream;ILru/stalker/anomaly/LzmaDecoder$Sink;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x10000

    .line 271
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v1, v0, [B

    :goto_0
    if-lez p2, :cond_2

    .line 273
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-lez v2, :cond_1

    :goto_1
    if-ge v3, v2, :cond_0

    .line 275
    aget-byte v4, v1, v3

    invoke-direct {p0, v4, p3}, Lru/stalker/anomaly/LzmaDecoder;->put(BLru/stalker/anomaly/LzmaDecoder$Sink;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    sub-int/2addr p2, v2

    goto :goto_0

    .line 274
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    return-void
.end method

.method decode(JLru/stalker/anomaly/LzmaDecoder$Sink;)Z
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 284
    iget v2, v0, Lru/stalker/anomaly/LzmaDecoder;->pb:I

    const/4 v3, 0x1

    shl-int v2, v3, v2

    sub-int/2addr v2, v3

    iget v4, v0, Lru/stalker/anomaly/LzmaDecoder;->lp:I

    shl-int v4, v3, v4

    sub-int/2addr v4, v3

    const-wide/16 v5, 0x0

    cmp-long v5, p1, v5

    if-gez v5, :cond_0

    const-wide v5, 0x7fffffffffffffffL

    goto :goto_0

    .line 285
    :cond_0
    iget-wide v5, v0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    add-long v5, v5, p1

    .line 286
    :goto_0
    iget-wide v7, v0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    cmp-long v7, v7, v5

    if-gez v7, :cond_1a

    .line 287
    iget-wide v7, v0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    long-to-int v7, v7

    and-int/2addr v7, v2

    .line 288
    iget-object v8, v0, Lru/stalker/anomaly/LzmaDecoder;->isMatch:[S

    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    const/4 v10, 0x4

    shl-int/2addr v9, v10

    add-int/2addr v9, v7

    invoke-direct {v0, v8, v9}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v8

    const/16 v9, 0xa

    const/16 v11, 0x8

    const/4 v12, 0x0

    const/4 v13, 0x7

    if-nez v8, :cond_9

    .line 289
    iget-boolean v7, v0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    if-nez v7, :cond_2

    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    if-lez v7, :cond_1

    goto :goto_1

    :cond_1
    move v7, v12

    goto :goto_2

    :cond_2
    :goto_1
    invoke-direct {v0, v12}, Lru/stalker/anomaly/LzmaDecoder;->get(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    .line 290
    :goto_2
    iget-wide v14, v0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    long-to-int v8, v14

    and-int/2addr v8, v4

    iget v14, v0, Lru/stalker/anomaly/LzmaDecoder;->lc:I

    shl-int/2addr v8, v14

    rsub-int/lit8 v14, v14, 0x8

    ushr-int/2addr v7, v14

    add-int/2addr v8, v7

    mul-int/lit16 v8, v8, 0x300

    .line 292
    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    const/16 v14, 0x100

    if-lt v7, v13, :cond_5

    .line 293
    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LzmaDecoder;->get(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    move v13, v3

    :goto_3
    ushr-int/lit8 v15, v7, 0x7

    and-int/2addr v15, v3

    shl-int/2addr v7, v3

    move/from16 v16, v3

    .line 297
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    add-int/lit8 v17, v15, 0x1

    shl-int/lit8 v17, v17, 0x8

    add-int v17, v8, v17

    add-int v11, v17, v13

    invoke-direct {v0, v3, v11}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v3

    shl-int/lit8 v11, v13, 0x1

    or-int v13, v11, v3

    if-eq v15, v3, :cond_3

    goto :goto_4

    :cond_3
    if-lt v13, v14, :cond_4

    goto :goto_4

    :cond_4
    move/from16 v3, v16

    const/16 v11, 0x8

    goto :goto_3

    :cond_5
    move/from16 v16, v3

    move/from16 v13, v16

    :goto_4
    if-ge v13, v14, :cond_6

    shl-int/lit8 v3, v13, 0x1

    .line 302
    iget-object v7, v0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    add-int/2addr v13, v8

    invoke-direct {v0, v7, v13}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v7

    or-int v13, v3, v7

    goto :goto_4

    :cond_6
    int-to-byte v3, v13

    .line 303
    invoke-direct {v0, v3, v1}, Lru/stalker/anomaly/LzmaDecoder;->put(BLru/stalker/anomaly/LzmaDecoder$Sink;)V

    .line 304
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    if-ge v3, v10, :cond_7

    goto :goto_5

    :cond_7
    if-ge v3, v9, :cond_8

    add-int/lit8 v12, v3, -0x3

    goto :goto_5

    :cond_8
    add-int/lit8 v12, v3, -0x6

    :goto_5
    iput v12, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    goto :goto_7

    :cond_9
    move/from16 v16, v3

    .line 308
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRep:[S

    iget v8, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    invoke-direct {v0, v3, v8}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v3

    if-eqz v3, :cond_13

    .line 309
    iget-boolean v3, v0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    if-nez v3, :cond_b

    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    if-eqz v3, :cond_a

    goto :goto_6

    :cond_a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "LZMA: \u043f\u043e\u0432\u0442\u043e\u0440 \u0432 \u043d\u0430\u0447\u0430\u043b\u0435 \u043f\u043e\u0442\u043e\u043a\u0430"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 310
    :cond_b
    :goto_6
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG0:[S

    iget v8, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    invoke-direct {v0, v3, v8}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v3

    const/16 v8, 0xb

    if-nez v3, :cond_e

    .line 311
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRep0Long:[S

    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    shl-int/2addr v9, v10

    add-int/2addr v9, v7

    invoke-direct {v0, v3, v9}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v3

    if-nez v3, :cond_11

    .line 312
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    if-ge v3, v13, :cond_c

    const/16 v8, 0x9

    :cond_c
    iput v8, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    .line 313
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LzmaDecoder;->get(I)B

    move-result v3

    invoke-direct {v0, v3, v1}, Lru/stalker/anomaly/LzmaDecoder;->put(BLru/stalker/anomaly/LzmaDecoder$Sink;)V

    :cond_d
    :goto_7
    move/from16 v3, v16

    goto/16 :goto_0

    .line 318
    :cond_e
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG1:[S

    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    invoke-direct {v0, v3, v9}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v3

    if-nez v3, :cond_f

    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    goto :goto_9

    .line 320
    :cond_f
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG2:[S

    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    invoke-direct {v0, v3, v9}, Lru/stalker/anomaly/LzmaDecoder;->bit([SI)I

    move-result v3

    if-nez v3, :cond_10

    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    goto :goto_8

    .line 322
    :cond_10
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep3:I

    .line 323
    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    iput v9, v0, Lru/stalker/anomaly/LzmaDecoder;->rep3:I

    .line 325
    :goto_8
    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    iput v9, v0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    .line 327
    :goto_9
    iget v9, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    iput v9, v0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    .line 328
    iput v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    .line 330
    :cond_11
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    invoke-virtual {v3, v7}, Lru/stalker/anomaly/LzmaDecoder$Len;->decode(I)I

    move-result v3

    .line 331
    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    if-ge v7, v13, :cond_12

    const/16 v11, 0x8

    goto :goto_a

    :cond_12
    move v11, v8

    :goto_a
    iput v11, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    goto :goto_d

    .line 333
    :cond_13
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    iput v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep3:I

    .line 334
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    iput v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    .line 335
    iget v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    iput v3, v0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    .line 336
    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    invoke-virtual {v3, v7}, Lru/stalker/anomaly/LzmaDecoder$Len;->decode(I)I

    move-result v3

    .line 337
    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    if-ge v7, v13, :cond_14

    move v9, v13

    :cond_14
    iput v9, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    .line 338
    iget-object v7, v0, Lru/stalker/anomaly/LzmaDecoder;->posSlot:[S

    const/4 v8, 0x3

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v9, 0x6

    shl-int/2addr v8, v9

    invoke-direct {v0, v7, v8, v9}, Lru/stalker/anomaly/LzmaDecoder;->tree([SII)I

    move-result v7

    if-ge v7, v10, :cond_15

    .line 339
    iput v7, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    goto :goto_c

    :cond_15
    ushr-int/lit8 v8, v7, 0x1

    add-int/lit8 v9, v8, -0x1

    and-int/lit8 v11, v7, 0x1

    or-int/lit8 v11, v11, 0x2

    shl-int/2addr v11, v9

    const/16 v13, 0xe

    if-ge v7, v13, :cond_16

    .line 343
    iget-object v8, v0, Lru/stalker/anomaly/LzmaDecoder;->posSpec:[S

    sub-int v7, v11, v7

    invoke-direct {v0, v8, v7, v9}, Lru/stalker/anomaly/LzmaDecoder;->reverse([SII)I

    move-result v7

    goto :goto_b

    :cond_16
    add-int/lit8 v8, v8, -0x5

    .line 344
    invoke-direct {v0, v8}, Lru/stalker/anomaly/LzmaDecoder;->direct(I)I

    move-result v7

    shl-int/2addr v7, v10

    iget-object v8, v0, Lru/stalker/anomaly/LzmaDecoder;->align:[S

    invoke-direct {v0, v8, v12, v10}, Lru/stalker/anomaly/LzmaDecoder;->reverse([SII)I

    move-result v8

    add-int/2addr v7, v8

    :goto_b
    add-int/2addr v11, v7

    .line 345
    iput v11, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    .line 347
    :goto_c
    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_17

    return v12

    .line 348
    :cond_17
    iget v8, v0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    invoke-static {v7, v8}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v7

    if-gez v7, :cond_19

    iget-boolean v7, v0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    if-nez v7, :cond_18

    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    iget v8, v0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    if-ge v7, v8, :cond_19

    :cond_18
    :goto_d
    add-int/lit8 v3, v3, 0x2

    int-to-long v7, v3

    .line 352
    iget-wide v9, v0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    sub-long v9, v5, v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v3, v7

    :goto_e
    if-ge v12, v3, :cond_d

    .line 353
    iget v7, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LzmaDecoder;->get(I)B

    move-result v7

    invoke-direct {v0, v7, v1}, Lru/stalker/anomaly/LzmaDecoder;->put(BLru/stalker/anomaly/LzmaDecoder$Sink;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_e

    .line 349
    :cond_19
    new-instance v1, Ljava/io/IOException;

    const-string v2, "LZMA: \u0441\u0441\u044b\u043b\u043a\u0430 \u0437\u0430 \u043f\u0440\u0435\u0434\u0435\u043b\u044b \u043e\u043a\u043d\u0430"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1a
    move/from16 v16, v3

    return v16
.end method

.method flush(Lru/stalker/anomaly/LzmaDecoder$Sink;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->flushed:I

    if-le v0, v1, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/LzmaDecoder;->win:[B

    sub-int/2addr v0, v1

    invoke-interface {p1, v2, v1, v0}, Lru/stalker/anomaly/LzmaDecoder$Sink;->write([BII)V

    .line 266
    :cond_0
    iget p1, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->flushed:I

    return-void
.end method

.method load(Ljava/io/DataInputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    .line 144
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    if-ne v0, v1, :cond_5

    .line 145
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->lc:I

    .line 146
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->lp:I

    .line 147
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->pb:I

    .line 148
    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->lc:I

    iget v2, p0, Lru/stalker/anomaly/LzmaDecoder;->lp:I

    mul-int/lit8 v2, v2, 0x9

    add-int/2addr v1, v2

    mul-int/lit8 v0, v0, 0x2d

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LzmaDecoder;->setProps(I)V

    .line 149
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->flushed:I

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    .line 150
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    .line 151
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    .line 152
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    .line 153
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    .line 154
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    .line 155
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    .line 156
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    .line 157
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep3:I

    .line 158
    invoke-direct {p0}, Lru/stalker/anomaly/LzmaDecoder;->model()[[S

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const-string v4, "LZMA: \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043d\u0435 \u0441\u0445\u043e\u0434\u0438\u0442\u0441\u044f"

    if-ge v3, v1, :cond_2

    aget-object v5, v0, v3

    .line 159
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    array-length v7, v5

    if-ne v6, v7, :cond_1

    move v4, v2

    .line 160
    :goto_1
    array-length v6, v5

    if-ge v4, v6, :cond_0

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v6

    aput-short v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 159
    :cond_1
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 162
    :cond_2
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    if-ltz v0, :cond_4

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    if-gt v0, v1, :cond_4

    .line 163
    iget-object v3, p0, Lru/stalker/anomaly/LzmaDecoder;->win:[B

    iget-boolean v4, p0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    if-eqz v4, :cond_3

    move v0, v1

    :cond_3
    invoke-virtual {p1, v3, v2, v0}, Ljava/io/DataInputStream;->readFully([BII)V

    return-void

    .line 162
    :cond_4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "LZMA: \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0434\u043b\u044f \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u0441\u043b\u043e\u0432\u0430\u0440\u044f"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 143
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "LZMA: \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0434\u0440\u0443\u0433\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0438"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method resetDict()V
    .locals 2

    const/4 v0, 0x0

    .line 95
    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->flushed:I

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    .line 96
    iput-boolean v0, p0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    const-wide/16 v0, 0x0

    .line 97
    iput-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    return-void
.end method

.method resetState()V
    .locals 20

    move-object/from16 v0, p0

    .line 88
    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->isMatch:[S

    iget-object v2, v0, Lru/stalker/anomaly/LzmaDecoder;->isRep:[S

    iget-object v3, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG0:[S

    iget-object v4, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG1:[S

    iget-object v5, v0, Lru/stalker/anomaly/LzmaDecoder;->isRepG2:[S

    iget-object v6, v0, Lru/stalker/anomaly/LzmaDecoder;->isRep0Long:[S

    iget-object v7, v0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    iget-object v8, v0, Lru/stalker/anomaly/LzmaDecoder;->posSlot:[S

    iget-object v9, v0, Lru/stalker/anomaly/LzmaDecoder;->posSpec:[S

    iget-object v10, v0, Lru/stalker/anomaly/LzmaDecoder;->align:[S

    iget-object v11, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v11, v11, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    iget-object v12, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v12, v12, Lru/stalker/anomaly/LzmaDecoder$Len;->low:[S

    iget-object v13, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v13, v13, Lru/stalker/anomaly/LzmaDecoder$Len;->mid:[S

    iget-object v14, v0, Lru/stalker/anomaly/LzmaDecoder;->len:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v14, v14, Lru/stalker/anomaly/LzmaDecoder$Len;->high:[S

    iget-object v15, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v15, v15, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    move-object/from16 v16, v1

    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v1, v1, Lru/stalker/anomaly/LzmaDecoder$Len;->low:[S

    move-object/from16 v17, v1

    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v1, v1, Lru/stalker/anomaly/LzmaDecoder$Len;->mid:[S

    move-object/from16 v18, v1

    iget-object v1, v0, Lru/stalker/anomaly/LzmaDecoder;->repLen:Lru/stalker/anomaly/LzmaDecoder$Len;

    iget-object v1, v1, Lru/stalker/anomaly/LzmaDecoder$Len;->high:[S

    move-object/from16 v19, v18

    move-object/from16 v18, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v19

    filled-new-array/range {v1 .. v18}, [[S

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x12

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    const/16 v5, 0x400

    .line 90
    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([SS)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 91
    :cond_0
    iput v2, v0, Lru/stalker/anomaly/LzmaDecoder;->rep3:I

    iput v2, v0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    iput v2, v0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    iput v2, v0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    iput v2, v0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    return-void
.end method

.method save(Ljava/io/DataOutputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 121
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 122
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 123
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->lc:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 124
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->lp:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 125
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->pb:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 126
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 127
    iget-boolean v0, p0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 128
    iget-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    invoke-virtual {p1, v0, v1}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 129
    iget-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->pos:J

    invoke-virtual {p1, v0, v1}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 130
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->state:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 131
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep0:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 132
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep1:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 133
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep2:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 134
    iget v0, p0, Lru/stalker/anomaly/LzmaDecoder;->rep3:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 135
    invoke-direct {p0}, Lru/stalker/anomaly/LzmaDecoder;->model()[[S

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 136
    array-length v5, v4

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 137
    array-length v5, v4

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_0

    aget-short v7, v4, v6

    invoke-virtual {p1, v7}, Ljava/io/DataOutputStream;->writeShort(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 139
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->win:[B

    iget-boolean v1, p0, Lru/stalker/anomaly/LzmaDecoder;->full:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->dictSize:I

    goto :goto_2

    :cond_2
    iget v1, p0, Lru/stalker/anomaly/LzmaDecoder;->winPos:I

    :goto_2
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/DataOutputStream;->write([BII)V

    return-void
.end method

.method setProps(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_1

    const/16 v0, 0xe1

    if-ge p1, v0, :cond_1

    .line 80
    rem-int/lit8 v0, p1, 0x9

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->lc:I

    .line 81
    div-int/lit8 v1, p1, 0x9

    rem-int/lit8 v1, v1, 0x5

    iput v1, p0, Lru/stalker/anomaly/LzmaDecoder;->lp:I

    .line 82
    div-int/lit8 p1, p1, 0x2d

    iput p1, p0, Lru/stalker/anomaly/LzmaDecoder;->pb:I

    const/16 p1, 0x300

    add-int/2addr v0, v1

    shl-int/2addr p1, v0

    .line 84
    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    array-length v0, v0

    if-eq v0, p1, :cond_0

    new-array p1, p1, [S

    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder;->literal:[S

    :cond_0
    return-void

    .line 79
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "LZMA: \u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0435 \u0441\u0432\u043e\u0439\u0441\u0442\u0432\u0430 \u043f\u043e\u0442\u043e\u043a\u0430"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method skipRest()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    iget-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    iget v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLen:I

    iget v3, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    const/4 v0, 0x0

    .line 169
    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inLen:I

    iput v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    .line 170
    :goto_0
    iget-wide v1, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    .line 171
    iget-object v3, p0, Lru/stalker/anomaly/LzmaDecoder;->in:Ljava/io/InputStream;

    iget-object v4, p0, Lru/stalker/anomaly/LzmaDecoder;->inBuf:[B

    array-length v5, v4

    int-to-long v5, v5

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v3, v4, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-lez v1, :cond_0

    .line 173
    iget-wide v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    goto :goto_0

    .line 172
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method unread()J
    .locals 4

    .line 179
    iget-wide v0, p0, Lru/stalker/anomaly/LzmaDecoder;->inLeft:J

    iget v2, p0, Lru/stalker/anomaly/LzmaDecoder;->inLen:I

    iget v3, p0, Lru/stalker/anomaly/LzmaDecoder;->inPos:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method
