.class public final synthetic Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/cs/ShopPacks$Pack;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/ShopPacks$Pack;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cs/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;->f$1:Lru/stalker/cs/ShopPacks$Pack;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cs/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda10;->f$1:Lru/stalker/cs/ShopPacks$Pack;

    invoke-virtual {v0, v1}, Lru/stalker/cs/LauncherActivity;->lambda$shopPacksBeforeStart$54$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/ShopPacks$Pack;)V

    return-void
.end method
