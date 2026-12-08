.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:[Lorg/json/JSONObject;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/widget/EditText;Landroid/widget/LinearLayout;[Lorg/json/JSONObject;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$0:Lru/stalker/anomaly/LivePage;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$3:[Lorg/json/JSONObject;

    iput-object p5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$0:Lru/stalker/anomaly/LivePage;

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$3:[Lorg/json/JSONObject;

    iget-object v4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda122;->f$4:Landroid/widget/TextView;

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-virtual/range {v0 .. v7}, Lru/stalker/anomaly/LivePage;->lambda$bountyDialog$47$ru-stalker-anomaly-LivePage(Landroid/widget/EditText;Landroid/widget/LinearLayout;[Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
