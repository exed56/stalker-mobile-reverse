.class public final synthetic Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/CoopTunnel;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/io/ByteArrayOutputStream;

.field public final synthetic f$3:Lru/stalker/ns/CoopTunnel$Chan;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/CoopTunnel;ILjava/io/ByteArrayOutputStream;Lru/stalker/ns/CoopTunnel$Chan;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$0:Lru/stalker/ns/CoopTunnel;

    iput p2, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$2:Ljava/io/ByteArrayOutputStream;

    iput-object p4, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$3:Lru/stalker/ns/CoopTunnel$Chan;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$0:Lru/stalker/ns/CoopTunnel;

    iget v1, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$1:I

    iget-object v2, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$2:Ljava/io/ByteArrayOutputStream;

    iget-object v3, p0, Lru/stalker/ns/CoopTunnel$$ExternalSyntheticLambda3;->f$3:Lru/stalker/ns/CoopTunnel$Chan;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ns/CoopTunnel;->lambda$openChannel$2$ru-stalker-ns-CoopTunnel(ILjava/io/ByteArrayOutputStream;Lru/stalker/ns/CoopTunnel$Chan;)V

    return-void
.end method
