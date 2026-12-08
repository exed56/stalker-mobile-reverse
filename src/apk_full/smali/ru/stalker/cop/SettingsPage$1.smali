.class Lru/stalker/cop/SettingsPage$1;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SettingsPage;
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

    .line 963
    iput-object p1, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 965
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pStatus(Lru/stalker/cop/SettingsPage;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pStatus(Lru/stalker/cop/SettingsPage;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 966
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pStatus(Lru/stalker/cop/SettingsPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v1}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetctx(Lru/stalker/cop/SettingsPage;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/hub/P2p;->statusLine(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 967
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetctx(Lru/stalker/cop/SettingsPage;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/hub/P2p;->totalLine(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 968
    iget-object v1, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v1}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pTotal(Lru/stalker/cop/SettingsPage;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 969
    iget-object v1, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v1}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pTotal(Lru/stalker/cop/SettingsPage;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 970
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$1;->this$0:Lru/stalker/cop/SettingsPage;

    invoke-static {v0}, Lru/stalker/cop/SettingsPage;->-$$Nest$fgetp2pUi(Lru/stalker/cop/SettingsPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_1
    return-void
.end method
