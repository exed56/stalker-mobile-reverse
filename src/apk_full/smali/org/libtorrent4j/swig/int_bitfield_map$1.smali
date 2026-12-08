.class Lorg/libtorrent4j/swig/int_bitfield_map$1;
.super Ljava/lang/Object;
.source "int_bitfield_map.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/libtorrent4j/swig/int_bitfield_map;->entrySet()Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/Integer;",
        "Lorg/libtorrent4j/swig/bitfield;",
        ">;"
    }
.end annotation


# instance fields
.field private iterator:Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

.field final synthetic this$0:Lorg/libtorrent4j/swig/int_bitfield_map;


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/int_bitfield_map;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lorg/libtorrent4j/swig/int_bitfield_map$1;->this$0:Lorg/libtorrent4j/swig/int_bitfield_map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$400(Lorg/libtorrent4j/swig/int_bitfield_map$1;Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Ljava/util/Map$Entry;
    .locals 0

    .line 111
    invoke-direct {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map$1;->init(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private init(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Ljava/util/Map$Entry;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lorg/libtorrent4j/swig/bitfield;",
            ">;"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lorg/libtorrent4j/swig/int_bitfield_map$1;->iterator:Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    return-object p0
.end method


# virtual methods
.method public getKey()Ljava/lang/Integer;
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map$1;->iterator:Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    invoke-static {v0}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$300(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKey()Ljava/lang/Object;
    .locals 1

    .line 111
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/int_bitfield_map$1;->getKey()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 1

    .line 111
    invoke-virtual {p0}, Lorg/libtorrent4j/swig/int_bitfield_map$1;->getValue()Lorg/libtorrent4j/swig/bitfield;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Lorg/libtorrent4j/swig/bitfield;
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map$1;->iterator:Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    invoke-static {v0}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$100(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 111
    check-cast p1, Lorg/libtorrent4j/swig/bitfield;

    invoke-virtual {p0, p1}, Lorg/libtorrent4j/swig/int_bitfield_map$1;->setValue(Lorg/libtorrent4j/swig/bitfield;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object p1

    return-object p1
.end method

.method public setValue(Lorg/libtorrent4j/swig/bitfield;)Lorg/libtorrent4j/swig/bitfield;
    .locals 2

    .line 128
    iget-object v0, p0, Lorg/libtorrent4j/swig/int_bitfield_map$1;->iterator:Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    invoke-static {v0}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$100(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;)Lorg/libtorrent4j/swig/bitfield;

    move-result-object v0

    .line 129
    iget-object v1, p0, Lorg/libtorrent4j/swig/int_bitfield_map$1;->iterator:Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;

    invoke-static {v1, p1}, Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;->access$200(Lorg/libtorrent4j/swig/int_bitfield_map$Iterator;Lorg/libtorrent4j/swig/bitfield;)V

    return-object v0
.end method
