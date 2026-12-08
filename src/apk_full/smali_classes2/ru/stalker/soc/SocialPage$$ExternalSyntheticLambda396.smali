.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda396;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/soc/SocialPage;->lambda$clanAction$451$ru-stalker-soc-SocialPage(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
