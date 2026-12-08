.class Lru/stalker/cop/SettingsPage$2;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/SettingsPage;->p2pTile()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/SettingsPage;


# direct methods
.method constructor <init>(Lru/stalker/cop/SettingsPage;)V
    .locals 0

    .line 1018
    iput-object p1, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 1019
    iget-object p1, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {p1}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/cop/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/cop/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {p1}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/cop/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/cop/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 1020
    iget-object p1, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {p1}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/cop/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/cop/SettingsPage$2;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/cop/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
