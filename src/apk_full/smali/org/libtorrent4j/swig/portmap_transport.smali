.class public final Lorg/libtorrent4j/swig/portmap_transport;
.super Ljava/lang/Object;
.source "portmap_transport.java"


# static fields
.field public static final natpmp:Lorg/libtorrent4j/swig/portmap_transport;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/portmap_transport;

.field public static final upnp:Lorg/libtorrent4j/swig/portmap_transport;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 12
    new-instance v0, Lorg/libtorrent4j/swig/portmap_transport;

    const-string v1, "natpmp"

    invoke-direct {v0, v1}, Lorg/libtorrent4j/swig/portmap_transport;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/libtorrent4j/swig/portmap_transport;->natpmp:Lorg/libtorrent4j/swig/portmap_transport;

    .line 13
    new-instance v1, Lorg/libtorrent4j/swig/portmap_transport;

    const-string v2, "upnp"

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/portmap_transport;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/libtorrent4j/swig/portmap_transport;->upnp:Lorg/libtorrent4j/swig/portmap_transport;

    .line 49
    filled-new-array {v0, v1}, [Lorg/libtorrent4j/swig/portmap_transport;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/portmap_transport;->swigValues:[Lorg/libtorrent4j/swig/portmap_transport;

    const/4 v0, 0x0

    .line 50
    sput v0, Lorg/libtorrent4j/swig/portmap_transport;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigName:Ljava/lang/String;

    .line 34
    sget p1, Lorg/libtorrent4j/swig/portmap_transport;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/portmap_transport;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigName:Ljava/lang/String;

    .line 39
    iput p2, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 40
    sput p2, Lorg/libtorrent4j/swig/portmap_transport;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/portmap_transport;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigName:Ljava/lang/String;

    .line 45
    iget p1, p2, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 46
    sput p1, Lorg/libtorrent4j/swig/portmap_transport;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/portmap_transport;
    .locals 3

    .line 24
    sget-object v0, Lorg/libtorrent4j/swig/portmap_transport;->swigValues:[Lorg/libtorrent4j/swig/portmap_transport;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 26
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/portmap_transport;->swigValues:[Lorg/libtorrent4j/swig/portmap_transport;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 27
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 29
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/portmap_transport;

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

    .line 16
    iget v0, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lorg/libtorrent4j/swig/portmap_transport;->swigName:Ljava/lang/String;

    return-object v0
.end method
