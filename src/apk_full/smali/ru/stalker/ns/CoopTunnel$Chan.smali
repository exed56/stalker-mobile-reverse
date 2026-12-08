.class final Lru/stalker/ns/CoopTunnel$Chan;
.super Ljava/lang/Object;
.source "CoopTunnel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/CoopTunnel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Chan"
.end annotation


# instance fields
.field recv:J

.field final ring:Lru/stalker/ns/CoopTunnel$Ring;

.field sent:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Lru/stalker/ns/CoopTunnel$Ring;

    const/high16 v1, 0x180000

    invoke-direct {v0, v1}, Lru/stalker/ns/CoopTunnel$Ring;-><init>(I)V

    iput-object v0, p0, Lru/stalker/ns/CoopTunnel$Chan;->ring:Lru/stalker/ns/CoopTunnel$Ring;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/ns/CoopTunnel-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ns/CoopTunnel$Chan;-><init>()V

    return-void
.end method
