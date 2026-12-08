.class public final synthetic Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage$4;

.field public final synthetic f$1:Lru/stalker/soc/ShopApi$Reply;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage$4;Lru/stalker/soc/ShopApi$Reply;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/SocialPage$4;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;->f$1:Lru/stalker/soc/ShopApi$Reply;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/SocialPage$4;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;->f$1:Lru/stalker/soc/ShopApi$Reply;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$4$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/SocialPage$4;->lambda$run$0$ru-stalker-soc-SocialPage$4(Lru/stalker/soc/ShopApi$Reply;Ljava/lang/String;)V

    return-void
.end method
