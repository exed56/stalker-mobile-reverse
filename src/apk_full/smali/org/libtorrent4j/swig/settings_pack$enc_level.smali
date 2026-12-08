.class public final Lorg/libtorrent4j/swig/settings_pack$enc_level;
.super Ljava/lang/Object;
.source "settings_pack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/settings_pack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "enc_level"
.end annotation


# static fields
.field public static final pe_both:Lorg/libtorrent4j/swig/settings_pack$enc_level;

.field public static final pe_plaintext:Lorg/libtorrent4j/swig/settings_pack$enc_level;

.field public static final pe_rc4:Lorg/libtorrent4j/swig/settings_pack$enc_level;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/settings_pack$enc_level;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 813
    new-instance v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;

    const-string v1, "pe_plaintext"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->settings_pack_pe_plaintext_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/libtorrent4j/swig/settings_pack$enc_level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->pe_plaintext:Lorg/libtorrent4j/swig/settings_pack$enc_level;

    .line 814
    new-instance v1, Lorg/libtorrent4j/swig/settings_pack$enc_level;

    const-string v2, "pe_rc4"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->settings_pack_pe_rc4_get()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lorg/libtorrent4j/swig/settings_pack$enc_level;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/libtorrent4j/swig/settings_pack$enc_level;->pe_rc4:Lorg/libtorrent4j/swig/settings_pack$enc_level;

    .line 815
    new-instance v2, Lorg/libtorrent4j/swig/settings_pack$enc_level;

    const-string v3, "pe_both"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->settings_pack_pe_both_get()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lorg/libtorrent4j/swig/settings_pack$enc_level;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/libtorrent4j/swig/settings_pack$enc_level;->pe_both:Lorg/libtorrent4j/swig/settings_pack$enc_level;

    .line 851
    filled-new-array {v0, v1, v2}, [Lorg/libtorrent4j/swig/settings_pack$enc_level;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$enc_level;

    const/4 v0, 0x0

    .line 852
    sput v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 835
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigName:Ljava/lang/String;

    .line 836
    sget p1, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 839
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 840
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigName:Ljava/lang/String;

    .line 841
    iput p2, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 842
    sput p2, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/settings_pack$enc_level;)V
    .locals 0

    .line 845
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 846
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigName:Ljava/lang/String;

    .line 847
    iget p1, p2, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 848
    sput p1, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/settings_pack$enc_level;
    .locals 3

    .line 826
    sget-object v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$enc_level;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 828
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$enc_level;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 829
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 831
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/settings_pack$enc_level;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final swigValue()I
    .locals 1

    .line 818
    iget v0, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 822
    iget-object v0, p0, Lorg/libtorrent4j/swig/settings_pack$enc_level;->swigName:Ljava/lang/String;

    return-object v0
.end method
