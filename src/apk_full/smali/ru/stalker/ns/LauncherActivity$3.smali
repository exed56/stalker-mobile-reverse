.class Lru/stalker/ns/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/ns/ShopPage$GiftSender;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ns/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ns/LauncherActivity;)V
    .locals 0

    .line 724
    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$3;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finished(Z)V
    .locals 1

    .line 731
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$3;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/ns/LauncherActivity;)Lru/stalker/ns/ShopPage;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lru/stalker/ns/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/ns/ShopPage$GiftSender;)V

    .line 732
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$3;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    return-void
.end method

.method public pick(Lru/stalker/ns/ShopPage$GiftItem;)V
    .locals 2

    .line 726
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$3;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetshopUi(Lru/stalker/ns/LauncherActivity;)Lru/stalker/ns/ShopPage;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/ns/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/ns/ShopPage$GiftSender;)V

    .line 727
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$3;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetsocialUi(Lru/stalker/ns/LauncherActivity;)Lru/stalker/ns/SocialPage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lru/stalker/ns/SocialPage;->giftPicked(Lru/stalker/ns/ShopPage$GiftItem;)V

    .line 728
    iget-object p1, p0, Lru/stalker/ns/LauncherActivity$3;->this$0:Lru/stalker/ns/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ns/LauncherActivity;->-$$Nest$fgetsocialPage(Lru/stalker/ns/LauncherActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/ns/LauncherActivity;->-$$Nest$mshowPage(Lru/stalker/ns/LauncherActivity;Landroid/view/View;)V

    return-void
.end method
