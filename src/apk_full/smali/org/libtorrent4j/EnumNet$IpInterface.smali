.class public final Lorg/libtorrent4j/EnumNet$IpInterface;
.super Ljava/lang/Object;
.source "EnumNet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/EnumNet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IpInterface"
.end annotation


# instance fields
.field private final description:Ljava/lang/String;

.field private final friendlyName:Ljava/lang/String;

.field private final interfaceAddress:Lorg/libtorrent4j/Address;

.field private final name:Ljava/lang/String;

.field private final netmask:Lorg/libtorrent4j/Address;

.field private final preferred:Z


# direct methods
.method constructor <init>(Lorg/libtorrent4j/swig/ip_interface;)V
    .locals 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Lorg/libtorrent4j/Address;

    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_interface;->getInterface_address()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->interfaceAddress:Lorg/libtorrent4j/Address;

    .line 76
    new-instance v0, Lorg/libtorrent4j/Address;

    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_interface;->getNetmask()Lorg/libtorrent4j/swig/address;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/libtorrent4j/Address;-><init>(Lorg/libtorrent4j/swig/address;)V

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->netmask:Lorg/libtorrent4j/Address;

    .line 77
    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_interface;->getName()Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Vectors;->byte_vector2ascii(Lorg/libtorrent4j/swig/byte_vector;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->name:Ljava/lang/String;

    .line 78
    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_interface;->getFriendly_name()Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Vectors;->byte_vector2ascii(Lorg/libtorrent4j/swig/byte_vector;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->friendlyName:Ljava/lang/String;

    .line 79
    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_interface;->getDescription()Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v0

    invoke-static {v0}, Lorg/libtorrent4j/Vectors;->byte_vector2ascii(Lorg/libtorrent4j/swig/byte_vector;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->description:Ljava/lang/String;

    .line 80
    invoke-virtual {p1}, Lorg/libtorrent4j/swig/ip_interface;->getPreferred()Z

    move-result p1

    iput-boolean p1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->preferred:Z

    return-void
.end method


# virtual methods
.method public description()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->description:Ljava/lang/String;

    return-object v0
.end method

.method public friendlyName()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->friendlyName:Ljava/lang/String;

    return-object v0
.end method

.method public interfaceAddress()Lorg/libtorrent4j/Address;
    .locals 1

    .line 84
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->interfaceAddress:Lorg/libtorrent4j/Address;

    return-object v0
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->name:Ljava/lang/String;

    return-object v0
.end method

.method public netmask()Lorg/libtorrent4j/Address;
    .locals 1

    .line 88
    iget-object v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->netmask:Lorg/libtorrent4j/Address;

    return-object v0
.end method

.method public preferred()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->preferred:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "address: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->interfaceAddress:Lorg/libtorrent4j/Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 123
    const-string v1, ", netmask: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->netmask:Lorg/libtorrent4j/Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 124
    const-string v1, ", name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    const-string v1, ", friendlyName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->friendlyName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    const-string v1, ", description: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    const-string v1, ", preferred: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->preferred:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toSwig()Lorg/libtorrent4j/swig/ip_interface;
    .locals 2

    .line 108
    new-instance v0, Lorg/libtorrent4j/swig/ip_interface;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/ip_interface;-><init>()V

    .line 109
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->interfaceAddress:Lorg/libtorrent4j/Address;

    invoke-virtual {v1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/address;

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_interface;->setInterface_address(Lorg/libtorrent4j/swig/address;)V

    .line 110
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->netmask:Lorg/libtorrent4j/Address;

    invoke-virtual {v1}, Lorg/libtorrent4j/Address;->swig()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/libtorrent4j/swig/address;

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_interface;->setNetmask(Lorg/libtorrent4j/swig/address;)V

    .line 111
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->name:Ljava/lang/String;

    invoke-static {v1}, Lorg/libtorrent4j/Vectors;->ascii2byte_vector(Ljava/lang/String;)Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_interface;->setName(Lorg/libtorrent4j/swig/byte_vector;)V

    .line 112
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->friendlyName:Ljava/lang/String;

    invoke-static {v1}, Lorg/libtorrent4j/Vectors;->ascii2byte_vector(Ljava/lang/String;)Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_interface;->setFriendly_name(Lorg/libtorrent4j/swig/byte_vector;)V

    .line 113
    iget-object v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->description:Ljava/lang/String;

    invoke-static {v1}, Lorg/libtorrent4j/Vectors;->ascii2byte_vector(Ljava/lang/String;)Lorg/libtorrent4j/swig/byte_vector;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_interface;->setDescription(Lorg/libtorrent4j/swig/byte_vector;)V

    .line 114
    iget-boolean v1, p0, Lorg/libtorrent4j/EnumNet$IpInterface;->preferred:Z

    invoke-virtual {v0, v1}, Lorg/libtorrent4j/swig/ip_interface;->setPreferred(Z)V

    return-object v0
.end method
