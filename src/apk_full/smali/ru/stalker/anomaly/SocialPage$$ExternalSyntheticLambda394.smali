.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;ZLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-boolean p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda394;->f$5:Ljava/lang/String;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/SocialPage;->lambda$memberCard$432$ru-stalker-anomaly-SocialPage(ZLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
