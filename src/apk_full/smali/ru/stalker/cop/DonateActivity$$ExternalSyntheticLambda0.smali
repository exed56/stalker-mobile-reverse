.class public final synthetic Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/DonateActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/DonateActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cop/DonateActivity;

    iput p2, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cop/DonateActivity;

    iget v1, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/cop/DonateActivity;->lambda$buildAmounts$16$ru-stalker-cop-DonateActivity(ILandroid/view/View;)V

    return-void
.end method
