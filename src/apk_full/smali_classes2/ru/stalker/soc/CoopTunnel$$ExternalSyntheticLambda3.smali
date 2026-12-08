.class public final synthetic Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/CoopTunnel;

.field public final synthetic f$1:Ljava/net/Socket;

.field public final synthetic f$2:Ljava/lang/Object;

.field public final synthetic f$3:[Z

.field public final synthetic f$4:Ljava/io/ByteArrayOutputStream;

.field public final synthetic f$5:[J

.field public final synthetic f$6:Lru/stalker/soc/CoopTunnel$Ring;

.field public final synthetic f$7:[Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/CoopTunnel;Ljava/net/Socket;Ljava/lang/Object;[ZLjava/io/ByteArrayOutputStream;[JLru/stalker/soc/CoopTunnel$Ring;[Ljava/net/Socket;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$0:Lru/stalker/soc/CoopTunnel;

    iput-object p2, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$1:Ljava/net/Socket;

    iput-object p3, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    iput-object p4, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$3:[Z

    iput-object p5, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$4:Ljava/io/ByteArrayOutputStream;

    iput-object p6, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$5:[J

    iput-object p7, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$6:Lru/stalker/soc/CoopTunnel$Ring;

    iput-object p8, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$7:[Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$0:Lru/stalker/soc/CoopTunnel;

    iget-object v1, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$1:Ljava/net/Socket;

    iget-object v2, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    iget-object v3, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$3:[Z

    iget-object v4, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$4:Ljava/io/ByteArrayOutputStream;

    iget-object v5, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$5:[J

    iget-object v6, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$6:Lru/stalker/soc/CoopTunnel$Ring;

    iget-object v7, p0, Lru/stalker/soc/CoopTunnel$$ExternalSyntheticLambda3;->f$7:[Ljava/net/Socket;

    invoke-virtual/range {v0 .. v7}, Lru/stalker/soc/CoopTunnel;->lambda$serveEngine$3$ru-stalker-soc-CoopTunnel(Ljava/net/Socket;Ljava/lang/Object;[ZLjava/io/ByteArrayOutputStream;[JLru/stalker/soc/CoopTunnel$Ring;[Ljava/net/Socket;)V

    return-void
.end method
