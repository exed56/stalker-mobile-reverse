.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda430;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda430;->f$0:Lru/stalker/ts/SocialPage;

    iput-boolean p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda430;->f$1:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda430;->f$0:Lru/stalker/ts/SocialPage;

    iget-boolean v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda430;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lru/stalker/ts/SocialPage;->lambda$buildFallenWall$146$ru-stalker-ts-SocialPage(ZLru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
