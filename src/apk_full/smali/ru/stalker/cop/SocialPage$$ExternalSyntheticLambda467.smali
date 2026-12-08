.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lru/stalker/cop/SocialPage$Reply;

.field public final synthetic f$3:Lru/stalker/cop/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;ILru/stalker/cop/SocialPage$Reply;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$0:Lru/stalker/cop/SocialPage;

    iput p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$1:I

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$2:Lru/stalker/cop/SocialPage$Reply;

    iput-object p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$3:Lru/stalker/cop/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$0:Lru/stalker/cop/SocialPage;

    iget v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$1:I

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$2:Lru/stalker/cop/SocialPage$Reply;

    iget-object v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda467;->f$3:Lru/stalker/cop/ShopApi$Reply;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/SocialPage;->lambda$call$4$ru-stalker-cop-SocialPage(ILru/stalker/cop/SocialPage$Reply;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
