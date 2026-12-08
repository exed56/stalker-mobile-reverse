.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda150;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda150;->f$0:Lru/stalker/anomaly/SocialPage;

    iput p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda150;->f$1:I

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda150;->f$0:Lru/stalker/anomaly/SocialPage;

    iget v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda150;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/SocialPage;->lambda$loadChat$401$ru-stalker-anomaly-SocialPage(ILru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
