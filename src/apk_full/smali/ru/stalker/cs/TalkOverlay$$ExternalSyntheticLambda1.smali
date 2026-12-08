.class public final synthetic Lru/stalker/cs/TalkOverlay$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/TalkOverlay;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/TalkOverlay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/TalkOverlay$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/TalkOverlay;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/TalkOverlay$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/TalkOverlay;

    invoke-virtual {v0}, Lru/stalker/cs/TalkOverlay;->lambda$toggleJournal$4$ru-stalker-cs-TalkOverlay()V

    return-void
.end method
