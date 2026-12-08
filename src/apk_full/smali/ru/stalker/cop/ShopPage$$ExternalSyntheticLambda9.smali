.class public final synthetic Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lru/stalker/cop/ShopPage$Item;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lru/stalker/cop/ShopApi$Reply;

.field public final synthetic f$5:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopPage;Landroid/widget/TextView;Lru/stalker/cop/ShopPage$Item;ILru/stalker/cop/ShopApi$Reply;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$0:Lru/stalker/cop/ShopPage;

    iput-object p2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$2:Lru/stalker/cop/ShopPage$Item;

    iput p4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$3:I

    iput-object p5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$4:Lru/stalker/cop/ShopApi$Reply;

    iput-wide p6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$5:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$0:Lru/stalker/cop/ShopPage;

    iget-object v1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$2:Lru/stalker/cop/ShopPage$Item;

    iget v3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$3:I

    iget-object v4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$4:Lru/stalker/cop/ShopApi$Reply;

    iget-wide v5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda9;->f$5:J

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/ShopPage;->lambda$buy$43$ru-stalker-cop-ShopPage(Landroid/widget/TextView;Lru/stalker/cop/ShopPage$Item;ILru/stalker/cop/ShopApi$Reply;J)V

    return-void
.end method
