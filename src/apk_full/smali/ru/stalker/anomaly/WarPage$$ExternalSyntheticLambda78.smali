.class public final synthetic Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:[Landroid/widget/TextView;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/widget/ScrollView;

.field public final synthetic f$5:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarPage;I[Landroid/widget/TextView;ILandroid/widget/ScrollView;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$0:Lru/stalker/anomaly/WarPage;

    iput p2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$1:I

    iput-object p3, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$2:[Landroid/widget/TextView;

    iput p4, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$3:I

    iput-object p5, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$4:Landroid/widget/ScrollView;

    iput-object p6, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$5:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$0:Lru/stalker/anomaly/WarPage;

    iget v1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$1:I

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$2:[Landroid/widget/TextView;

    iget v3, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$3:I

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$4:Landroid/widget/ScrollView;

    iget-object v5, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda78;->f$5:Lorg/json/JSONObject;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/WarPage;->lambda$sidePanel$16$ru-stalker-anomaly-WarPage(I[Landroid/widget/TextView;ILandroid/widget/ScrollView;Lorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
