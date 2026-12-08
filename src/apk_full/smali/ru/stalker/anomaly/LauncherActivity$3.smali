.class Lru/stalker/anomaly/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/anomaly/ShopPage$GiftSender;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    .line 751
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$3;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finished(Z)V
    .locals 1

    .line 758
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$3;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/ShopPage;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lru/stalker/anomaly/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/anomaly/ShopPage$GiftSender;)V

    .line 759
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$3;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public pick(Lru/stalker/anomaly/ShopPage$GiftItem;)V
    .locals 2

    .line 753
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$3;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/ShopPage;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/anomaly/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/anomaly/ShopPage$GiftSender;)V

    .line 754
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$3;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/SocialPage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/SocialPage;->giftPicked(Lru/stalker/anomaly/ShopPage$GiftItem;)V

    .line 755
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity$3;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {p1}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V

    return-void
.end method
