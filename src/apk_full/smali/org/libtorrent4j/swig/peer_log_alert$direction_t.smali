.class public final Lorg/libtorrent4j/swig/peer_log_alert$direction_t;
.super Ljava/lang/Object;
.source "peer_log_alert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/peer_log_alert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "direction_t"
.end annotation


# static fields
.field public static final incoming:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

.field public static final incoming_message:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

.field public static final info:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

.field public static final outgoing:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

.field public static final outgoing_message:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/peer_log_alert$direction_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 88
    new-instance v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    const-string v1, "incoming_message"

    invoke-direct {v0, v1}, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->incoming_message:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    .line 89
    new-instance v1, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    const-string v2, "outgoing_message"

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->outgoing_message:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    .line 90
    new-instance v2, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    const-string v3, "incoming"

    invoke-direct {v2, v3}, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;-><init>(Ljava/lang/String;)V

    sput-object v2, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->incoming:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    .line 91
    new-instance v3, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    const-string v4, "outgoing"

    invoke-direct {v3, v4}, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;-><init>(Ljava/lang/String;)V

    sput-object v3, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->outgoing:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    .line 92
    new-instance v4, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    const-string v5, "info"

    invoke-direct {v4, v5}, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;-><init>(Ljava/lang/String;)V

    sput-object v4, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->info:Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    .line 128
    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValues:[Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    const/4 v0, 0x0

    .line 129
    sput v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigName:Ljava/lang/String;

    .line 113
    sget p1, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigName:Ljava/lang/String;

    .line 118
    iput p2, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 119
    sput p2, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/peer_log_alert$direction_t;)V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput-object p1, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigName:Ljava/lang/String;

    .line 124
    iget p1, p2, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 125
    sput p1, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/peer_log_alert$direction_t;
    .locals 3

    .line 103
    sget-object v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValues:[Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 105
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValues:[Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 106
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 108
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;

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

    .line 95
    iget v0, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lorg/libtorrent4j/swig/peer_log_alert$direction_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
