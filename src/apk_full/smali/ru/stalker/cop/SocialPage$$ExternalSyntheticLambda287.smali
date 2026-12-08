.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Lru/stalker/cop/SocialViews$Plate;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialViews$Plate;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda287;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cop/SocialPage;->lambda$sendGift$334$ru-stalker-cop-SocialPage(Lru/stalker/cop/SocialViews$Plate;Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
