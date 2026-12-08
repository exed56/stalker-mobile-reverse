.class public final synthetic Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarPage;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarPage;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda28;->f$0:Lru/stalker/anomaly/WarPage;

    iput-object p2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda28;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda28;->f$0:Lru/stalker/anomaly/WarPage;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda28;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/WarPage;->lambda$topRow$77$ru-stalker-anomaly-WarPage(Lorg/json/JSONObject;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
