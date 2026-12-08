.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda65;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda65;->f$0:Lru/stalker/cop/SocialPage;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda65;->f$0:Lru/stalker/cop/SocialPage;

    check-cast p1, Lru/stalker/cop/SocialViews$SectionMap$Sec;

    check-cast p2, Lru/stalker/cop/SocialViews$SectionMap$Sec;

    invoke-virtual {v0, p1, p2}, Lru/stalker/cop/SocialPage;->lambda$buildLocationsList$221$ru-stalker-cop-SocialPage(Lru/stalker/cop/SocialViews$SectionMap$Sec;Lru/stalker/cop/SocialViews$SectionMap$Sec;)I

    move-result p1

    return p1
.end method
