.class public final synthetic Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/DonateActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/DonateActivity;

    iput-object p2, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/DonateActivity;

    iget-object v1, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity;->lambda$donate$18$ru-stalker-cop-DonateActivity(Lorg/json/JSONObject;)V

    return-void
.end method
