.class Lru/stalker/anomaly/TalkOverlay$3;
.super Ljava/lang/Object;
.source "TalkOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TalkOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TalkOverlay;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TalkOverlay;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$3;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 233
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay$3;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v0}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$fgetrunning(Lru/stalker/anomaly/TalkOverlay;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 235
    :cond_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay$3;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v0}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$fgetversion(Lru/stalker/anomaly/TalkOverlay;)I

    move-result v0

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeTalkState(I)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 236
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$3;->this$0:Lru/stalker/anomaly/TalkOverlay;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v1, v2}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$mapply(Lru/stalker/anomaly/TalkOverlay;Ljava/lang/String;)V

    .line 237
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay$3;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v0}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$fgeth(Lru/stalker/anomaly/TalkOverlay;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay$3;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-static {v1}, Lru/stalker/anomaly/TalkOverlay;->-$$Nest$fgetshown(Lru/stalker/anomaly/TalkOverlay;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-wide/16 v1, 0x3c

    goto :goto_1

    :cond_2
    const-wide/16 v1, 0x78

    :goto_1
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
