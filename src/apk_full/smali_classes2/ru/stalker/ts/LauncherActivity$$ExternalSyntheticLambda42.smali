.class public final synthetic Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/ts/ShopPacks$Pack;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LauncherActivity;Lru/stalker/ts/ShopPacks$Pack;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ts/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda42;->f$1:Lru/stalker/ts/ShopPacks$Pack;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda42;->f$0:Lru/stalker/ts/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda42;->f$1:Lru/stalker/ts/ShopPacks$Pack;

    invoke-virtual {v0, v1}, Lru/stalker/ts/LauncherActivity;->lambda$shopPacksBeforeStart$57$ru-stalker-ts-LauncherActivity(Lru/stalker/ts/ShopPacks$Pack;)V

    return-void
.end method
