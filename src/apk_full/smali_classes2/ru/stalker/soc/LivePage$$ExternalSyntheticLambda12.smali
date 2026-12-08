.class public final synthetic Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LivePage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LivePage;JLorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;->f$0:Lru/stalker/soc/LivePage;

    iput-wide p2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;->f$1:J

    iput-object p4, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;->f$0:Lru/stalker/soc/LivePage;

    iget-wide v1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;->f$1:J

    iget-object v3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda12;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/soc/LivePage;->lambda$lootTap$106$ru-stalker-soc-LivePage(JLorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
