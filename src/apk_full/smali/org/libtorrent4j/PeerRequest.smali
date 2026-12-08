.class public final Lorg/libtorrent4j/PeerRequest;
.super Ljava/lang/Object;
.source "PeerRequest.java"


# instance fields
.field private final r:Lorg/libtorrent4j/swig/peer_request;


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/peer_request;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lorg/libtorrent4j/PeerRequest;->r:Lorg/libtorrent4j/swig/peer_request;

    return-void
.end method


# virtual methods
.method public length()I
    .locals 1

    .line 52
    iget-object v0, p0, Lorg/libtorrent4j/PeerRequest;->r:Lorg/libtorrent4j/swig/peer_request;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/peer_request;->getLength()I

    move-result v0

    return v0
.end method

.method public piece()I
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/libtorrent4j/PeerRequest;->r:Lorg/libtorrent4j/swig/peer_request;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/peer_request;->getPiece()I

    move-result v0

    return v0
.end method

.method public start()I
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/libtorrent4j/PeerRequest;->r:Lorg/libtorrent4j/swig/peer_request;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/peer_request;->getStart()I

    move-result v0

    return v0
.end method

.method public swig()Lorg/libtorrent4j/swig/peer_request;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/libtorrent4j/PeerRequest;->r:Lorg/libtorrent4j/swig/peer_request;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PeerRequest(piece: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/libtorrent4j/PeerRequest;->piece()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", start: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/libtorrent4j/PeerRequest;->start()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/libtorrent4j/PeerRequest;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
