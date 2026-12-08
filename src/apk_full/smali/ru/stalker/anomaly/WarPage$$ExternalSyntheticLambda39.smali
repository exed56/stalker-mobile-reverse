.class public final synthetic Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarPage;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:[I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarPage;Lorg/json/JSONObject;[II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$0:Lru/stalker/anomaly/WarPage;

    iput-object p2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$2:[I

    iput p4, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$3:I

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$0:Lru/stalker/anomaly/WarPage;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$2:[I

    iget v3, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda39;->f$3:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/WarPage;->lambda$bounty$78$ru-stalker-anomaly-WarPage(Lorg/json/JSONObject;[IILru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
