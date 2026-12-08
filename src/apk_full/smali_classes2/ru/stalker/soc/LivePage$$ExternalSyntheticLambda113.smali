.class public final synthetic Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LivePage;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:I

.field public final synthetic f$6:Lru/stalker/soc/LiveArt$Plate;

.field public final synthetic f$7:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LivePage;[ZLorg/json/JSONObject;IIILru/stalker/soc/LiveArt$Plate;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$0:Lru/stalker/soc/LivePage;

    iput-object p2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$1:[Z

    iput-object p3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$2:Lorg/json/JSONObject;

    iput p4, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$3:I

    iput p5, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$4:I

    iput p6, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$5:I

    iput-object p7, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$6:Lru/stalker/soc/LiveArt$Plate;

    iput-boolean p8, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$7:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$0:Lru/stalker/soc/LivePage;

    iget-object v1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$1:[Z

    iget-object v2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$2:Lorg/json/JSONObject;

    iget v3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$3:I

    iget v4, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$4:I

    iget v5, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$5:I

    iget-object v6, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$6:Lru/stalker/soc/LiveArt$Plate;

    iget-boolean v7, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda113;->f$7:Z

    move-object v8, p1

    invoke-virtual/range {v0 .. v8}, Lru/stalker/soc/LivePage;->lambda$raidDialog$86$ru-stalker-soc-LivePage([ZLorg/json/JSONObject;IIILru/stalker/soc/LiveArt$Plate;ZLandroid/view/View;)V

    return-void
.end method
