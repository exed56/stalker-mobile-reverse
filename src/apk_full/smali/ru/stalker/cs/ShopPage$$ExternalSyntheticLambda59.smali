.class public final synthetic Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/ShopPage;

.field public final synthetic f$1:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/ShopPage;Lorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda59;->f$0:Lru/stalker/cs/ShopPage;

    iput-object p2, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda59;->f$1:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda59;->f$0:Lru/stalker/cs/ShopPage;

    iget-object v1, p0, Lru/stalker/cs/ShopPage$$ExternalSyntheticLambda59;->f$1:Lorg/json/JSONArray;

    invoke-virtual {v0, v1}, Lru/stalker/cs/ShopPage;->lambda$loadServer$8$ru-stalker-cs-ShopPage(Lorg/json/JSONArray;)V

    return-void
.end method
