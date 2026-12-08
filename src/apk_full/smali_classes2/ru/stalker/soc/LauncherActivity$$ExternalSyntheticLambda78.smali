.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/soc/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-object p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;->f$1:Lru/stalker/soc/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;->f$1:Lru/stalker/soc/ShopApi$Reply;

    invoke-virtual {v0, v1}, Lru/stalker/soc/LauncherActivity;->lambda$googleUnlink$48$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
