.class Lru/stalker/soc/MpLobby$3;
.super Ljava/lang/Object;
.source "MpLobby.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/soc/MpLobby;)V
    .locals 0

    .line 1394
    iput-object p1, p0, Lru/stalker/soc/MpLobby$3;->this$0:Lru/stalker/soc/MpLobby;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1396
    iget-object v0, p0, Lru/stalker/soc/MpLobby$3;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetsearching(Lru/stalker/soc/MpLobby;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1397
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/soc/MpLobby$3;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v2}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetsearchStart(Lru/stalker/soc/MpLobby;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 1398
    iget-object v2, p0, Lru/stalker/soc/MpLobby$3;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v2}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetsearchTime(Lru/stalker/soc/MpLobby;)Landroid/widget/TextView;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v4, 0x3c

    div-long v6, v0, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    rem-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v6, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%02d:%02d"

    invoke-static {v3, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1399
    iget-object v0, p0, Lru/stalker/soc/MpLobby$3;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetui(Lru/stalker/soc/MpLobby;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
