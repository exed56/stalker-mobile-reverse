.class Lru/stalker/anomaly/SettingsPage$2;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SettingsPage;->p2pTile()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/SettingsPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SettingsPage;)V
    .locals 0

    .line 1056
    iput-object p1, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 1057
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-static {p1}, Lru/stalker/anomaly/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/anomaly/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-static {v0}, Lru/stalker/anomaly/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/anomaly/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-static {p1}, Lru/stalker/anomaly/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/anomaly/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-static {v0}, Lru/stalker/anomaly/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/anomaly/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 1058
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-static {p1}, Lru/stalker/anomaly/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/anomaly/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$2;->this$0:Lru/stalker/anomaly/SettingsPage;

    invoke-static {v0}, Lru/stalker/anomaly/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/anomaly/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
