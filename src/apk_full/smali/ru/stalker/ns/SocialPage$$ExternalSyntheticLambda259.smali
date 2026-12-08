.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Lru/stalker/ns/SocialViews$Plate;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Lru/stalker/ns/SocialViews$Plate;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;->f$0:Lru/stalker/ns/SocialPage;

    iput-object p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;->f$1:Lru/stalker/ns/SocialViews$Plate;

    iput-boolean p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;->f$2:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;->f$0:Lru/stalker/ns/SocialPage;

    iget-object v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;->f$1:Lru/stalker/ns/SocialViews$Plate;

    iget-boolean v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda259;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ns/SocialPage;->lambda$buildClanEditor$460$ru-stalker-ns-SocialPage(Lru/stalker/ns/SocialViews$Plate;ZLru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
