.class Lru/stalker/ts/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/ts/ShopPage$GiftSender;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ts/LauncherActivity;)V
    .locals 0

    .line 747
    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$3;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finished(Z)V
    .locals 1

    .line 754
    iget-object p1, p0, Lru/stalker/ts/LauncherActivity$3;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/ShopPage;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lru/stalker/ts/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/ts/ShopPage$GiftSender;)V

    .line 755
    iget-object p1, p0, Lru/stalker/ts/LauncherActivity$3;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ts/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public pick(Lru/stalker/ts/ShopPage$GiftItem;)V
    .locals 2

    .line 749
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$3;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/ShopPage;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/ts/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/ts/ShopPage$GiftSender;)V

    .line 750
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$3;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/SocialPage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/ts/SocialPage;->giftPicked(Lru/stalker/ts/ShopPage$GiftItem;)V

    .line 751
    iget-object p1, p0, Lru/stalker/ts/LauncherActivity$3;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ts/LauncherActivity;Landroid/view/View;)V

    return-void
.end method
