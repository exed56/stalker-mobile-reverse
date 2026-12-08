.class public final synthetic Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarPage;

.field public final synthetic f$1:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarPage;Lorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda34;->f$0:Lru/stalker/anomaly/WarPage;

    iput-object p2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda34;->f$1:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda34;->f$0:Lru/stalker/anomaly/WarPage;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda34;->f$1:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/WarPage;->lambda$pickMercs$66$ru-stalker-anomaly-WarPage(Lorg/json/JSONArray;Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
