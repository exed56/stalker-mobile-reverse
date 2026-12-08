.class public final synthetic Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/ShopPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/ShopPage;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$0:Lru/stalker/ns/ShopPage;

    iput-object p2, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$0:Lru/stalker/ns/ShopPage;

    iget-object v1, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/ns/ShopPage$$ExternalSyntheticLambda27;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ns/ShopPage;->lambda$openCustom$61$ru-stalker-ns-ShopPage(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method
