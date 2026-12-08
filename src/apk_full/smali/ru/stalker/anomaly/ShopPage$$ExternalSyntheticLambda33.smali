.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Ljava/lang/CharSequence;

.field public final synthetic f$3:Lru/stalker/anomaly/ShopApi$Reply;

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/widget/TextView;Ljava/lang/CharSequence;Lru/stalker/anomaly/ShopApi$Reply;ILjava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$2:Ljava/lang/CharSequence;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$3:Lru/stalker/anomaly/ShopApi$Reply;

    iput p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$4:I

    iput-object p6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$5:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$2:Ljava/lang/CharSequence;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$3:Lru/stalker/anomaly/ShopApi$Reply;

    iget v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$4:I

    iget-object v5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda33;->f$5:Ljava/util/List;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopPage;->lambda$buyBundle$51$ru-stalker-anomaly-ShopPage(Landroid/widget/TextView;Ljava/lang/CharSequence;Lru/stalker/anomaly/ShopApi$Reply;ILjava/util/List;)V

    return-void
.end method
