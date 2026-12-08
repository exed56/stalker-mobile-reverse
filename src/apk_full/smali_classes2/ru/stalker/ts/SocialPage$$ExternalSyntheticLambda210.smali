.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lru/stalker/ts/SocialViews$ContractCard;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Lorg/json/JSONObject;Lru/stalker/ts/SocialViews$ContractCard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;->f$2:Lru/stalker/ts/SocialViews$ContractCard;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda210;->f$2:Lru/stalker/ts/SocialViews$ContractCard;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ts/SocialPage;->lambda$contractCard$306$ru-stalker-ts-SocialPage(Lorg/json/JSONObject;Lru/stalker/ts/SocialViews$ContractCard;Landroid/view/View;)V

    return-void
.end method
