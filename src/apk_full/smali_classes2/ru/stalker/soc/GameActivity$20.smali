.class Lru/stalker/soc/GameActivity$20;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/GameActivity;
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

    .line 2048
    iput-object p1, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2051
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeHaptics()[I

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2052
    iget-object v2, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgethaptics(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/Haptics;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$mvibroOn(Lru/stalker/soc/GameActivity;)Z

    move-result v2

    if-eqz v2, :cond_0

    array-length v2, v0

    move v3, v1

    :goto_1
    if-ge v3, v2, :cond_0

    aget v4, v0, v3

    iget-object v5, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v5}, Lru/stalker/soc/GameActivity;->-$$Nest$fgethaptics(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/Haptics;

    move-result-object v5

    invoke-virtual {v5, v4}, Lru/stalker/soc/Haptics;->event(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2053
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetvibroTick(Lru/stalker/soc/GameActivity;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fputvibroTick(Lru/stalker/soc/GameActivity;I)V

    const/16 v0, 0x78

    if-lt v2, v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0, v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fputvibroTick(Lru/stalker/soc/GameActivity;I)V

    iget-object v0, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$mreadVibro(Lru/stalker/soc/GameActivity;)V

    .line 2054
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/GameActivity$20;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
