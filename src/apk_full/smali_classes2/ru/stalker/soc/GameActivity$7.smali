.class Lru/stalker/soc/GameActivity$7;
.super Landroid/media/AudioDeviceCallback;
.source "GameActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/GameActivity;->watchAudioRoute()V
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

    .line 627
    iput-object p1, p0, Lru/stalker/soc/GameActivity$7;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method

.method private changed()V
    .locals 4

    .line 630
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/soc/GameActivity$7;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetaudioRouteSince(Lru/stalker/soc/GameActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 631
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeAudioRouteChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 633
    invoke-direct {p0}, Lru/stalker/soc/GameActivity$7;->changed()V

    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 634
    invoke-direct {p0}, Lru/stalker/soc/GameActivity$7;->changed()V

    return-void
.end method
