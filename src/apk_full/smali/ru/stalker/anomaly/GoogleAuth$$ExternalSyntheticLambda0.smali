.class public final synthetic Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopApi$Reply;

.field public final synthetic f$1:Lru/stalker/anomaly/GoogleAuth$Done;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ShopApi$Reply;

    iput-object p2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;->f$1:Lru/stalker/anomaly/GoogleAuth$Done;

    iput-object p3, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ShopApi$Reply;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;->f$1:Lru/stalker/anomaly/GoogleAuth$Done;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/GoogleAuth;->lambda$start$0(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;)V

    return-void
.end method
