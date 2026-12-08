.class public final synthetic Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda32;->f$0:Lru/stalker/soc/GameActivity;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda32;->f$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v0}, Lru/stalker/soc/GameActivity;->lambda$makeLive$32$ru-stalker-soc-GameActivity()Lru/stalker/soc/LegendBanner;

    move-result-object v0

    return-object v0
.end method
