.class public final synthetic Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopApi$Reply;

.field public final synthetic f$1:Lru/stalker/cop/GoogleAuth$Done;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopApi$Reply;Lru/stalker/cop/GoogleAuth$Done;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;->f$0:Lru/stalker/cop/ShopApi$Reply;

    iput-object p2, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;->f$1:Lru/stalker/cop/GoogleAuth$Done;

    iput-object p3, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;->f$0:Lru/stalker/cop/ShopApi$Reply;

    iget-object v1, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;->f$1:Lru/stalker/cop/GoogleAuth$Done;

    iget-object v2, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda6;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lru/stalker/cop/GoogleAuth;->lambda$start$0(Lru/stalker/cop/ShopApi$Reply;Lru/stalker/cop/GoogleAuth$Done;Landroid/app/Activity;)V

    return-void
.end method
