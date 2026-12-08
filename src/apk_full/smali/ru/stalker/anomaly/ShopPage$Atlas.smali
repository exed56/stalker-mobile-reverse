.class final Lru/stalker/anomaly/ShopPage$Atlas;
.super Ljava/lang/Object;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Atlas"
.end annotation


# instance fields
.field final alpha:Z

.field final am:I

.field final bm:I

.field final bpp:I

.field final d:[B

.field final gm:I

.field final h:I

.field final kind:I

.field final off:I

.field final rm:I

.field final w:I


# direct methods
.method private constructor <init>([BIIIIIIIIIZ)V
    .locals 0

    .line 3753
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3754
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$Atlas;->d:[B

    .line 3755
    iput p2, p0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    .line 3756
    iput p3, p0, Lru/stalker/anomaly/ShopPage$Atlas;->h:I

    .line 3757
    iput p4, p0, Lru/stalker/anomaly/ShopPage$Atlas;->off:I

    .line 3758
    iput p5, p0, Lru/stalker/anomaly/ShopPage$Atlas;->kind:I

    .line 3759
    iput p6, p0, Lru/stalker/anomaly/ShopPage$Atlas;->bpp:I

    .line 3760
    iput p7, p0, Lru/stalker/anomaly/ShopPage$Atlas;->rm:I

    .line 3761
    iput p8, p0, Lru/stalker/anomaly/ShopPage$Atlas;->gm:I

    .line 3762
    iput p9, p0, Lru/stalker/anomaly/ShopPage$Atlas;->bm:I

    .line 3763
    iput p10, p0, Lru/stalker/anomaly/ShopPage$Atlas;->am:I

    .line 3764
    iput-boolean p11, p0, Lru/stalker/anomaly/ShopPage$Atlas;->alpha:Z

    return-void
.end method

.method static read(Ljava/io/File;)Lru/stalker/anomaly/ShopPage$Atlas;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3768
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v2, v0, [B

    .line 3769
    new-instance v1, Ljava/io/FileInputStream;

    move-object/from16 v3, p0

    invoke-direct {v1, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v3, 0x0

    move v4, v3

    .line 3771
    :goto_0
    const-string v5, "\u043e\u0431\u0440\u0435\u0437\u0430\u043d"

    if-ge v4, v0, :cond_1

    sub-int v6, v0, v4

    .line 3772
    :try_start_0
    invoke-virtual {v1, v2, v4, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-ltz v6, :cond_0

    add-int/2addr v4, v6

    goto :goto_0

    .line 3773
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 3769
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2

    .line 3776
    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    const/16 v1, 0x80

    if-lt v0, v1, :cond_15

    .line 3777
    aget-byte v4, v2, v3

    const/16 v6, 0x44

    if-ne v4, v6, :cond_15

    const/4 v4, 0x1

    aget-byte v7, v2, v4

    if-ne v7, v6, :cond_15

    const/4 v6, 0x2

    aget-byte v6, v2, v6

    const/16 v7, 0x53

    if-ne v6, v7, :cond_15

    const/16 v6, 0xc

    .line 3778
    invoke-static {v2, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v6

    const/16 v7, 0x10

    move v8, v3

    invoke-static {v2, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v3

    const/16 v9, 0x50

    invoke-static {v2, v9}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v9

    .line 3779
    new-instance v10, Ljava/lang/String;

    const/16 v11, 0x54

    const-string v12, "US-ASCII"

    const/4 v13, 0x4

    invoke-direct {v10, v2, v11, v13, v12}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 3781
    const-string v11, "DX10"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "DXT5"

    const-string v14, "DXT3"

    const-string v15, "DXT1"

    if-eqz v11, :cond_8

    .line 3782
    invoke-static {v2, v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v1

    const/16 v10, 0x47

    if-eq v1, v10, :cond_7

    const/16 v10, 0x48

    if-ne v1, v10, :cond_2

    goto :goto_4

    :cond_2
    const/16 v10, 0x4a

    if-eq v1, v10, :cond_6

    const/16 v10, 0x4b

    if-ne v1, v10, :cond_3

    goto :goto_3

    :cond_3
    const/16 v10, 0x4d

    if-eq v1, v10, :cond_5

    const/16 v10, 0x4e

    if-ne v1, v10, :cond_4

    goto :goto_2

    .line 3783
    :cond_4
    const-string v1, "?"

    move-object v10, v1

    goto :goto_5

    :cond_5
    :goto_2
    move-object v10, v12

    goto :goto_5

    :cond_6
    :goto_3
    move-object v10, v14

    goto :goto_5

    :cond_7
    :goto_4
    move-object v10, v15

    :goto_5
    const/16 v1, 0x94

    :cond_8
    if-lez v3, :cond_14

    if-lez v6, :cond_14

    const/16 v11, 0x4000

    if-gt v3, v11, :cond_14

    if-gt v6, v11, :cond_14

    and-int/lit8 v11, v9, 0x4

    const/4 v7, 0x3

    if-eqz v11, :cond_f

    .line 3788
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    move v7, v6

    move v6, v4

    goto :goto_7

    :cond_9
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    :goto_6
    move/from16 v16, v7

    move v7, v6

    move/from16 v6, v16

    goto :goto_7

    :cond_a
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    const/4 v7, 0x5

    goto :goto_6

    :cond_b
    move v7, v6

    move v6, v8

    :goto_7
    if-eqz v6, :cond_e

    add-int/lit8 v8, v3, 0x3

    .line 3790
    div-int/2addr v8, v13

    int-to-long v8, v8

    add-int/lit8 v10, v7, 0x3

    div-int/2addr v10, v13

    int-to-long v10, v10

    mul-long/2addr v8, v10

    if-ne v6, v4, :cond_c

    const/16 v4, 0x8

    goto :goto_8

    :cond_c
    const/16 v4, 0x10

    :goto_8
    int-to-long v10, v4

    mul-long/2addr v8, v10

    int-to-long v10, v1

    add-long/2addr v10, v8

    int-to-long v8, v0

    cmp-long v0, v10, v8

    if-gtz v0, :cond_d

    move v5, v1

    .line 3792
    new-instance v1, Lru/stalker/anomaly/ShopPage$Atlas;

    const/4 v11, 0x0

    const/4 v12, 0x0

    move v4, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v12}, Lru/stalker/anomaly/ShopPage$Atlas;-><init>([BIIIIIIIIIZ)V

    return-object v1

    :cond_d
    move-object v1, v5

    .line 3791
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3789
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0444\u043e\u0440\u043c\u0430\u0442 "

    invoke-virtual {v1, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    move-object/from16 v16, v5

    move v5, v1

    move-object/from16 v1, v16

    move/from16 v16, v6

    move v6, v4

    move/from16 v4, v16

    const/16 v10, 0x58

    .line 3794
    invoke-static {v2, v10}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v10

    div-int/lit8 v11, v10, 0x8

    if-eq v11, v7, :cond_11

    if-ne v11, v13, :cond_10

    goto :goto_9

    .line 3795
    :cond_10
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0431\u0438\u0442 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_9
    int-to-long v12, v5

    int-to-long v14, v3

    move/from16 p0, v6

    int-to-long v6, v4

    mul-long/2addr v14, v6

    int-to-long v6, v11

    mul-long/2addr v14, v6

    add-long/2addr v12, v14

    int-to-long v6, v0

    cmp-long v0, v12, v6

    if-gtz v0, :cond_13

    .line 3797
    new-instance v1, Lru/stalker/anomaly/ShopPage$Atlas;

    const/16 v0, 0x5c

    invoke-static {v2, v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v0

    const/16 v6, 0x60

    invoke-static {v2, v6}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v6

    const/16 v7, 0x64

    invoke-static {v2, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v10

    const/16 v7, 0x68

    invoke-static {v2, v7}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smle32([BI)I

    move-result v7

    and-int/lit8 v9, v9, 0x1

    if-eqz v9, :cond_12

    move/from16 v12, p0

    goto :goto_a

    :cond_12
    move v12, v8

    :goto_a
    move v9, v6

    const/4 v6, 0x0

    move v8, v11

    move v11, v7

    move v7, v8

    move v8, v0

    invoke-direct/range {v1 .. v12}, Lru/stalker/anomaly/ShopPage$Atlas;-><init>([BIIIIIIIIIZ)V

    return-object v1

    .line 3796
    :cond_13
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    move v4, v6

    .line 3786
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0440\u0430\u0437\u043c\u0435\u0440 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3777
    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435 DDS"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method crop(IIII)Landroid/graphics/Bitmap;
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    mul-int v5, v3, v4

    .line 3802
    new-array v5, v5, [I

    .line 3803
    iget v6, v0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    add-int v7, v1, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v7, v0, Lru/stalker/anomaly/ShopPage$Atlas;->h:I

    add-int v8, v2, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v8, 0x0

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 3804
    iget v11, v0, Lru/stalker/anomaly/ShopPage$Atlas;->kind:I

    if-nez v11, :cond_3

    :goto_0
    if-ge v10, v7, :cond_9

    move v11, v9

    :goto_1
    if-ge v11, v6, :cond_2

    .line 3807
    iget v15, v0, Lru/stalker/anomaly/ShopPage$Atlas;->off:I

    iget v8, v0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    mul-int/2addr v8, v10

    add-int/2addr v8, v11

    const/16 v16, 0x8

    iget v12, v0, Lru/stalker/anomaly/ShopPage$Atlas;->bpp:I

    mul-int/2addr v8, v12

    add-int/2addr v15, v8

    .line 3808
    iget-object v8, v0, Lru/stalker/anomaly/ShopPage$Atlas;->d:[B

    const/16 v17, 0x10

    aget-byte v13, v8, v15

    const/16 v14, 0xff

    and-int/2addr v13, v14

    add-int/lit8 v19, v15, 0x1

    aget-byte v1, v8, v19

    and-int/2addr v1, v14

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v13

    add-int/lit8 v13, v15, 0x2

    aget-byte v13, v8, v13

    and-int/2addr v13, v14

    shl-int/lit8 v13, v13, 0x10

    or-int/2addr v1, v13

    const/4 v13, 0x4

    if-ne v12, v13, :cond_0

    add-int/lit8 v15, v15, 0x3

    aget-byte v8, v8, v15

    and-int/2addr v8, v14

    shl-int/lit8 v8, v8, 0x18

    goto :goto_2

    :cond_0
    const/4 v8, 0x0

    :goto_2
    or-int/2addr v1, v8

    .line 3809
    iget v8, v0, Lru/stalker/anomaly/ShopPage$Atlas;->am:I

    if-eqz v8, :cond_1

    iget-boolean v12, v0, Lru/stalker/anomaly/ShopPage$Atlas;->alpha:Z

    if-eqz v12, :cond_1

    invoke-static {v1, v8}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smchan(II)I

    move-result v14

    :cond_1
    sub-int v8, v10, v2

    mul-int/2addr v8, v3

    sub-int v12, v11, p1

    add-int/2addr v8, v12

    shl-int/lit8 v12, v14, 0x18

    .line 3810
    iget v13, v0, Lru/stalker/anomaly/ShopPage$Atlas;->rm:I

    invoke-static {v1, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smchan(II)I

    move-result v13

    shl-int/lit8 v13, v13, 0x10

    or-int/2addr v12, v13

    iget v13, v0, Lru/stalker/anomaly/ShopPage$Atlas;->gm:I

    invoke-static {v1, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smchan(II)I

    move-result v13

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v12, v13

    iget v13, v0, Lru/stalker/anomaly/ShopPage$Atlas;->bm:I

    invoke-static {v1, v13}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smchan(II)I

    move-result v1

    or-int/2addr v1, v12

    aput v1, v5, v8

    add-int/lit8 v11, v11, 0x1

    move/from16 v1, p1

    const/4 v8, 0x0

    goto :goto_1

    :cond_2
    const/16 v16, 0x8

    const/16 v17, 0x10

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, p1

    const/4 v8, 0x0

    goto :goto_0

    :cond_3
    const/16 v16, 0x8

    const/16 v17, 0x10

    if-le v6, v9, :cond_9

    if-le v7, v10, :cond_9

    move/from16 v1, v17

    .line 3813
    new-array v8, v1, [I

    const/4 v13, 0x4

    new-array v1, v13, [I

    move/from16 v12, v16

    new-array v14, v12, [I

    .line 3814
    iget v15, v0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    add-int/lit8 v15, v15, 0x3

    div-int/2addr v15, v13

    const/4 v12, 0x1

    if-ne v11, v12, :cond_4

    const/16 v12, 0x8

    goto :goto_3

    :cond_4
    const/16 v12, 0x10

    .line 3815
    :goto_3
    div-int/lit8 v11, v10, 0x4

    :goto_4
    add-int/lit8 v16, v7, -0x1

    move/from16 v18, v13

    div-int/lit8 v13, v16, 0x4

    if-gt v11, v13, :cond_9

    .line 3816
    div-int/lit8 v13, v9, 0x4

    :goto_5
    add-int/lit8 v16, v6, -0x1

    move-object/from16 v23, v1

    div-int/lit8 v1, v16, 0x4

    if-gt v13, v1, :cond_8

    .line 3817
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Atlas;->d:[B

    move-object/from16 v19, v1

    iget v1, v0, Lru/stalker/anomaly/ShopPage$Atlas;->off:I

    mul-int v16, v11, v15

    add-int v16, v16, v13

    mul-int v16, v16, v12

    add-int v20, v1, v16

    iget v1, v0, Lru/stalker/anomaly/ShopPage$Atlas;->kind:I

    move/from16 v21, v1

    move-object/from16 v22, v8

    move-object/from16 v24, v14

    invoke-static/range {v19 .. v24}, Lru/stalker/anomaly/ShopPage;->-$$Nest$smblock([BII[I[I[I)V

    const/4 v1, 0x0

    :goto_6
    const/16 v8, 0x10

    if-ge v1, v8, :cond_7

    mul-int/lit8 v14, v13, 0x4

    and-int/lit8 v16, v1, 0x3

    add-int v14, v14, v16

    mul-int/lit8 v16, v11, 0x4

    shr-int/lit8 v17, v1, 0x2

    add-int v8, v16, v17

    if-lt v14, v9, :cond_6

    if-ge v14, v6, :cond_6

    if-lt v8, v10, :cond_6

    if-lt v8, v7, :cond_5

    goto :goto_7

    :cond_5
    sub-int/2addr v8, v2

    mul-int/2addr v8, v3

    sub-int v14, v14, p1

    add-int/2addr v8, v14

    .line 3821
    aget v14, v22, v1

    aput v14, v5, v8

    :cond_6
    :goto_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v8, v22

    move-object/from16 v1, v23

    move-object/from16 v14, v24

    goto :goto_5

    :cond_8
    move-object/from16 v22, v8

    move-object/from16 v24, v14

    add-int/lit8 v11, v11, 0x1

    move/from16 v13, v18

    move-object/from16 v1, v23

    goto :goto_4

    .line 3825
    :cond_9
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v3, v4, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    return-object v1
.end method
