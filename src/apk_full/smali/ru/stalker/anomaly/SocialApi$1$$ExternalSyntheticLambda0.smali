.class public final synthetic Lru/stalker/anomaly/SocialApi$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialApi$LevelSource;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialApi$LevelSource;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialApi$1$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SocialApi$LevelSource;

    iput-object p2, p0, Lru/stalker/anomaly/SocialApi$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialApi$1$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SocialApi$LevelSource;

    iget-object v1, p0, Lru/stalker/anomaly/SocialApi$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialApi$1;->lambda$run$0(Lru/stalker/anomaly/SocialApi$LevelSource;Ljava/lang/String;)V

    return-void
.end method
