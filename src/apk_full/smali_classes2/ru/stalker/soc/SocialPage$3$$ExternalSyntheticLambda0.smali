.class public final synthetic Lru/stalker/soc/SocialPage$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage$3;

.field public final synthetic f$1:Lru/stalker/soc/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage$3;Lru/stalker/soc/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$3$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/SocialPage$3;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$3$$ExternalSyntheticLambda0;->f$1:Lru/stalker/soc/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$3$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/SocialPage$3;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$3$$ExternalSyntheticLambda0;->f$1:Lru/stalker/soc/ShopApi$Reply;

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocialPage$3;->lambda$run$0$ru-stalker-soc-SocialPage$3(Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
