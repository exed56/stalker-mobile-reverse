.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Lru/stalker/cop/SocialViews$Plate;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialViews$Plate;ZLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iput-boolean p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$2:Z

    iput-object p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$1:Lru/stalker/cop/SocialViews$Plate;

    iget-boolean v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$2:Z

    iget-object v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda33;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cop/SocialPage;->lambda$buildEditor$467$ru-stalker-cop-SocialPage(Lru/stalker/cop/SocialViews$Plate;ZLjava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
