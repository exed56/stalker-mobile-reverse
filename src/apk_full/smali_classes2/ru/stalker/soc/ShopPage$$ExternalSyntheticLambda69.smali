.class public final synthetic Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ShopPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lru/stalker/soc/ShopPage$Item;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lru/stalker/soc/ShopApi$Reply;

.field public final synthetic f$5:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ShopPage;Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;ILru/stalker/soc/ShopApi$Reply;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$0:Lru/stalker/soc/ShopPage;

    iput-object p2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$2:Lru/stalker/soc/ShopPage$Item;

    iput p4, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$3:I

    iput-object p5, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$4:Lru/stalker/soc/ShopApi$Reply;

    iput-wide p6, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$5:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$0:Lru/stalker/soc/ShopPage;

    iget-object v1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$2:Lru/stalker/soc/ShopPage$Item;

    iget v3, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$3:I

    iget-object v4, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$4:Lru/stalker/soc/ShopApi$Reply;

    iget-wide v5, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;->f$5:J

    invoke-virtual/range {v0 .. v6}, Lru/stalker/soc/ShopPage;->lambda$buy$44$ru-stalker-soc-ShopPage(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;ILru/stalker/soc/ShopApi$Reply;J)V

    return-void
.end method
