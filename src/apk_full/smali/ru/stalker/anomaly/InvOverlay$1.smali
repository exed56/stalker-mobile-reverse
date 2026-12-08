.class Lru/stalker/anomaly/InvOverlay$1;
.super Ljava/lang/Object;
.source "InvOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/InvOverlay;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/InvOverlay;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay$1;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 118
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$1;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v0}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgetrunning(Lru/stalker/anomaly/InvOverlay;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$1;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v0}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgetversion(Lru/stalker/anomaly/InvOverlay;)I

    move-result v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeInvState(I)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 121
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$1;->this$0:Lru/stalker/anomaly/InvOverlay;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v1, v2}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$mapply(Lru/stalker/anomaly/InvOverlay;Ljava/lang/String;)V

    .line 122
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$1;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v0}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgeth(Lru/stalker/anomaly/InvOverlay;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay$1;->this$0:Lru/stalker/anomaly/InvOverlay;

    invoke-static {v1}, Lru/stalker/anomaly/InvOverlay;->-$$Nest$fgetshown(Lru/stalker/anomaly/InvOverlay;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-wide/16 v1, 0x50

    goto :goto_1

    :cond_2
    const-wide/16 v1, 0x96

    :goto_1
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
