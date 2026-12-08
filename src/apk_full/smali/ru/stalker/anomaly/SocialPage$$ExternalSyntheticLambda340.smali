.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$1:Ljava/lang/String;

    iput p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$2:I

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$1:Ljava/lang/String;

    iget v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$2:I

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda340;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/SocialPage;->lambda$addClanBase$86$ru-stalker-anomaly-SocialPage(Ljava/lang/String;ILjava/lang/String;Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
