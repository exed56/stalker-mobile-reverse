.class public final synthetic Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/HubActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/HubActivity;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$0:Lru/stalker/hub/HubActivity;

    iput-object p2, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$4:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$0:Lru/stalker/hub/HubActivity;

    iget-object v1, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;->f$4:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/hub/HubActivity;->lambda$fetchOnline$5$ru-stalker-hub-HubActivity(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method
