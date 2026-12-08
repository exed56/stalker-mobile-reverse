.class public final synthetic Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MpLobby;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;->f$0:Lru/stalker/anomaly/MpLobby;

    iput-object p2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;->f$2:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;->f$0:Lru/stalker/anomaly/MpLobby;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;->f$2:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/MpLobby;->lambda$buildFriends$18$ru-stalker-anomaly-MpLobby(Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    return-void
.end method
