.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage$IntSet;

.field public final synthetic f$1:Lru/stalker/anomaly/LivePage$IntGet;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage$IntSet;Lru/stalker/anomaly/LivePage$IntGet;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;->f$0:Lru/stalker/anomaly/LivePage$IntSet;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;->f$1:Lru/stalker/anomaly/LivePage$IntGet;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;->f$0:Lru/stalker/anomaly/LivePage$IntSet;

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;->f$1:Lru/stalker/anomaly/LivePage$IntGet;

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda150;->f$2:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/anomaly/LivePage;->lambda$miniStepper$88(Lru/stalker/anomaly/LivePage$IntSet;Lru/stalker/anomaly/LivePage$IntGet;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
