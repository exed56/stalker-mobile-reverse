.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/anomaly/ShopPacks$Pack;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopPacks$Pack;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;->f$1:Lru/stalker/anomaly/ShopPacks$Pack;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;->f$1:Lru/stalker/anomaly/ShopPacks$Pack;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LauncherActivity;->lambda$shopPacksBeforeStart$65$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ShopPacks$Pack;)V

    return-void
.end method
