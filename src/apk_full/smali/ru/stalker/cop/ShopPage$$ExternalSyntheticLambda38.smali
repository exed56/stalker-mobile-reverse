.class public final synthetic Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopPage;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopPage;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda38;->f$0:Lru/stalker/cop/ShopPage;

    iput-object p2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda38;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda38;->f$0:Lru/stalker/cop/ShopPage;

    iget-object v1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda38;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lru/stalker/cop/ShopPage;->lambda$openCustom$60$ru-stalker-cop-ShopPage(Landroid/widget/EditText;)V

    return-void
.end method
