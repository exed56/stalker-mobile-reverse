.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Lorg/json/JSONObject;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda13;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/soc/SocialPage;->lambda$photoView$106$ru-stalker-soc-SocialPage(Lorg/json/JSONObject;Landroid/widget/TextView;Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
