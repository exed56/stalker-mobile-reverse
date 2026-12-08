.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Lru/stalker/ts/SocialViews$Plate;

.field public final synthetic f$2:Lru/stalker/ts/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Lru/stalker/ts/SocialViews$Plate;Lru/stalker/ts/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;->f$1:Lru/stalker/ts/SocialViews$Plate;

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;->f$2:Lru/stalker/ts/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;->f$1:Lru/stalker/ts/SocialViews$Plate;

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda19;->f$2:Lru/stalker/ts/ShopApi$Reply;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/SocialPage;->lambda$photoUpload$117$ru-stalker-ts-SocialPage(Lru/stalker/ts/SocialViews$Plate;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
