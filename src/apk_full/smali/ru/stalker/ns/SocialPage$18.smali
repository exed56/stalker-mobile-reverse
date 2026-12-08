.class Lru/stalker/ns/SocialPage$18;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/ns/SocialPage;)V
    .locals 0

    .line 4812
    iput-object p1, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4814
    iget-object v0, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v1}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetemissionScreen(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetemClock(Lru/stalker/ns/SocialPage;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetemData(Lru/stalker/ns/SocialPage;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetemClock(Lru/stalker/ns/SocialPage;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 4815
    :cond_0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetemClock(Lru/stalker/ns/SocialPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v1}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetemData(Lru/stalker/ns/SocialPage;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ns/SocialPage;->-$$Nest$smemClockText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4816
    iget-object v0, p0, Lru/stalker/ns/SocialPage$18;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetui(Lru/stalker/ns/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
