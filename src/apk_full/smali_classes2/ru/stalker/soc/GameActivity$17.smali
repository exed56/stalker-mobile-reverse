.class Lru/stalker/soc/GameActivity$17;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/soc/LiveHud$Engine;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/GameActivity;->makeLive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 1862
    iput-object p1, p0, Lru/stalker/soc/GameActivity$17;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public inWorld()Z
    .locals 3

    .line 1873
    iget-object v0, p0, Lru/stalker/soc/GameActivity$17;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgettalkShown(Lru/stalker/soc/GameActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$17;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetinvShown(Lru/stalker/soc/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$17;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$17;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/ControlsPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1875
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    and-int/2addr v0, v2

    if-nez v0, :cond_1

    return v2

    :catchall_0
    :cond_1
    :goto_0
    return v1
.end method

.method public status()Ljava/lang/String;
    .locals 1

    .line 1864
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeLiveStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method public talkPoll()Ljava/lang/String;
    .locals 1

    .line 1867
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeLiveTalkPoll()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, ""

    return-object v0
.end method

.method public talkPush(I[B[B[B)V
    .locals 0

    .line 1870
    :try_start_0
    invoke-static {p1, p2, p3, p4}, Lru/stalker/soc/GameActivity;->nativeLiveTalkPush(I[B[B[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
