.class public final synthetic Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity$12;

.field public final synthetic f$1:Lru/stalker/anomaly/ShopPacks$Pack;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity$12;Lru/stalker/anomaly/ShopPacks$Pack;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/LauncherActivity$12;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;->f$1:Lru/stalker/anomaly/ShopPacks$Pack;

    iput p3, p0, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/LauncherActivity$12;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;->f$1:Lru/stalker/anomaly/ShopPacks$Pack;

    iget v2, p0, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/LauncherActivity$12;->lambda$onProgress$0$ru-stalker-anomaly-LauncherActivity$12(Lru/stalker/anomaly/ShopPacks$Pack;I)V

    return-void
.end method
