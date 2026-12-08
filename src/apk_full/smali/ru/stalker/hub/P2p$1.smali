.class Lru/stalker/hub/P2p$1;
.super Ljava/lang/Object;
.source "P2p.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/P2p;->init(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onActivityStarted$0()V
    .locals 0

    .line 287
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$smonForeground()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 2

    .line 287
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetvisible()I

    move-result p1

    add-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Lru/stalker/hub/P2p;->-$$Nest$sfputvisible(I)V

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lru/stalker/hub/P2p;->-$$Nest$sfputhiddenSince(J)V

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetworker()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lru/stalker/hub/P2p$1$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lru/stalker/hub/P2p$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 2

    .line 290
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetvisible()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->-$$Nest$sfputvisible(I)V

    .line 291
    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetvisible()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/hub/P2p;->-$$Nest$sfputhiddenSince(J)V

    invoke-static {}, Lru/stalker/hub/P2p;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/P2p;->poke(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
