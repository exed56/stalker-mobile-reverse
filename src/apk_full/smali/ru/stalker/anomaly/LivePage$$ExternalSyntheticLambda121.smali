.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[Lorg/json/JSONObject;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>([Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;->f$0:[Lorg/json/JSONObject;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;->f$0:[Lorg/json/JSONObject;

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda121;->f$2:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/anomaly/LivePage;->lambda$bountyDialog$44([Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
