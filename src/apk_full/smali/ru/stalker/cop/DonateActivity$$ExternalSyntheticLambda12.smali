.class public final synthetic Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/DonateActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONObject;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$0:Lru/stalker/cop/DonateActivity;

    iput-object p2, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$1:Lorg/json/JSONObject;

    iput p3, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$2:I

    iput-object p4, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$0:Lru/stalker/cop/DonateActivity;

    iget-object v1, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$1:Lorg/json/JSONObject;

    iget v2, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$2:I

    iget-object v3, p0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/DonateActivity;->lambda$poll$20$ru-stalker-cop-DonateActivity(Lorg/json/JSONObject;ILjava/lang/String;)V

    return-void
.end method
