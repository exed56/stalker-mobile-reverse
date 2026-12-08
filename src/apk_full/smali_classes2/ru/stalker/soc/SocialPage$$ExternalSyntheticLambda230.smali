.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lru/stalker/soc/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Lorg/json/JSONObject;Lru/stalker/soc/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;->f$2:Lru/stalker/soc/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda230;->f$2:Lru/stalker/soc/SocialViews$Plate;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/SocialPage;->lambda$tgStart$28$ru-stalker-soc-SocialPage(Lorg/json/JSONObject;Lru/stalker/soc/SocialViews$Plate;)V

    return-void
.end method
