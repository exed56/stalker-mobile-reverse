.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Lru/stalker/cop/SocialViews$Plate;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialViews$Plate;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda506;->f$2:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cop/SocialPage;->lambda$sendChat$408$ru-stalker-cop-SocialPage(Lru/stalker/cop/SocialViews$Plate;Landroid/widget/EditText;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
