.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;JLjava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-wide p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$1:J

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$2:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$3:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-wide v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$1:J

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$2:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda367;->f$3:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/SocialPage;->lambda$payDialog$189$ru-stalker-anomaly-SocialPage(JLjava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
