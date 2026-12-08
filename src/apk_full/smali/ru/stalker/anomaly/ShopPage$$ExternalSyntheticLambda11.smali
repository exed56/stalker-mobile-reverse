.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Lru/stalker/anomaly/ShopPage$Item;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;[ILru/stalker/anomaly/ShopPage$Item;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$1:[I

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$2:Lru/stalker/anomaly/ShopPage$Item;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$1:[I

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$2:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda11;->f$4:Landroid/widget/TextView;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopPage;->lambda$openOfferDetail$34$ru-stalker-anomaly-ShopPage([ILru/stalker/anomaly/ShopPage$Item;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
