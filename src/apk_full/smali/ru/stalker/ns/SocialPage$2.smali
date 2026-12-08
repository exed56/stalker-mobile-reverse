.class Lru/stalker/ns/SocialPage$2;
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

    .line 291
    iput-object p1, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 293
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/ns/SocialPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 294
    :cond_0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/ns/SocialPage;->-$$Nest$mloadMe(Lru/stalker/ns/SocialPage;Z)V

    .line 295
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v2}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetzoneScreen(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v2}, Lru/stalker/ns/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-ne v0, v2, :cond_2

    :cond_1
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetlayer(Lru/stalker/ns/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    .line 296
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/ns/SocialPage;->-$$Nest$mloadZone(Lru/stalker/ns/SocialPage;Z)V

    .line 297
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v1}, Lru/stalker/ns/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/ns/SocialPage;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$mloadAir(Lru/stalker/ns/SocialPage;)V

    .line 299
    :cond_2
    iget-object v0, p0, Lru/stalker/ns/SocialPage$2;->this$0:Lru/stalker/ns/SocialPage;

    invoke-static {v0}, Lru/stalker/ns/SocialPage;->-$$Nest$fgetui(Lru/stalker/ns/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x61a8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
