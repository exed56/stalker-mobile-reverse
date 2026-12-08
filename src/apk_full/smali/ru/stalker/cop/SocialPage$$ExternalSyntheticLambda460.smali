.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:[Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;[Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$1:[Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$1:[Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda460;->f$3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cop/SocialPage;->lambda$renderFriends$348$ru-stalker-cop-SocialPage([Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/util/List;I)V

    return-void
.end method
