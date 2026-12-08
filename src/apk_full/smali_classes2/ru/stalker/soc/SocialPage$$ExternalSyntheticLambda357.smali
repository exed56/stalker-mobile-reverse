.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$1:Ljava/lang/String;

    iput p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$2:I

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$3:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$1:Ljava/lang/String;

    iget v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$2:I

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda357;->f$3:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/soc/SocialPage;->lambda$addClanBase$89$ru-stalker-soc-SocialPage(Ljava/lang/String;ILorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
