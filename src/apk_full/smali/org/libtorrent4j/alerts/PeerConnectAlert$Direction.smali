.class public final enum Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;
.super Ljava/lang/Enum;
.source "PeerConnectAlert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/alerts/PeerConnectAlert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Direction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

.field public static final enum IN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

.field public static final enum OUT:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

.field public static final enum UNKNOWN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;


# instance fields
.field private final swigValue:I


# direct methods
.method private static synthetic $values()[Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;
    .locals 3

    .line 41
    sget-object v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->IN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    sget-object v1, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->OUT:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    sget-object v2, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->UNKNOWN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    filled-new-array {v0, v1, v2}, [Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 46
    new-instance v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    sget-object v1, Lorg/libtorrent4j/swig/peer_connect_alert$direction_t;->in:Lorg/libtorrent4j/swig/peer_connect_alert$direction_t;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/peer_connect_alert$direction_t;->swigValue()I

    move-result v1

    const-string v2, "IN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->IN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    .line 51
    new-instance v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    sget-object v1, Lorg/libtorrent4j/swig/peer_connect_alert$direction_t;->out:Lorg/libtorrent4j/swig/peer_connect_alert$direction_t;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/peer_connect_alert$direction_t;->swigValue()I

    move-result v1

    const-string v2, "OUT"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->OUT:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    .line 56
    new-instance v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    const/4 v1, 0x2

    const/4 v2, -0x1

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->UNKNOWN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    .line 41
    invoke-static {}, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->$values()[Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->$VALUES:[Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 59
    iput p3, p0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->swigValue:I

    return-void
.end method

.method public static fromSwig(I)Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;
    .locals 5

    .line 76
    const-class v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    invoke-virtual {v0}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    .line 77
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 78
    invoke-virtual {v3}, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->swig()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 82
    :cond_1
    sget-object p0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->UNKNOWN:Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 41
    const-class v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    return-object p0
.end method

.method public static values()[Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;
    .locals 1

    .line 41
    sget-object v0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->$VALUES:[Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    invoke-virtual {v0}, [Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;

    return-object v0
.end method


# virtual methods
.method public swig()I
    .locals 1

    .line 68
    iget v0, p0, Lorg/libtorrent4j/alerts/PeerConnectAlert$Direction;->swigValue:I

    return v0
.end method
