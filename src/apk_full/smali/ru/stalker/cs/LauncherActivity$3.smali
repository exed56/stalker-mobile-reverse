.class Lru/stalker/cs/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/cs/ShopPage$GiftSender;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    .line 727
    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$3;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finished(Z)V
    .locals 1

    .line 734
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$3;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/ShopPage;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lru/stalker/cs/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cs/ShopPage$GiftSender;)V

    .line 735
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$3;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public pick(Lru/stalker/cs/ShopPage$GiftItem;)V
    .locals 2

    .line 729
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$3;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/ShopPage;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/cs/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cs/ShopPage$GiftSender;)V

    .line 730
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$3;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/cs/LauncherActivity;)Lru/stalker/cs/SocialPage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/cs/SocialPage;->giftPicked(Lru/stalker/cs/ShopPage$GiftItem;)V

    .line 731
    iget-object p1, p0, Lru/stalker/cs/LauncherActivity$3;->this$0:Lru/stalker/cs/LauncherActivity;

    invoke-static {p1}, Lru/stalker/cs/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/cs/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/cs/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/cs/LauncherActivity;Landroid/view/View;)V

    return-void
.end method
