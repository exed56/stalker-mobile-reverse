.class public final synthetic Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/ShopMini$Teaser$Source;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ns/GameActivity;

    return-void
.end method


# virtual methods
.method public final host()Lru/stalker/ns/ShopMini$Host;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ns/GameActivity;

    invoke-virtual {v0}, Lru/stalker/ns/GameActivity;->lambda$setupShop$20$ru-stalker-ns-GameActivity()Lru/stalker/ns/ShopMini$Host;

    move-result-object v0

    return-object v0
.end method
