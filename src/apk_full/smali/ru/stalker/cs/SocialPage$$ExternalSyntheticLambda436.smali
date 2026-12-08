.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;->f$1:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;->f$1:Lorg/json/JSONObject;

    iget-boolean v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda436;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cs/SocialPage;->lambda$chatMenu$416$ru-stalker-cs-SocialPage(Lorg/json/JSONObject;ZLandroid/view/View;)V

    return-void
.end method
