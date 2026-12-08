.class final Lru/stalker/anomaly/SevenZip$Folder;
.super Ljava/lang/Object;
.source "SevenZip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SevenZip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Folder"
.end annotation


# instance fields
.field coderId:[B

.field coders:I

.field final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SevenZip$Entry;",
            ">;"
        }
    .end annotation
.end field

.field index:I

.field packPos:J

.field packSize:J

.field props:[B

.field unpackSize:J


# direct methods
.method constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    return-void
.end method


# virtual methods
.method dictSize()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isLzma()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 63
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->props:[B

    if-eqz v0, :cond_0

    array-length v3, v0

    const/4 v4, 0x5

    if-lt v3, v4, :cond_0

    .line 64
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    const/4 v2, 0x3

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    const/4 v2, 0x4

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    return v0

    .line 63
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043d\u0435\u0442 \u0441\u0432\u043e\u0439\u0441\u0442\u0432 LZMA"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->props:[B

    if-eqz v0, :cond_4

    array-length v3, v0

    if-lt v3, v2, :cond_4

    const/4 v3, 0x0

    .line 67
    aget-byte v0, v0, v3

    and-int/lit16 v3, v0, 0xff

    const/16 v4, 0x28

    if-gt v3, v4, :cond_3

    if-ne v3, v4, :cond_2

    const/4 v0, -0x1

    return v0

    :cond_2
    and-int/2addr v0, v2

    or-int/2addr v0, v1

    .line 70
    div-int/2addr v3, v1

    add-int/lit8 v3, v3, 0xb

    shl-int/2addr v0, v3

    return v0

    .line 68
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0441\u043b\u043e\u0432\u0430\u0440\u044c LZMA2"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7z: \u043d\u0435\u0442 \u0441\u0432\u043e\u0439\u0441\u0442\u0432 LZMA2"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method isCopy()Z
    .locals 4

    .line 55
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->coderId:[B

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    aget-byte v0, v0, v2

    if-nez v0, :cond_0

    return v3

    :cond_0
    return v2
.end method

.method isLzma()Z
    .locals 4

    .line 57
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->coderId:[B

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-ne v1, v3, :cond_0

    aget-byte v1, v0, v2

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    aget-byte v3, v0, v1

    if-ne v3, v1, :cond_0

    const/4 v3, 0x2

    aget-byte v0, v0, v3

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method isLzma2()Z
    .locals 4

    .line 59
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->coderId:[B

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    aget-byte v0, v0, v2

    const/16 v1, 0x21

    if-ne v0, v1, :cond_0

    return v3

    :cond_0
    return v2
.end method

.method supported()Z
    .locals 2

    .line 52
    iget v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->coders:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$Folder;->coderId:[B

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isCopy()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isLzma()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/SevenZip$Folder;->isLzma2()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method
