.class public final synthetic Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SettingsPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SettingsPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda12;->f$0:Lru/stalker/soc/SettingsPage;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda12;->f$0:Lru/stalker/soc/SettingsPage;

    invoke-virtual {v0, p1}, Lru/stalker/soc/SettingsPage;->lambda$buildControls$12$ru-stalker-soc-SettingsPage(Z)V

    return-void
.end method
