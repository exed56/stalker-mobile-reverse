.class public final synthetic Lru/stalker/ns/DonateActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/DonateActivity;

.field public final synthetic f$1:Lru/stalker/ns/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/DonateActivity;Lru/stalker/ns/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/DonateActivity$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ns/DonateActivity;

    iput-object p2, p0, Lru/stalker/ns/DonateActivity$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ns/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/DonateActivity$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ns/DonateActivity;

    iget-object v1, p0, Lru/stalker/ns/DonateActivity$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ns/ShopApi$Reply;

    invoke-virtual {v0, v1}, Lru/stalker/ns/DonateActivity;->lambda$donate$17$ru-stalker-ns-DonateActivity(Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
