.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lru/stalker/cs/SocialPage$Reply;

.field public final synthetic f$3:Lru/stalker/cs/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;ILru/stalker/cs/SocialPage$Reply;Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$0:Lru/stalker/cs/SocialPage;

    iput p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$1:I

    iput-object p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$2:Lru/stalker/cs/SocialPage$Reply;

    iput-object p4, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$3:Lru/stalker/cs/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$0:Lru/stalker/cs/SocialPage;

    iget v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$1:I

    iget-object v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$2:Lru/stalker/cs/SocialPage$Reply;

    iget-object v3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda265;->f$3:Lru/stalker/cs/ShopApi$Reply;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cs/SocialPage;->lambda$call$4$ru-stalker-cs-SocialPage(ILru/stalker/cs/SocialPage$Reply;Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
