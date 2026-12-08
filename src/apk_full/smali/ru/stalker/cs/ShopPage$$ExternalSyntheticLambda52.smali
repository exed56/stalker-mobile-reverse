.class public final synthetic Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/ShopPage;

.field public final synthetic f$1:Lru/stalker/cs/ShopPage$Item;

.field public final synthetic f$2:[I

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/ShopPage;Lru/stalker/cs/ShopPage$Item;[ILandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$0:Lru/stalker/cs/ShopPage;

    iput-object p2, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$1:Lru/stalker/cs/ShopPage$Item;

    iput-object p3, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$2:[I

    iput-object p4, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$0:Lru/stalker/cs/ShopPage;

    iget-object v1, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$1:Lru/stalker/cs/ShopPage$Item;

    iget-object v2, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$2:[I

    iget-object v3, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda52;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cs/ShopPage;->lambda$openOfferDetail$34$ru-stalker-cs-ShopPage(Lru/stalker/cs/ShopPage$Item;[ILandroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
