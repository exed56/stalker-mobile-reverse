.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage;ZLjava/lang/String;ZLjava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$0:Lru/stalker/anomaly/LivePage;

    iput-boolean p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$3:Z

    iput-object p5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$5:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$0:Lru/stalker/anomaly/LivePage;

    iget-boolean v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$3:Z

    iget-object v4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda80;->f$5:Lorg/json/JSONObject;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/LivePage;->lambda$buildArsenal$72$ru-stalker-anomaly-LivePage(ZLjava/lang/String;ZLjava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
