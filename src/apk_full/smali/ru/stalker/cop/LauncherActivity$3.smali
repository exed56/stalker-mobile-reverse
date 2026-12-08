.class Lru/stalker/cop/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cop/ShopPage$GiftSender;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    .line 747
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$3;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finished(Z)V
    .locals 1

    .line 754
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$3;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/ShopPage;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lru/stalker/cop/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cop/ShopPage$GiftSender;)V

    .line 755
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$3;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public pick(Lru/stalker/cop/ShopPage$GiftItem;)V
    .locals 2

    .line 749
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$3;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/ShopPage;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/cop/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cop/ShopPage$GiftSender;)V

    .line 750
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$3;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/SocialPage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/cop/SocialPage;->giftPicked(Lru/stalker/cop/ShopPage$GiftItem;)V

    .line 751
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity$3;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V

    return-void
.end method
