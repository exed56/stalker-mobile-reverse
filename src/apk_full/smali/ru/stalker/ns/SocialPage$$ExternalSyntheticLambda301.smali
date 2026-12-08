.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;->f$0:Lru/stalker/ns/SocialPage;

    iput p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;->f$1:I

    iput-object p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;->f$0:Lru/stalker/ns/SocialPage;

    iget v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;->f$1:I

    iget-object v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda301;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ns/SocialPage;->lambda$pickClanFrame$93$ru-stalker-ns-SocialPage(ILjava/lang/String;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
