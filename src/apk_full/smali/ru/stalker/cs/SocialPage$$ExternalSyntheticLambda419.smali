.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda419;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda419;->f$0:Lru/stalker/cs/SocialPage;

    iput-boolean p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda419;->f$1:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda419;->f$0:Lru/stalker/cs/SocialPage;

    iget-boolean v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda419;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lru/stalker/cs/SocialPage;->lambda$buildFallenWall$146$ru-stalker-cs-SocialPage(ZLru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
