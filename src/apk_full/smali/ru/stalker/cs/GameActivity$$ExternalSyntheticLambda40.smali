.class public final synthetic Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/ShopMini$Teaser$Source;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda40;->f$0:Lru/stalker/cs/GameActivity;

    return-void
.end method


# virtual methods
.method public final host()Lru/stalker/cs/ShopMini$Host;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/GameActivity$$ExternalSyntheticLambda40;->f$0:Lru/stalker/cs/GameActivity;

    invoke-virtual {v0}, Lru/stalker/cs/GameActivity;->lambda$setupShop$19$ru-stalker-cs-GameActivity()Lru/stalker/cs/ShopMini$Host;

    move-result-object v0

    return-object v0
.end method
