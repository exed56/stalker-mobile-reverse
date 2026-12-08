.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Ljava/util/Set;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$1:Ljava/util/Set;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$4:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$1:Ljava/util/Set;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda74;->f$4:Ljava/util/List;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/soc/SocialPage;->lambda$loadSuggest$352$ru-stalker-soc-SocialPage(Ljava/util/Set;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/util/List;Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
