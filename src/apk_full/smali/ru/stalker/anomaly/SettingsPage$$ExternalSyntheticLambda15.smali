.class public final synthetic Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SettingsWidgets$OnSlide;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SettingsPage;

.field public final synthetic f$1:Lru/stalker/anomaly/GameSettings$Opt;

.field public final synthetic f$2:Lru/stalker/anomaly/SettingsPage$Bound;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/GameSettings$Opt;Lru/stalker/anomaly/SettingsPage$Bound;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;->f$0:Lru/stalker/anomaly/SettingsPage;

    iput-object p2, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;->f$1:Lru/stalker/anomaly/GameSettings$Opt;

    iput-object p3, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;->f$2:Lru/stalker/anomaly/SettingsPage$Bound;

    return-void
.end method


# virtual methods
.method public final changed(FZ)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;->f$0:Lru/stalker/anomaly/SettingsPage;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;->f$1:Lru/stalker/anomaly/GameSettings$Opt;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;->f$2:Lru/stalker/anomaly/SettingsPage$Bound;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/anomaly/SettingsPage;->lambda$optTile$6$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/GameSettings$Opt;Lru/stalker/anomaly/SettingsPage$Bound;FZ)V

    return-void
.end method
