.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/ns/ShopApi$Reply;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;Lru/stalker/ns/ShopApi$Reply;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ns/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ns/ShopApi$Reply;

    iput-object p3, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ns/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ns/ShopApi$Reply;

    iget-object v2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda15;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/LauncherActivity;->lambda$refreshGoogle$37$ru-stalker-ns-LauncherActivity(Lru/stalker/ns/ShopApi$Reply;Ljava/lang/Runnable;)V

    return-void
.end method
