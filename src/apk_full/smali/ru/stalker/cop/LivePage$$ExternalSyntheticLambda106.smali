.class public final synthetic Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LivePage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LivePage;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;->f$0:Lru/stalker/cop/LivePage;

    iput-object p2, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;->f$0:Lru/stalker/cop/LivePage;

    iget-object v1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda106;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/LivePage;->lambda$buy$9$ru-stalker-cop-LivePage(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
