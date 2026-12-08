.class public final synthetic Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/UpdateChecker$Result;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/UpdateChecker$Info;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lru/stalker/ns/HubLinks;->lambda$checkUpdates$0(Ljava/lang/Runnable;Lru/stalker/ns/UpdateChecker$Info;)V

    return-void
.end method
