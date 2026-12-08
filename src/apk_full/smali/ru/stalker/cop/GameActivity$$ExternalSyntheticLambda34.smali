.class public final synthetic Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda34;->f$0:Lru/stalker/cop/GameActivity;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda34;->f$0:Lru/stalker/cop/GameActivity;

    invoke-virtual {v0}, Lru/stalker/cop/GameActivity;->lambda$makeLive$32$ru-stalker-cop-GameActivity()Lru/stalker/cop/LegendBanner;

    move-result-object v0

    return-object v0
.end method
