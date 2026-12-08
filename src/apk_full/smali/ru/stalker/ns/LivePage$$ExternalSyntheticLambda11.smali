.class public final synthetic Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LivePage;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:[Lorg/json/JSONObject;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LivePage;Landroid/widget/LinearLayout;[Lorg/json/JSONObject;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/ns/LivePage;

    iput-object p2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$2:[Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/ns/LivePage;

    iget-object v1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$2:[Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda11;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ns/LivePage;->lambda$bountyDialog$46$ru-stalker-ns-LivePage(Landroid/widget/LinearLayout;[Lorg/json/JSONObject;Landroid/widget/TextView;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
