.class Lru/stalker/anomaly/SocialPage$18;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;)V
    .locals 0

    .line 4813
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4815
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetemissionScreen(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetemClock(Lru/stalker/anomaly/SocialPage;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetemData(Lru/stalker/anomaly/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetemClock(Lru/stalker/anomaly/SocialPage;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 4816
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetemClock(Lru/stalker/anomaly/SocialPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetemData(Lru/stalker/anomaly/SocialPage;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$smemClockText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4817
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$18;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
