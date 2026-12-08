.class public final synthetic Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LivePage;

.field public final synthetic f$1:[Lru/stalker/ts/LiveArt$HireCard;

.field public final synthetic f$2:Lru/stalker/ts/LiveArt$HireCard;

.field public final synthetic f$3:[Lorg/json/JSONObject;

.field public final synthetic f$4:Lorg/json/JSONObject;

.field public final synthetic f$5:Lru/stalker/ts/LiveArt$Plate;

.field public final synthetic f$6:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LivePage;[Lru/stalker/ts/LiveArt$HireCard;Lru/stalker/ts/LiveArt$HireCard;[Lorg/json/JSONObject;Lorg/json/JSONObject;Lru/stalker/ts/LiveArt$Plate;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$0:Lru/stalker/ts/LivePage;

    iput-object p2, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$1:[Lru/stalker/ts/LiveArt$HireCard;

    iput-object p3, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$2:Lru/stalker/ts/LiveArt$HireCard;

    iput-object p4, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$3:[Lorg/json/JSONObject;

    iput-object p5, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$4:Lorg/json/JSONObject;

    iput-object p6, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$5:Lru/stalker/ts/LiveArt$Plate;

    iput-object p7, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$6:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$0:Lru/stalker/ts/LivePage;

    iget-object v1, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$1:[Lru/stalker/ts/LiveArt$HireCard;

    iget-object v2, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$2:Lru/stalker/ts/LiveArt$HireCard;

    iget-object v3, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$3:[Lorg/json/JSONObject;

    iget-object v4, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$4:Lorg/json/JSONObject;

    iget-object v5, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$5:Lru/stalker/ts/LiveArt$Plate;

    iget-object v6, p0, Lru/stalker/ts/LivePage$$ExternalSyntheticLambda149;->f$6:Landroid/widget/TextView;

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lru/stalker/ts/LivePage;->lambda$buildHire$51$ru-stalker-ts-LivePage([Lru/stalker/ts/LiveArt$HireCard;Lru/stalker/ts/LiveArt$HireCard;[Lorg/json/JSONObject;Lorg/json/JSONObject;Lru/stalker/ts/LiveArt$Plate;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
