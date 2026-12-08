.class final Lru/stalker/soc/CoopTunnel$DeniedException;
.super Ljava/io/IOException;
.source "CoopTunnel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/CoopTunnel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DeniedException"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    .line 888
    const-string v0, "DENIED"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
