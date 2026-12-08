.class Lru/stalker/hub/P2p$4;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "P2p.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/P2p;->registerNetwork()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1178
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 0

    const/4 p1, 0x0

    .line 1179
    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$sfputappliedKey(Ljava/lang/String;)V

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 0

    const/4 p1, 0x0

    .line 1180
    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$sfputappliedKey(Ljava/lang/String;)V

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    return-void
.end method
