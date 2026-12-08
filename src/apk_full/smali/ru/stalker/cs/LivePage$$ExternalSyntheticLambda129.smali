.class public final synthetic Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LivePage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LivePage;ILjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;->f$0:Lru/stalker/cs/LivePage;

    iput p2, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;->f$1:I

    iput-object p3, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;->f$0:Lru/stalker/cs/LivePage;

    iget v1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;->f$1:I

    iget-object v2, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda129;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cs/LivePage;->lambda$priceRow$56$ru-stalker-cs-LivePage(ILjava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
