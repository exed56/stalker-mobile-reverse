.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:[Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;[Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$1:[Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$5:Z

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$1:[Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda116;->f$5:Z

    move v6, p1

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/SocialPage;->lambda$renderClan$391$ru-stalker-anomaly-SocialPage([Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;ZI)V

    return-void
.end method
