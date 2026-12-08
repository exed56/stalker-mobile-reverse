.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModImport$Archive;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Archive;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;->f$1:Lru/stalker/anomaly/ModImport$Archive;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;->f$1:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModManager;->lambda$opened$39$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Archive;Ljava/lang/String;)V

    return-void
.end method
