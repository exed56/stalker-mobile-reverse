.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Lru/stalker/cs/SocialViews$Plate;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Lru/stalker/cs/SocialViews$Plate;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;->f$1:Lru/stalker/cs/SocialViews$Plate;

    iput-boolean p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;->f$2:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;->f$1:Lru/stalker/cs/SocialViews$Plate;

    iget-boolean v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda153;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cs/SocialPage;->lambda$buildClanEditor$461$ru-stalker-cs-SocialPage(Lru/stalker/cs/SocialViews$Plate;ZLru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method
