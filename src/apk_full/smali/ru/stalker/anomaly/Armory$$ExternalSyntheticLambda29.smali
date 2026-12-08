.class public final synthetic Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/Armory;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/Armory;Landroid/widget/TextView;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;->f$0:Lru/stalker/anomaly/Armory;

    iput-object p2, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;->f$0:Lru/stalker/anomaly/Armory;

    iget-object v1, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda29;->f$2:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/Armory;->lambda$addDailyCard$40$ru-stalker-anomaly-Armory(Landroid/widget/TextView;Ljava/util/function/Consumer;Landroid/view/View;)V

    return-void
.end method
