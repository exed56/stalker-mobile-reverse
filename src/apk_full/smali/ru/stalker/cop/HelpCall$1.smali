.class Lru/stalker/cop/HelpCall$1;
.super Ljava/lang/Object;
.source "HelpCall.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/HelpCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/HelpCall;


# direct methods
.method constructor <init>(Lru/stalker/cop/HelpCall;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lru/stalker/cop/HelpCall$1;->this$0:Lru/stalker/cop/HelpCall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 207
    iget-object v0, p0, Lru/stalker/cop/HelpCall$1;->this$0:Lru/stalker/cop/HelpCall;

    invoke-static {v0}, Lru/stalker/cop/HelpCall;->-$$Nest$fgetstarted(Lru/stalker/cop/HelpCall;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 208
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall$1;->this$0:Lru/stalker/cop/HelpCall;

    invoke-static {v0}, Lru/stalker/cop/HelpCall;->-$$Nest$mstep(Lru/stalker/cop/HelpCall;)V

    .line 209
    iget-object v0, p0, Lru/stalker/cop/HelpCall$1;->this$0:Lru/stalker/cop/HelpCall;

    invoke-static {v0}, Lru/stalker/cop/HelpCall;->-$$Nest$misAnimating(Lru/stalker/cop/HelpCall;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    iget-object v1, p0, Lru/stalker/cop/HelpCall$1;->this$0:Lru/stalker/cop/HelpCall;

    invoke-virtual {v1}, Lru/stalker/cop/HelpCall;->invalidate()V

    .line 211
    :cond_1
    iget-object v1, p0, Lru/stalker/cop/HelpCall$1;->this$0:Lru/stalker/cop/HelpCall;

    invoke-static {v1}, Lru/stalker/cop/HelpCall;->-$$Nest$fgeth(Lru/stalker/cop/HelpCall;)Landroid/os/Handler;

    move-result-object v1

    if-eqz v0, :cond_2

    const-wide/16 v2, 0x10

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x1f4

    :goto_0
    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
