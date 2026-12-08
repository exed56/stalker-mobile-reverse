.class public final synthetic Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/ShopPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/ShopPage;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;->f$0:Lru/stalker/cs/ShopPage;

    iput p2, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;->f$1:I

    iput-object p3, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;->f$0:Lru/stalker/cs/ShopPage;

    iget v1, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;->f$1:I

    iget-object v2, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda58;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/ShopPage;->lambda$checkDogon$52$ru-stalker-cs-ShopPage(ILjava/lang/String;)V

    return-void
.end method
