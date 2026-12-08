.class public final synthetic Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SevenZip$Folder;

.field public final synthetic f$1:Lru/stalker/anomaly/ModImport$Archive;

.field public final synthetic f$2:Lru/stalker/anomaly/ModImport$Progress;

.field public final synthetic f$3:Lru/stalker/anomaly/ModImport$ChunkFeeder;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SevenZip$Folder;Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Progress;Lru/stalker/anomaly/ModImport$ChunkFeeder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/SevenZip$Folder;

    iput-object p2, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$1:Lru/stalker/anomaly/ModImport$Archive;

    iput-object p3, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$2:Lru/stalker/anomaly/ModImport$Progress;

    iput-object p4, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$3:Lru/stalker/anomaly/ModImport$ChunkFeeder;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/SevenZip$Folder;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$1:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v2, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$2:Lru/stalker/anomaly/ModImport$Progress;

    iget-object v3, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda2;->f$3:Lru/stalker/anomaly/ModImport$ChunkFeeder;

    invoke-static {v0, v1, v2, v3}, Lru/stalker/anomaly/ModImport;->lambda$decodeSevenFolder$2(Lru/stalker/anomaly/SevenZip$Folder;Lru/stalker/anomaly/ModImport$Archive;Lru/stalker/anomaly/ModImport$Progress;Lru/stalker/anomaly/ModImport$ChunkFeeder;)V

    return-void
.end method
