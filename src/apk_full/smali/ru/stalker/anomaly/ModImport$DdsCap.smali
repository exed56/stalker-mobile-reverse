.class final Lru/stalker/anomaly/ModImport$DdsCap;
.super Ljava/lang/Object;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DdsCap"
.end annotation


# instance fields
.field head:I

.field header:[B

.field keep:J

.field skip:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 718
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static level(JJII)J
    .locals 6

    if-lez p4, :cond_0

    const-wide/16 v0, 0x3

    add-long/2addr p0, v0

    const-wide/16 v2, 0x4

    .line 784
    div-long/2addr p0, v2

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    add-long/2addr p2, v0

    div-long/2addr p2, v2

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    mul-long/2addr p0, p2

    int-to-long p2, p4

    mul-long/2addr p0, p2

    return-wide p0

    :cond_0
    mul-long/2addr p0, p2

    int-to-long p2, p5

    mul-long/2addr p0, p2

    const-wide/16 p2, 0x8

    .line 785
    div-long/2addr p0, p2

    return-wide p0
.end method

.method static plan([BIJ)Lru/stalker/anomaly/ModImport$DdsCap;
    .locals 30

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 733
    aget-byte v2, v0, v1

    const/16 v4, 0x44

    if-ne v2, v4, :cond_18

    const/4 v2, 0x1

    aget-byte v5, v0, v2

    if-ne v5, v4, :cond_18

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    const/16 v5, 0x53

    if-ne v4, v5, :cond_18

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_0

    goto/16 :goto_a

    :cond_0
    const/16 v4, 0x8

    const/4 v6, 0x4

    .line 734
    invoke-static {v0, v4, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v7

    long-to-int v7, v7

    const/16 v8, 0xc

    .line 735
    invoke-static {v0, v8, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v9

    const/16 v11, 0x10

    invoke-static {v0, v11, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v12

    const/high16 v14, 0x20000

    and-int/2addr v14, v7

    const/16 v15, 0x1c

    if-eqz v14, :cond_1

    const/4 v14, 0x0

    .line 736
    invoke-static {v0, v15, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v3

    long-to-int v3, v3

    goto :goto_0

    :cond_1
    const/4 v14, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x50

    move-object/from16 v17, v14

    .line 737
    invoke-static {v0, v4, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v14

    long-to-int v4, v14

    .line 738
    new-instance v14, Ljava/lang/String;

    const/16 v15, 0x54

    sget-object v8, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v14, v0, v15, v6, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/16 v8, 0x58

    move-wide/from16 v18, v12

    .line 739
    invoke-static {v0, v8, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v11

    long-to-int v8, v11

    const/16 v11, 0x70

    .line 740
    invoke-static {v0, v11, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v11

    const-wide/32 v20, 0x200200

    and-long v11, v11, v20

    const-wide/16 v20, 0x0

    cmp-long v11, v11, v20

    if-nez v11, :cond_17

    if-le v3, v2, :cond_17

    move-wide/from16 v11, v18

    .line 741
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v18

    const-wide/16 v22, 0x800

    cmp-long v13, v18, v22

    if-gtz v13, :cond_2

    goto/16 :goto_9

    :cond_2
    and-int/2addr v4, v6

    const/16 v13, 0x80

    const-wide/16 v1, 0x1

    if-eqz v4, :cond_11

    .line 744
    const-string v4, "DX10"

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/16 v4, 0x94

    move/from16 v5, p1

    if-ge v5, v4, :cond_3

    return-object v17

    .line 746
    :cond_3
    invoke-static {v0, v13, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v13

    const/16 v5, 0x84

    invoke-static {v0, v5, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v24

    const/16 v5, 0x88

    invoke-static {v0, v5, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v26

    const/16 v5, 0x8c

    invoke-static {v0, v5, v6}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v5

    const-wide/16 v28, 0x3

    cmp-long v8, v24, v28

    if-nez v8, :cond_b

    const-wide/16 v24, 0x4

    and-long v24, v26, v24

    cmp-long v8, v24, v20

    if-nez v8, :cond_b

    cmp-long v5, v5, v1

    if-lez v5, :cond_4

    goto :goto_2

    :cond_4
    const-wide/16 v5, 0x46

    cmp-long v5, v13, v5

    if-ltz v5, :cond_5

    const-wide/16 v5, 0x48

    cmp-long v5, v13, v5

    if-lez v5, :cond_6

    :cond_5
    const-wide/16 v5, 0x4f

    cmp-long v5, v13, v5

    if-ltz v5, :cond_7

    const-wide/16 v5, 0x51

    cmp-long v5, v13, v5

    if-gtz v5, :cond_7

    :cond_6
    const/16 v16, 0x8

    goto :goto_1

    :cond_7
    const-wide/16 v5, 0x49

    cmp-long v5, v13, v5

    if-ltz v5, :cond_8

    const-wide/16 v5, 0x4e

    cmp-long v5, v13, v5

    if-lez v5, :cond_a

    :cond_8
    const-wide/16 v5, 0x52

    cmp-long v5, v13, v5

    if-ltz v5, :cond_9

    const-wide/16 v5, 0x54

    cmp-long v5, v13, v5

    if-lez v5, :cond_a

    :cond_9
    const-wide/16 v5, 0x5e

    cmp-long v5, v13, v5

    if-ltz v5, :cond_b

    const-wide/16 v5, 0x63

    cmp-long v5, v13, v5

    if-gtz v5, :cond_b

    :cond_a
    const/16 v16, 0x10

    :goto_1
    move v13, v4

    move/from16 v28, v16

    goto :goto_5

    :cond_b
    :goto_2
    return-object v17

    .line 752
    :cond_c
    const-string v4, "DXT1"

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    const-string v4, "BC1 "

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    const-string v4, "ATI1"

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    const-string v4, "BC4"

    invoke-virtual {v14, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_4

    .line 753
    :cond_d
    const-string v4, "DXT"

    invoke-virtual {v14, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    const-string v4, "ATI2"

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    const-string v4, "BC5"

    invoke-virtual {v14, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_3

    :cond_e
    return-object v17

    :cond_f
    :goto_3
    const/16 v28, 0x10

    goto :goto_5

    :cond_10
    :goto_4
    const/16 v28, 0x8

    :goto_5
    const/16 v29, 0x0

    goto :goto_6

    :cond_11
    const/16 v4, 0x8

    if-eq v8, v4, :cond_12

    const/16 v15, 0x10

    if-eq v8, v15, :cond_12

    const/16 v4, 0x18

    if-eq v8, v4, :cond_12

    if-eq v8, v5, :cond_12

    return-object v17

    :cond_12
    move/from16 v29, v8

    const/16 v28, 0x0

    :goto_6
    move-wide/from16 v5, v20

    const/4 v4, 0x0

    .line 761
    :goto_7
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v24

    cmp-long v8, v24, v22

    if-lez v8, :cond_13

    sub-int v8, v3, v4

    const/4 v14, 0x1

    if-le v8, v14, :cond_13

    move-wide/from16 v26, v9

    move-wide/from16 v24, v11

    .line 762
    invoke-static/range {v24 .. v29}, Lru/stalker/anomaly/ModImport$DdsCap;->level(JJII)J

    move-result-wide v8

    move-wide/from16 v14, v26

    add-long/2addr v5, v8

    const-wide/16 v8, 0x2

    .line 763
    div-long/2addr v11, v8

    invoke-static {v1, v2, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .line 764
    div-long v9, v14, v8

    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_13
    move-wide v14, v9

    move-wide/from16 v8, v20

    const/4 v10, 0x0

    :goto_8
    sub-int v1, v3, v4

    if-ge v10, v1, :cond_14

    shr-long v1, v11, v10

    move/from16 v16, v3

    move/from16 v21, v4

    const-wide/16 v3, 0x1

    .line 768
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v24

    shr-long v1, v14, v10

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v26

    invoke-static/range {v24 .. v29}, Lru/stalker/anomaly/ModImport$DdsCap;->level(JJII)J

    move-result-wide v1

    add-long/2addr v8, v1

    add-int/lit8 v10, v10, 0x1

    move/from16 v3, v16

    move/from16 v4, v21

    goto :goto_8

    :cond_14
    int-to-long v2, v13

    sub-long v2, p2, v2

    sub-long/2addr v2, v5

    cmp-long v2, v2, v8

    if-gez v2, :cond_15

    return-object v17

    .line 770
    :cond_15
    new-instance v2, Lru/stalker/anomaly/ModImport$DdsCap;

    invoke-direct {v2}, Lru/stalker/anomaly/ModImport$DdsCap;-><init>()V

    .line 771
    new-array v3, v13, [B

    iput-object v3, v2, Lru/stalker/anomaly/ModImport$DdsCap;->header:[B

    const/4 v4, 0x0

    .line 772
    invoke-static {v0, v4, v3, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 773
    iget-object v0, v2, Lru/stalker/anomaly/ModImport$DdsCap;->header:[B

    long-to-int v3, v14

    const/16 v4, 0xc

    invoke-static {v0, v4, v3}, Lru/stalker/anomaly/ModImport$DdsCap;->put([BII)V

    .line 774
    iget-object v0, v2, Lru/stalker/anomaly/ModImport$DdsCap;->header:[B

    long-to-int v3, v11

    const/16 v4, 0x10

    invoke-static {v0, v4, v3}, Lru/stalker/anomaly/ModImport$DdsCap;->put([BII)V

    .line 775
    iget-object v0, v2, Lru/stalker/anomaly/ModImport$DdsCap;->header:[B

    const/16 v3, 0x1c

    invoke-static {v0, v3, v1}, Lru/stalker/anomaly/ModImport$DdsCap;->put([BII)V

    const/high16 v0, 0x80000

    and-int/2addr v0, v7

    if-eqz v0, :cond_16

    .line 776
    iget-object v0, v2, Lru/stalker/anomaly/ModImport$DdsCap;->header:[B

    move-wide/from16 v24, v11

    move-wide/from16 v26, v14

    invoke-static/range {v24 .. v29}, Lru/stalker/anomaly/ModImport$DdsCap;->level(JJII)J

    move-result-wide v3

    long-to-int v1, v3

    const/16 v3, 0x14

    invoke-static {v0, v3, v1}, Lru/stalker/anomaly/ModImport$DdsCap;->put([BII)V

    .line 777
    :cond_16
    iput v13, v2, Lru/stalker/anomaly/ModImport$DdsCap;->head:I

    .line 778
    iput-wide v5, v2, Lru/stalker/anomaly/ModImport$DdsCap;->skip:J

    .line 779
    iput-wide v8, v2, Lru/stalker/anomaly/ModImport$DdsCap;->keep:J

    return-object v2

    :cond_17
    :goto_9
    return-object v17

    :cond_18
    :goto_a
    const/16 v17, 0x0

    return-object v17
.end method

.method private static put([BII)V
    .locals 2

    int-to-byte v0, p2

    .line 789
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    .line 790
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    .line 791
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    .line 792
    aput-byte p2, p0, p1

    return-void
.end method

.method static rawHeavy([BIJ)Z
    .locals 4

    const/16 v0, 0x80

    const/4 v1, 0x0

    if-lt p1, v0, :cond_2

    const-wide/32 v2, 0x400000

    cmp-long p1, p2, v2

    if-ltz p1, :cond_2

    .line 725
    aget-byte p1, p0, v1

    const/16 p2, 0x44

    if-ne p1, p2, :cond_2

    const/4 p1, 0x1

    aget-byte p3, p0, p1

    if-ne p3, p2, :cond_2

    const/4 p2, 0x2

    aget-byte p2, p0, p2

    const/16 p3, 0x53

    if-ne p2, p3, :cond_2

    const/4 p2, 0x3

    aget-byte p2, p0, p2

    const/16 p3, 0x20

    if-eq p2, p3, :cond_0

    goto :goto_1

    :cond_0
    const/16 p2, 0x8

    const/4 p3, 0x4

    .line 726
    invoke-static {p0, p2, p3}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v2

    long-to-int p2, v2

    const/high16 v0, 0x20000

    and-int/2addr p2, v0

    if-eqz p2, :cond_1

    const/16 p2, 0x1c

    .line 727
    invoke-static {p0, p2, p3}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v2

    long-to-int p2, v2

    goto :goto_0

    :cond_1
    move p2, p1

    :goto_0
    const/16 v0, 0x50

    .line 728
    invoke-static {p0, v0, p3}, Lru/stalker/anomaly/ModImport;->-$$Nest$smle([BII)J

    move-result-wide v2

    long-to-int p0, v2

    if-gt p2, p1, :cond_2

    and-int/2addr p0, p3

    if-nez p0, :cond_2

    return p1

    :cond_2
    :goto_1
    return v1
.end method
