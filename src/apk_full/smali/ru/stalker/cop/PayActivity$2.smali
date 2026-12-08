.class Lru/stalker/cop/PayActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "PayActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/PayActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/PayActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/PayActivity;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lru/stalker/cop/PayActivity$2;->this$0:Lru/stalker/cop/PayActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    const/16 p1, 0x3c

    if-lt p2, p1, :cond_0

    .line 211
    iget-object p1, p0, Lru/stalker/cop/PayActivity$2;->this$0:Lru/stalker/cop/PayActivity;

    invoke-static {p1}, Lru/stalker/cop/PayActivity;->-$$Nest$fgetprogress(Lru/stalker/cop/PayActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method
