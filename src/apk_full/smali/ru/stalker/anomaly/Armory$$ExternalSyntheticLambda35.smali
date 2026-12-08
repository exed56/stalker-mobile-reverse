.class public final synthetic Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/Armory$Host;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/Armory$Host;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda35;->f$0:Lru/stalker/anomaly/Armory$Host;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda35;->f$0:Lru/stalker/anomaly/Armory$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/Armory$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
