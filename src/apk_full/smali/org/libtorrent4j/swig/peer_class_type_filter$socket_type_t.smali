.class public final Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;
.super Ljava/lang/Object;
.source "peer_class_type_filter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/peer_class_type_filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "socket_type_t"
.end annotation


# static fields
.field public static final i2p_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

.field public static final num_socket_types:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

.field public static final ssl_tcp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

.field public static final ssl_utp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

.field public static final tcp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

.field public static final utp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 60
    new-instance v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const-string v1, "tcp_socket"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->peer_class_type_filter_tcp_socket_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->tcp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    .line 61
    new-instance v1, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const-string v2, "utp_socket"

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->utp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    .line 62
    new-instance v2, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const-string v3, "ssl_tcp_socket"

    invoke-direct {v2, v3}, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;-><init>(Ljava/lang/String;)V

    sput-object v2, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->ssl_tcp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    .line 63
    new-instance v3, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const-string v4, "ssl_utp_socket"

    invoke-direct {v3, v4}, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;-><init>(Ljava/lang/String;)V

    sput-object v3, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->ssl_utp_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    .line 64
    new-instance v4, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const-string v5, "i2p_socket"

    invoke-direct {v4, v5}, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;-><init>(Ljava/lang/String;)V

    sput-object v4, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->i2p_socket:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    .line 65
    new-instance v5, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const-string v6, "num_socket_types"

    invoke-direct {v5, v6}, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;-><init>(Ljava/lang/String;)V

    sput-object v5, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->num_socket_types:Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    .line 101
    filled-new-array/range {v0 .. v5}, [Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValues:[Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    const/4 v0, 0x0

    .line 102
    sput v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigName:Ljava/lang/String;

    .line 86
    sget p1, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigName:Ljava/lang/String;

    .line 91
    iput p2, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 92
    sput p2, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigName:Ljava/lang/String;

    .line 97
    iget p1, p2, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 98
    sput p1, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;
    .locals 3

    .line 76
    sget-object v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValues:[Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 78
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValues:[Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 79
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 81
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;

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

    .line 68
    iget v0, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lorg/libtorrent4j/swig/peer_class_type_filter$socket_type_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
