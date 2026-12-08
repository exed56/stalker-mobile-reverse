.class public final Lorg/libtorrent4j/EnumNet$IpRoute;
.super Ljava/lang/Object;
.source "EnumNet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/EnumNet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IpRoute"
.end annotation


# instance fields
.field private final destination:Lorg/libtorrent4j/Address;

.field private final gateway:Lorg/libtorrent4j/Address;

.field private final mtu:I

.field private final name:Ljava/lang/String;

.field private final netmask:Lorg/libtorrent4j/Address;

.field private final sourceHint:Lorg/libtorrent4j/Address;


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/ip_route;)V
    .locals 2

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    new-instance v0, Lorg/libtorrent4j/Address;

    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_route;->getDestination()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->destination:Lorg/libtorrent4j/Address;

    .line 144
    new-instance v0, Lorg/libtorrent4j/Address;

    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_route;->getNetmask()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->netmask:Lorg/libtorrent4j/Address;

    .line 145
    new-instance v0, Lorg/libtorrent4j/Address;

    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_route;->getGateway()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->gateway:Lorg/libtorrent4j/Address;

    .line 146
    new-instance v0, Lorg/libtorrent4j/Address;

    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_route;->getSource_hint()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->sourceHint:Lorg/libtorrent4j/Address;

    .line 147
    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_route;->getName()Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Vectors;->byte_vector2ascii(Lorg/libtorrent4j/swig/byte_vector;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->name:Ljava/lang/String;

    .line 148
    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_route;->getMtu()I

    move-result p1

    iput p1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->mtu:I

    return-void
.end method


# virtual methods
.method public destination()Lorg/libtorrent4j/Address;
    .locals 1

    .line 152
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->destination:Lorg/libtorrent4j/Address;

    return-object v0
.end method

.method public gateway()Lorg/libtorrent4j/Address;
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->gateway:Lorg/libtorrent4j/Address;

    return-object v0
.end method

.method public mtu()I
    .locals 1

    .line 172
    iget v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->mtu:I

    return v0
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->name:Ljava/lang/String;

    return-object v0
.end method

.method public netmask()Lorg/libtorrent4j/Address;
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->netmask:Lorg/libtorrent4j/Address;

    return-object v0
.end method

.method public sourceHint()Lorg/libtorrent4j/Address;
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->sourceHint:Lorg/libtorrent4j/Address;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "destination: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->destination:Lorg/libtorrent4j/Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 191
    const-string v1, ", netmask: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->netmask:Lorg/libtorrent4j/Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 192
    const-string v1, ", gateway: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->gateway:Lorg/libtorrent4j/Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 193
    const-string v1, ", name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    const-string v1, ", mtu: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->mtu:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 196
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toSwig()Lorg/libtorrent4j/swig/ip_route;
    .locals 2

    .line 176
    new-instance v0, Lorg/libtorrent4j/swig/ip_route;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/ip_route;-><init>()V

    .line 177
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->destination:Lorg/libtorrent4j/Address;

    invoke-virtual {v1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/address;

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_route;->setDestination(Lorg/libtorrent4j/swig/address;)V

    .line 178
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->netmask:Lorg/libtorrent4j/Address;

    invoke-virtual {v1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/address;

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_route;->setNetmask(Lorg/libtorrent4j/swig/address;)V

    .line 179
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->gateway:Lorg/libtorrent4j/Address;

    invoke-virtual {v1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/address;

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_route;->setGateway(Lorg/libtorrent4j/swig/address;)V

    .line 180
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->sourceHint:Lorg/libtorrent4j/Address;

    invoke-virtual {v1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/address;

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_route;->setSource_hint(Lorg/libtorrent4j/swig/address;)V

    .line 181
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->name:Ljava/lang/String;

    invoke-static {v1}, Lorg/libtorrent4j/Vectors;->ascii2byte_vector(Ljava/lang/String;)Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_route;->setName(Lorg/libtorrent4j/swig/byte_vector;)V

    .line 182
    iget v1, p0, Lorg/libtorrent4j/EnumNet$IpRoute;->mtu:I

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_route;->setMtu(I)V

    return-object v0
.end method
