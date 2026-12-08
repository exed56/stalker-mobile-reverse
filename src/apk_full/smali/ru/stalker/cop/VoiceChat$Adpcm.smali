.class final Lru/stalker/cop/VoiceChat$Adpcm;
.super Ljava/lang/Object;
.source "VoiceChat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/VoiceChat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Adpcm"
.end annotation


# static fields
.field private static final INDEX:[I

.field private static final STEP:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x59

    .line 385
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/cop/VoiceChat$Adpcm;->STEP:[I

    const/16 v0, 0x10

    .line 389
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lru/stalker/cop/VoiceChat$Adpcm;->INDEX:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0x10
        0x11
        0x13
        0x15
        0x17
        0x19
        0x1c
        0x1f
        0x22
        0x25
        0x29
        0x2d
        0x32
        0x37
        0x3c
        0x42
        0x49
        0x50
        0x58
        0x61
        0x6b
        0x76
        0x82
        0x8f
        0x9d
        0xad
        0xbe
        0xd1
        0xe6
        0xfd
        0x117
        0x133
        0x151
        0x173
        0x198
        0x1c1
        0x1ee
        0x220
        0x256
        0x292
        0x2d4
        0x31c
        0x36c
        0x3c3
        0x424
        0x48e
        0x502
        0x583
        0x610
        0x6ab
        0x756
        0x812
        0x8e0
        0x9c3
        0xabd
        0xbd0
        0xcff
        0xe4c
        0xfba
        0x114c
        0x1307
        0x14ee
        0x1706
        0x1954
        0x1bdc
        0x1ea5
        0x21b6
        0x2515
        0x28ca
        0x2cdf
        0x315b
        0x364b
        0x3bb9
        0x41b2
        0x4844
        0x4f7e
        0x5771
        0x602f
        0x69ce
        0x7462
        0x7fff
    .end array-data

    :array_1
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x4
        0x6
        0x8
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x4
        0x6
        0x8
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decode([BII)[S
    .locals 11

    add-int/lit8 p2, p2, -0x3

    mul-int/lit8 p2, p2, 0x2

    const/4 v0, 0x0

    .line 424
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [S

    .line 425
    aget-byte v2, p0, p1

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    add-int/lit8 v3, p1, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    int-to-short v2, v2

    add-int/lit8 v3, p1, 0x2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x58

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    move v5, v0

    :goto_0
    if-ge v5, p2, :cond_4

    add-int/lit8 v6, p1, 0x3

    .line 427
    div-int/lit8 v7, v5, 0x2

    add-int/2addr v6, v7

    aget-byte v6, p0, v6

    and-int/lit8 v7, v5, 0x1

    mul-int/lit8 v7, v7, 0x4

    shr-int/2addr v6, v7

    and-int/lit8 v7, v6, 0xf

    sget-object v8, Lru/stalker/cop/VoiceChat$Adpcm;->STEP:[I

    aget v8, v8, v3

    shr-int/lit8 v9, v8, 0x3

    and-int/lit8 v10, v6, 0x4

    if-eqz v10, :cond_0

    add-int/2addr v9, v8

    :cond_0
    and-int/lit8 v10, v6, 0x2

    if-eqz v10, :cond_1

    shr-int/lit8 v10, v8, 0x1

    add-int/2addr v9, v10

    :cond_1
    and-int/lit8 v10, v6, 0x1

    if-eqz v10, :cond_2

    shr-int/lit8 v8, v8, 0x2

    add-int/2addr v9, v8

    :cond_2
    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_3

    neg-int v9, v9

    :cond_3
    add-int/2addr v2, v9

    const/16 v6, 0x7fff

    .line 432
    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v6, -0x8000

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 433
    sget-object v6, Lru/stalker/cop/VoiceChat$Adpcm;->INDEX:[I

    aget v6, v6, v7

    add-int/2addr v3, v6

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-short v6, v2

    .line 434
    aput-short v6, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method static encode([S)[B
    .locals 12

    .line 392
    array-length v0, p0

    const/4 v1, 0x2

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x3

    new-array v0, v0, [B

    const/4 v2, 0x0

    .line 393
    aget-short v3, p0, v2

    const/4 v4, 0x1

    move v6, v2

    move v5, v4

    .line 396
    :goto_0
    array-length v7, p0

    const/16 v8, 0x8

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v5, v7, :cond_0

    aget-short v7, p0, v5

    add-int/lit8 v8, v5, -0x1

    aget-short v8, p0, v8

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    move v5, v2

    :goto_1
    const/16 v7, 0x58

    if-ge v5, v7, :cond_1

    .line 397
    sget-object v9, Lru/stalker/cop/VoiceChat$Adpcm;->STEP:[I

    aget v9, v9, v5

    div-int/lit8 v10, v6, 0x2

    if-ge v9, v10, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    shr-int/lit8 v6, v3, 0x8

    int-to-byte v6, v6

    .line 398
    aput-byte v6, v0, v2

    int-to-byte v6, v3

    .line 399
    aput-byte v6, v0, v4

    int-to-byte v4, v5

    .line 400
    aput-byte v4, v0, v1

    move v1, v2

    .line 401
    :goto_2
    array-length v4, p0

    if-ge v1, v4, :cond_8

    .line 402
    sget-object v4, Lru/stalker/cop/VoiceChat$Adpcm;->STEP:[I

    aget v4, v4, v5

    aget-short v6, p0, v1

    sub-int/2addr v6, v3

    if-gez v6, :cond_2

    neg-int v6, v6

    move v9, v8

    goto :goto_3

    :cond_2
    move v9, v2

    :goto_3
    shr-int/lit8 v10, v4, 0x3

    if-lt v6, v4, :cond_3

    or-int/lit8 v9, v9, 0x4

    sub-int/2addr v6, v4

    add-int/2addr v10, v4

    :cond_3
    shr-int/lit8 v11, v4, 0x1

    if-lt v6, v11, :cond_4

    or-int/lit8 v9, v9, 0x2

    sub-int/2addr v6, v11

    add-int/2addr v10, v11

    :cond_4
    shr-int/lit8 v4, v4, 0x2

    if-lt v6, v4, :cond_5

    or-int/lit8 v9, v9, 0x1

    add-int/2addr v10, v4

    :cond_5
    and-int/lit8 v4, v9, 0x8

    if-eqz v4, :cond_6

    neg-int v10, v10

    :cond_6
    add-int/2addr v3, v10

    const/16 v4, 0x7fff

    .line 414
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v4, -0x8000

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 415
    sget-object v4, Lru/stalker/cop/VoiceChat$Adpcm;->INDEX:[I

    aget v4, v4, v9

    add-int/2addr v5, v4

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    and-int/lit8 v4, v1, 0x1

    if-nez v4, :cond_7

    .line 416
    div-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x3

    int-to-byte v6, v9

    aput-byte v6, v0, v4

    goto :goto_4

    .line 417
    :cond_7
    div-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x3

    aget-byte v6, v0, v4

    shl-int/lit8 v9, v9, 0x4

    int-to-byte v9, v9

    or-int/2addr v6, v9

    int-to-byte v6, v6

    aput-byte v6, v0, v4

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    return-object v0
.end method
