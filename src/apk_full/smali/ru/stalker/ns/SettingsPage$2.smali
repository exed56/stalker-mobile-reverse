.class Lru/stalker/ns/SettingsPage$2;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ns/SettingsPage;->p2pTile()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/SettingsPage;


# direct methods
.method constructor <init>(Lru/stalker/ns/SettingsPage;)V
    .locals 0

    .line 1037
    iput-object p1, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 1038
    iget-object p1, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-static {p1}, Lru/stalker/ns/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/ns/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-static {v0}, Lru/stalker/ns/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/ns/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-static {p1}, Lru/stalker/ns/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/ns/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-static {v0}, Lru/stalker/ns/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/ns/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 1039
    iget-object p1, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-static {p1}, Lru/stalker/ns/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/ns/SettingsPage;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/ns/SettingsPage$2;->this$0:Lru/stalker/ns/SettingsPage;

    invoke-static {v0}, Lru/stalker/ns/SettingsPage;->-$$Nest$fgetp2pTick(Lru/stalker/ns/SettingsPage;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
