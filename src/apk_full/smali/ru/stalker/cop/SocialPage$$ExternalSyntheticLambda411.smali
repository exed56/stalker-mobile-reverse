.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lorg/json/JSONObject;ZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$1:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$2:Z

    iput-boolean p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$3:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$1:Lorg/json/JSONObject;

    iget-boolean v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$2:Z

    iget-boolean v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda411;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cop/SocialPage;->lambda$chatBubble$413$ru-stalker-cop-SocialPage(Lorg/json/JSONObject;ZZLandroid/view/View;)V

    return-void
.end method
