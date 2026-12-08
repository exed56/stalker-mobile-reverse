.class Lru/stalker/cop/MpLobby$5;
.super Ljava/lang/Object;
.source "MpLobby.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/cop/MpLobby;)V
    .locals 0

    .line 1729
    iput-object p1, p0, Lru/stalker/cop/MpLobby$5;->this$0:Lru/stalker/cop/MpLobby;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-cop-MpLobby$5()V
    .locals 2

    .line 1730
    iget-object v0, p0, Lru/stalker/cop/MpLobby$5;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgettoast(Lru/stalker/cop/MpLobby;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public run()V
    .locals 3

    .line 1730
    iget-object v0, p0, Lru/stalker/cop/MpLobby$5;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgettoast(Lru/stalker/cop/MpLobby;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/MpLobby$5$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$5$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/MpLobby$5;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
