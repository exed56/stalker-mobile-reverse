.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda288;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda288;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda288;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda288;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda288;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ts/SocialPage;->lambda$sendClanInvite$442$ru-stalker-ts-SocialPage(Ljava/lang/String;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
