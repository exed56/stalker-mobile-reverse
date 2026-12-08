.class public final Lorg/libtorrent4j/swig/port_filter$access_flags;
.super Ljava/lang/Object;
.source "port_filter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/port_filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "access_flags"
.end annotation


# static fields
.field public static final blocked:Lorg/libtorrent4j/swig/port_filter$access_flags;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/port_filter$access_flags;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 68
    new-instance v0, Lorg/libtorrent4j/swig/port_filter$access_flags;

    const-string v1, "blocked"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->port_filter_blocked_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/libtorrent4j/swig/port_filter$access_flags;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/libtorrent4j/swig/port_filter$access_flags;->blocked:Lorg/libtorrent4j/swig/port_filter$access_flags;

    .line 104
    filled-new-array {v0}, [Lorg/libtorrent4j/swig/port_filter$access_flags;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValues:[Lorg/libtorrent4j/swig/port_filter$access_flags;

    const/4 v0, 0x0

    .line 105
    sput v0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigName:Ljava/lang/String;

    .line 89
    sget p1, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput-object p1, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigName:Ljava/lang/String;

    .line 94
    iput p2, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 95
    sput p2, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/port_filter$access_flags;)V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigName:Ljava/lang/String;

    .line 100
    iget p1, p2, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 101
    sput p1, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/port_filter$access_flags;
    .locals 3

    .line 79
    sget-object v0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValues:[Lorg/libtorrent4j/swig/port_filter$access_flags;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 81
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValues:[Lorg/libtorrent4j/swig/port_filter$access_flags;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 82
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 84
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/port_filter$access_flags;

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

    .line 71
    iget v0, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/libtorrent4j/swig/port_filter$access_flags;->swigName:Ljava/lang/String;

    return-object v0
.end method
