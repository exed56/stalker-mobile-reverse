.class public final synthetic Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/WarPage$Callback;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/WarPage$Callback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/WarPage$Callback;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$24$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/WarPage$Callback;

    invoke-interface {v0, p1}, Lru/stalker/soc/WarPage$Callback;->done(Lru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
