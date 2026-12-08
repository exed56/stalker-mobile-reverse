.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Lru/stalker/soc/SocialViews$Plate;

.field public final synthetic f$2:Lru/stalker/soc/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Lru/stalker/soc/SocialViews$Plate;Lru/stalker/soc/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;->f$1:Lru/stalker/soc/SocialViews$Plate;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;->f$2:Lru/stalker/soc/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;->f$1:Lru/stalker/soc/SocialViews$Plate;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda319;->f$2:Lru/stalker/soc/ShopApi$Reply;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/SocialPage;->lambda$photoUpload$117$ru-stalker-soc-SocialPage(Lru/stalker/soc/SocialViews$Plate;Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
