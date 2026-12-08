.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Lru/stalker/cop/SocialViews$Plate;

.field public final synthetic f$2:Lru/stalker/cop/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialViews$Plate;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;->f$2:Lru/stalker/cop/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda137;->f$2:Lru/stalker/cop/ShopApi$Reply;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/SocialPage;->lambda$photoUpload$117$ru-stalker-cop-SocialPage(Lru/stalker/cop/SocialViews$Plate;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
