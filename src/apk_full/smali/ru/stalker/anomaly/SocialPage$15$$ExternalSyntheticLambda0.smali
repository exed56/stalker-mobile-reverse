.class public final synthetic Lru/stalker/anomaly/SocialPage$15$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage$15;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage$15;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$15$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SocialPage$15;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$15$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$15$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SocialPage$15;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$15$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/SocialPage$15;->lambda$openDossier$0$ru-stalker-anomaly-SocialPage$15(Ljava/lang/String;)V

    return-void
.end method
