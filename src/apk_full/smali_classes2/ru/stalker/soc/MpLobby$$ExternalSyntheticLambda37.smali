.class public final synthetic Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/MpLobby;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/MpLobby;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;->f$0:Lru/stalker/soc/MpLobby;

    iput-object p2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;->f$2:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;->f$0:Lru/stalker/soc/MpLobby;

    iget-object v1, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lru/stalker/soc/MpLobby$$ExternalSyntheticLambda37;->f$2:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/MpLobby;->lambda$buildFriends$42$ru-stalker-soc-MpLobby(Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    return-void
.end method
