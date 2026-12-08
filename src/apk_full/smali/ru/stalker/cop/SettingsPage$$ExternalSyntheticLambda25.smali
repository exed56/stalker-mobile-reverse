.class public final synthetic Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SettingsPage;

.field public final synthetic f$1:Lru/stalker/cop/GameSettings$Opt;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SettingsPage;Lru/stalker/cop/GameSettings$Opt;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda25;->f$0:Lru/stalker/cop/SettingsPage;

    iput-object p2, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda25;->f$1:Lru/stalker/cop/GameSettings$Opt;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda25;->f$0:Lru/stalker/cop/SettingsPage;

    iget-object v1, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda25;->f$1:Lru/stalker/cop/GameSettings$Opt;

    invoke-virtual {v0, v1, p1}, Lru/stalker/cop/SettingsPage;->lambda$optTile$3$ru-stalker-cop-SettingsPage(Lru/stalker/cop/GameSettings$Opt;Z)V

    return-void
.end method
