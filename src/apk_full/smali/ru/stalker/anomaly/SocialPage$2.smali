.class Lru/stalker/anomaly/SocialPage$2;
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

    .line 288
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 290
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/anomaly/SocialPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 291
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mloadMe(Lru/stalker/anomaly/SocialPage;Z)V

    .line 292
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetzoneScreen(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-ne v0, v2, :cond_2

    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetlayer(Lru/stalker/anomaly/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    .line 293
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mloadZone(Lru/stalker/anomaly/SocialPage;Z)V

    .line 294
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/anomaly/SocialPage;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mloadAir(Lru/stalker/anomaly/SocialPage;)V

    .line 296
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$2;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetui(Lru/stalker/anomaly/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x61a8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
