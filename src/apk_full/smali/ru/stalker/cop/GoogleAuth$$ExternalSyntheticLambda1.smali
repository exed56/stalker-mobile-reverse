.class public final synthetic Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lru/stalker/cop/GoogleAuth$Done;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lru/stalker/cop/GoogleAuth$Done;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda1;->f$1:Lru/stalker/cop/GoogleAuth$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/cop/GoogleAuth$$ExternalSyntheticLambda1;->f$1:Lru/stalker/cop/GoogleAuth$Done;

    invoke-static {v0, v1}, Lru/stalker/cop/GoogleAuth;->lambda$poll$9(Ljava/lang/String;Lru/stalker/cop/GoogleAuth$Done;)V

    return-void
.end method
