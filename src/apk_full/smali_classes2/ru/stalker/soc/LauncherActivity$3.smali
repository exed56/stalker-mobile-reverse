.class Lru/stalker/soc/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/soc/ShopPage$GiftSender;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    .line 723
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$3;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finished(Z)V
    .locals 1

    .line 730
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$3;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/ShopPage;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lru/stalker/soc/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/soc/ShopPage$GiftSender;)V

    .line 731
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$3;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public pick(Lru/stalker/soc/ShopPage$GiftItem;)V
    .locals 2

    .line 725
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$3;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/ShopPage;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/soc/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/soc/ShopPage$GiftSender;)V

    .line 726
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$3;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/SocialPage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/soc/SocialPage;->giftPicked(Lru/stalker/soc/ShopPage$GiftItem;)V

    .line 727
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$3;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V

    return-void
.end method
