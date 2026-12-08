.class Lru/stalker/anomaly/GameActivity$15;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/anomaly/WarHud$Engine;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameActivity;->makeArena()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    .line 1541
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$15;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public inWorld()Z
    .locals 3

    .line 1552
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$15;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/anomaly/GameActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$15;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/ControlsPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1554
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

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

.method public kit(I)V
    .locals 0

    .line 1549
    :try_start_0
    invoke-static {p1}, Lru/stalker/anomaly/GameActivity;->nativeWarKit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public occupied()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    .line 1543
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$15;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TouchControls;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$15;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->occupied()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method

.method public poll()Ljava/lang/String;
    .locals 1

    .line 1546
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeArenaPoll()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, ""

    return-object v0
.end method
