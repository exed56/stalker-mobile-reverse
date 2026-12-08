.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Ljava/util/List;ZLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$1:Ljava/util/List;

    iput-boolean p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$2:Z

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$1:Ljava/util/List;

    iget-boolean v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$2:Z

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda368;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/soc/SocialPage;->lambda$medalTap$269$ru-stalker-soc-SocialPage(Ljava/util/List;ZLjava/lang/String;)V

    return-void
.end method
