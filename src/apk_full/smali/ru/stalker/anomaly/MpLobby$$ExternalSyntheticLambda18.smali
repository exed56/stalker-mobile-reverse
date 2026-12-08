.class public final synthetic Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/MpLobby$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MpLobby;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MpLobby;ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$0:Lru/stalker/anomaly/MpLobby;

    iput p2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$1:I

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$4:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$0:Lru/stalker/anomaly/MpLobby;

    iget v1, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$1:I

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;->f$4:Z

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/MpLobby;->lambda$createAndStart$34$ru-stalker-anomaly-MpLobby(ILjava/lang/String;Ljava/lang/String;ZLru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
