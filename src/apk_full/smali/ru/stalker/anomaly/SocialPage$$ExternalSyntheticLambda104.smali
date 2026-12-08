.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda104;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda104;->f$0:Lru/stalker/anomaly/SocialPage;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda104;->f$0:Lru/stalker/anomaly/SocialPage;

    check-cast p1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    check-cast p2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    invoke-virtual {v0, p1, p2}, Lru/stalker/anomaly/SocialPage;->lambda$buildLocationsList$221$ru-stalker-anomaly-SocialPage(Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;)I

    move-result p1

    return p1
.end method
