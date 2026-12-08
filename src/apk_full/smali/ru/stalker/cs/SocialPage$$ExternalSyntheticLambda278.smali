.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda278;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda278;->f$0:Lru/stalker/cs/SocialPage;

    iput-boolean p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda278;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda278;->f$0:Lru/stalker/cs/SocialPage;

    iget-boolean v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda278;->f$1:Z

    invoke-virtual {v0, v1}, Lru/stalker/cs/SocialPage;->lambda$coopActions$366$ru-stalker-cs-SocialPage(Z)V

    return-void
.end method
