.class public final synthetic Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SettingsPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SettingsPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/SettingsPage;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/SettingsPage;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/SettingsPage;->lambda$buildControls$22$ru-stalker-anomaly-SettingsPage(Z)V

    return-void
.end method
