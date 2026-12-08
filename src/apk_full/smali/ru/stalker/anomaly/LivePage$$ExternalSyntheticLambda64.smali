.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:[Landroid/widget/TextView;

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage;[Z[Landroid/widget/TextView;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$0:Lru/stalker/anomaly/LivePage;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$1:[Z

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$2:[Landroid/widget/TextView;

    iput p4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$3:I

    iput p5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$4:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$0:Lru/stalker/anomaly/LivePage;

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$1:[Z

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$2:[Landroid/widget/TextView;

    iget v3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$3:I

    iget v4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda64;->f$4:I

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/LivePage;->lambda$rateDialog$67$ru-stalker-anomaly-LivePage([Z[Landroid/widget/TextView;IILandroid/view/View;)V

    return-void
.end method
