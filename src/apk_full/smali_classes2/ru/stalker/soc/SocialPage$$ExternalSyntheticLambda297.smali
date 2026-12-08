.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda297;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage$Host;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage$Host;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda297;->f$0:Lru/stalker/soc/SocialPage$Host;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda297;->f$0:Lru/stalker/soc/SocialPage$Host;

    check-cast p1, Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Lru/stalker/soc/SocialPage$Host;->pickImage(Ljava/util/function/Consumer;)V

    return-void
.end method
