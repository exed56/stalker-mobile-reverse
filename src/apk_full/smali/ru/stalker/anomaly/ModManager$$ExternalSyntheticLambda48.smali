.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModLibrary;

.field public final synthetic f$2:Lru/stalker/anomaly/ModLibrary$Mod;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;->f$1:Lru/stalker/anomaly/ModLibrary;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;->f$2:Lru/stalker/anomaly/ModLibrary$Mod;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;->f$1:Lru/stalker/anomaly/ModLibrary;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;->f$2:Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/ModManager;->lambda$modPage$13$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    return-void
.end method
