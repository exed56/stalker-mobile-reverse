.class Lru/stalker/anomaly/CoopChat$1;
.super Ljava/lang/Object;
.source "CoopChat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CoopChat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/CoopChat;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/CoopChat;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lru/stalker/anomaly/CoopChat$1;->this$0:Lru/stalker/anomaly/CoopChat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 51
    iget-object v0, p0, Lru/stalker/anomaly/CoopChat$1;->this$0:Lru/stalker/anomaly/CoopChat;

    invoke-static {v0}, Lru/stalker/anomaly/CoopChat;->-$$Nest$mpull(Lru/stalker/anomaly/CoopChat;)V

    .line 52
    iget-object v0, p0, Lru/stalker/anomaly/CoopChat$1;->this$0:Lru/stalker/anomaly/CoopChat;

    invoke-static {v0}, Lru/stalker/anomaly/CoopChat;->-$$Nest$fgetgate(Lru/stalker/anomaly/CoopChat;)Lru/stalker/anomaly/CoopChat$Gate;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/anomaly/CoopChat$Gate;->open()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/CoopChat$1;->this$0:Lru/stalker/anomaly/CoopChat;

    invoke-static {v0}, Lru/stalker/anomaly/CoopChat;->-$$Nest$fgetinputOpen(Lru/stalker/anomaly/CoopChat;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 53
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/CoopChat$1;->this$0:Lru/stalker/anomaly/CoopChat;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v2, v1}, Lru/stalker/anomaly/CoopChat;->setVisibility(I)V

    .line 54
    iget-object v0, p0, Lru/stalker/anomaly/CoopChat$1;->this$0:Lru/stalker/anomaly/CoopChat;

    invoke-static {v0}, Lru/stalker/anomaly/CoopChat;->-$$Nest$fgeth(Lru/stalker/anomaly/CoopChat;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
