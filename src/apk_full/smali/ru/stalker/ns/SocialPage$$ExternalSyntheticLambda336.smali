.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Landroid/widget/EditText;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;->f$0:Lru/stalker/ns/SocialPage;

    iput-object p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;->f$0:Lru/stalker/ns/SocialPage;

    iget-object v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda336;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SocialPage;->lambda$renderFriends$345$ru-stalker-ns-SocialPage(Landroid/widget/EditText;Lorg/json/JSONObject;)V

    return-void
.end method
