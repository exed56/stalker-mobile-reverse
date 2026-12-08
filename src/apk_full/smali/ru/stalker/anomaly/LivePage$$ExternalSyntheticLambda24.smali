.class public final synthetic Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LivePage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:[Lru/stalker/anomaly/LiveArt$Plate;

.field public final synthetic f$6:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LivePage;Lorg/json/JSONObject;III[Lru/stalker/anomaly/LiveArt$Plate;[Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/LivePage;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$1:Lorg/json/JSONObject;

    iput p3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$2:I

    iput p4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$3:I

    iput p5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$4:I

    iput-object p6, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$5:[Lru/stalker/anomaly/LiveArt$Plate;

    iput-object p7, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$6:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/LivePage;

    iget-object v1, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$1:Lorg/json/JSONObject;

    iget v2, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$2:I

    iget v3, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$3:I

    iget v4, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$4:I

    iget-object v5, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$5:[Lru/stalker/anomaly/LiveArt$Plate;

    iget-object v6, p0, Lru/stalker/anomaly/LivePage$$ExternalSyntheticLambda24;->f$6:[Landroid/widget/TextView;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/LivePage;->lambda$raidDialog$77$ru-stalker-anomaly-LivePage(Lorg/json/JSONObject;III[Lru/stalker/anomaly/LiveArt$Plate;[Landroid/widget/TextView;)V

    return-void
.end method
