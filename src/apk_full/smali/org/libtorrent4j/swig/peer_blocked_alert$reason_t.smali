.class public final Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;
.super Ljava/lang/Object;
.source "peer_blocked_alert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/peer_blocked_alert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "reason_t"
.end annotation


# static fields
.field public static final i2p_mixed:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final invalid_local_interface:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final ip_filter:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final port_filter:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final privileged_ports:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final ssrf_mitigation:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final tcp_disabled:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

.field public static final utp_disabled:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 75
    new-instance v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v1, "ip_filter"

    invoke-direct {v0, v1}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->ip_filter:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 76
    new-instance v1, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v2, "port_filter"

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->port_filter:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 77
    new-instance v2, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v3, "i2p_mixed"

    invoke-direct {v2, v3}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v2, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->i2p_mixed:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 78
    new-instance v3, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v4, "privileged_ports"

    invoke-direct {v3, v4}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v3, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->privileged_ports:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 79
    new-instance v4, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v5, "utp_disabled"

    invoke-direct {v4, v5}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v4, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->utp_disabled:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 80
    new-instance v5, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v6, "tcp_disabled"

    invoke-direct {v5, v6}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v5, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->tcp_disabled:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 81
    new-instance v6, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v7, "invalid_local_interface"

    invoke-direct {v6, v7}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v6, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->invalid_local_interface:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 82
    new-instance v7, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const-string v8, "ssrf_mitigation"

    invoke-direct {v7, v8}, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;-><init>(Ljava/lang/String;)V

    sput-object v7, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->ssrf_mitigation:Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    .line 118
    filled-new-array/range {v0 .. v7}, [Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValues:[Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    const/4 v0, 0x0

    .line 119
    sput v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigName:Ljava/lang/String;

    .line 103
    sget p1, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigName:Ljava/lang/String;

    .line 108
    iput p2, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 109
    sput p2, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;)V
    .locals 0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigName:Ljava/lang/String;

    .line 114
    iget p1, p2, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 115
    sput p1, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;
    .locals 3

    .line 93
    sget-object v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValues:[Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 95
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValues:[Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 96
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 98
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;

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

    .line 85
    iget v0, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/libtorrent4j/swig/peer_blocked_alert$reason_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
