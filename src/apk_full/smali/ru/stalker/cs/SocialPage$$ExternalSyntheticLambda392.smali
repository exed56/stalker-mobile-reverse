.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lru/stalker/cs/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Lorg/json/JSONObject;Lru/stalker/cs/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;->f$2:Lru/stalker/cs/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda392;->f$2:Lru/stalker/cs/SocialViews$Plate;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/SocialPage;->lambda$tgStart$28$ru-stalker-cs-SocialPage(Lorg/json/JSONObject;Lru/stalker/cs/SocialViews$Plate;)V

    return-void
.end method
