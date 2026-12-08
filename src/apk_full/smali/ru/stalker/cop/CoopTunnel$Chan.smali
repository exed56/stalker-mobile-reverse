.class final Lru/stalker/cop/CoopTunnel$Chan;
.super Ljava/lang/Object;
.source "CoopTunnel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/CoopTunnel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Chan"
.end annotation


# instance fields
.field recv:J

.field final ring:Lru/stalker/cop/CoopTunnel$Ring;

.field sent:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Lru/stalker/cop/CoopTunnel$Ring;

    const/high16 v1, 0x180000

    invoke-direct {v0, v1}, Lru/stalker/cop/CoopTunnel$Ring;-><init>(I)V

    iput-object v0, p0, Lru/stalker/cop/CoopTunnel$Chan;->ring:Lru/stalker/cop/CoopTunnel$Ring;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/cop/CoopTunnel-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/CoopTunnel$Chan;-><init>()V

    return-void
.end method
