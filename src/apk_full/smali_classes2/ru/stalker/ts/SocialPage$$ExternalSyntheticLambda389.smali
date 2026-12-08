.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda389;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda389;->f$0:Lru/stalker/ts/SocialPage;

    iput p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda389;->f$1:I

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda389;->f$0:Lru/stalker/ts/SocialPage;

    iget v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda389;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/ts/SocialPage;->lambda$loadChat$407$ru-stalker-ts-SocialPage(ILru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
