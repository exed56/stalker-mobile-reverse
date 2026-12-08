.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:Lru/stalker/cop/ModDownload$Mod;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lru/stalker/cop/SettingsWidgets$SwitchView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$1:Lru/stalker/cop/ModDownload$Mod;

    iput-object p3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$2:Ljava/io/File;

    iput-object p4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$3:Lru/stalker/cop/SettingsWidgets$SwitchView;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/cop/ModsPage;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$1:Lru/stalker/cop/ModDownload$Mod;

    iget-object v2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$2:Ljava/io/File;

    iget-object v3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;->f$3:Lru/stalker/cop/SettingsWidgets$SwitchView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cop/ModsPage;->lambda$installBox$30$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;Z)V

    return-void
.end method
