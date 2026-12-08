.class public final Lorg/libtorrent4j/Sha1Hash;
.super Lorg/libtorrent4j/SwigObject;
.source "Sha1Hash.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/libtorrent4j/SwigObject<",
        "Lorg/libtorrent4j/swig/sha1_hash;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lorg/libtorrent4j/Sha1Hash;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    new-instance v0, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/sha1_hash;-><init>()V

    invoke-direct {p0, v0}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-void
.end method

.method public constructor <init>(Lorg/libtorrent4j/swig/sha1_hash;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lorg/libtorrent4j/SwigObject;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method static convert(Lorg/libtorrent4j/swig/sha1_hash_vector;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/libtorrent4j/swig/sha1_hash_vector;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/libtorrent4j/Sha1Hash;",
            ">;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/libtorrent4j/swig/sha1_hash_vector;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 167
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/sha1_hash_vector;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/sha1_hash;

    .line 168
    new-instance v2, Lorg/libtorrent4j/Sha1Hash;

    invoke-direct {v2, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static fromBytes([B)Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 150
    array-length v0, p0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    .line 154
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    new-instance v1, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-static {p0}, Lorg/libtorrent4j/Vectors;->bytes2byte_vector([B)Lorg/libtorrent4j/swig/byte_vector;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/libtorrent4j/swig/sha1_hash;-><init>(Lorg/libtorrent4j/swig/byte_vector;)V

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0

    .line 151
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "bytes array must be of length 20"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static max()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 132
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    invoke-static {}, Lorg/libtorrent4j/swig/sha1_hash;->max()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public static min()Lorg/libtorrent4j/Sha1Hash;
    .locals 2

    .line 143
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    invoke-static {}, Lorg/libtorrent4j/swig/sha1_hash;->min()Lorg/libtorrent4j/swig/sha1_hash;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public static parseHex(Ljava/lang/String;)Lorg/libtorrent4j/Sha1Hash;
    .locals 0

    .line 161
    invoke-static {p0}, Lorg/libtorrent4j/Hex;->decode(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lorg/libtorrent4j/Sha1Hash;->fromBytes([B)Lorg/libtorrent4j/Sha1Hash;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 48
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/sha1_hash;->clear()V

    return-void
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Lorg/libtorrent4j/Sha1Hash;->clone()Lorg/libtorrent4j/Sha1Hash;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/libtorrent4j/Sha1Hash;
    .locals 3

    .line 121
    new-instance v0, Lorg/libtorrent4j/Sha1Hash;

    new-instance v1, Lorg/libtorrent4j/swig/sha1_hash;

    iget-object v2, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v2, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/sha1_hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Sha1Hash;-><init>(Lorg/libtorrent4j/swig/sha1_hash;)V

    return-object v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 26
    check-cast p1, Lorg/libtorrent4j/Sha1Hash;

    invoke-virtual {p0, p1}, Lorg/libtorrent4j/Sha1Hash;->compareTo(Lorg/libtorrent4j/Sha1Hash;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/libtorrent4j/Sha1Hash;)I
    .locals 1

    .line 84
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    iget-object p1, p1, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast p1, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-static {v0, p1}, Lorg/libtorrent4j/swig/sha1_hash;->compare(Lorg/libtorrent4j/swig/sha1_hash;Lorg/libtorrent4j/swig/sha1_hash;)I

    move-result p1

    return p1
.end method

.method public countLeadingZeroes()I
    .locals 1

    .line 64
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/sha1_hash;->count_leading_zeroes()I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 104
    instance-of v0, p1, Lorg/libtorrent4j/Sha1Hash;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 108
    :cond_0
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    check-cast p1, Lorg/libtorrent4j/Sha1Hash;

    iget-object p1, p1, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast p1, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/sha1_hash;->eq(Lorg/libtorrent4j/swig/sha1_hash;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/sha1_hash;->hash_code()I

    move-result v0

    return v0
.end method

.method public isAllZeros()Z
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/sha1_hash;->is_all_zeros()Z

    move-result v0

    return v0
.end method

.method public toHex()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/libtorrent4j/Sha1Hash;->h:Ljava/lang/Object;

    check-cast v0, Lorg/libtorrent4j/swig/sha1_hash;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/sha1_hash;->to_hex()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 95
    invoke-virtual {p0}, Lorg/libtorrent4j/Sha1Hash;->toHex()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
