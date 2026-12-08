.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/util/Set;

.field public final synthetic f$4:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Lorg/json/JSONObject;ZLjava/util/Set;Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$1:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$2:Z

    iput-object p4, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$3:Ljava/util/Set;

    iput-object p5, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$4:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$1:Lorg/json/JSONObject;

    iget-boolean v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$2:Z

    iget-object v3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$3:Ljava/util/Set;

    iget-object v4, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda411;->f$4:Ljava/util/Set;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/cs/SocialPage;->lambda$renderSeason$130$ru-stalker-cs-SocialPage(Lorg/json/JSONObject;ZLjava/util/Set;Ljava/util/Set;Landroid/view/View;)V

    return-void
.end method
