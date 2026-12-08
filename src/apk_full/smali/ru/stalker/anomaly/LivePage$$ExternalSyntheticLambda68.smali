.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/ScrollView;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$0:Lru/stalker/anomaly/LivePage;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$2:Landroid/widget/ScrollView;

    iput p4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$0:Lru/stalker/anomaly/LivePage;

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$2:Landroid/widget/ScrollView;

    iget v3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda68;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/LivePage;->lambda$buildHire$52$ru-stalker-anomaly-LivePage(Landroid/widget/LinearLayout;Landroid/widget/ScrollView;I)V

    return-void
.end method
