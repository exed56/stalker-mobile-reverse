.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda496;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda496;->f$0:Lru/stalker/ns/SocialPage;

    iput-object p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda496;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda496;->f$0:Lru/stalker/ns/SocialPage;

    iget-object v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda496;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ns/SocialPage;->lambda$friendAction$259$ru-stalker-ns-SocialPage(Ljava/lang/Runnable;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
