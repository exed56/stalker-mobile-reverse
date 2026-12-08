.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:[Landroid/widget/LinearLayout;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/util/Map;

.field public final synthetic f$4:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;[Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$1:[Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$2:Ljava/util/List;

    iput-object p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$3:Ljava/util/Map;

    iput-object p5, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$4:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$1:[Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$2:Ljava/util/List;

    iget-object v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$3:Ljava/util/Map;

    iget-object v4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda146;->f$4:Ljava/util/Map;

    move v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/cop/SocialPage;->lambda$renderClanList$385$ru-stalker-cop-SocialPage([Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;I)V

    return-void
.end method
