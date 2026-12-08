.class public final synthetic Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/ShopMini$Teaser$Source;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda18;->f$0:Lru/stalker/ts/GameActivity;

    return-void
.end method


# virtual methods
.method public final host()Lru/stalker/ts/ShopMini$Host;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda18;->f$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {v0}, Lru/stalker/ts/GameActivity;->lambda$setupShop$20$ru-stalker-ts-GameActivity()Lru/stalker/ts/ShopMini$Host;

    move-result-object v0

    return-object v0
.end method
