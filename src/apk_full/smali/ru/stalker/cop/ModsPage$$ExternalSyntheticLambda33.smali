.class public final synthetic Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModsPage;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:[Z

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Lru/stalker/cop/SettingsWidgets$SwitchView;

.field public final synthetic f$5:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModsPage;[Z[ZLjava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$1:[Z

    iput-object p3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$2:[Z

    iput-object p4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$3:Ljava/io/File;

    iput-object p5, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$4:Lru/stalker/cop/SettingsWidgets$SwitchView;

    iput-object p6, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$5:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/cop/ModsPage;

    iget-object v1, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$1:[Z

    iget-object v2, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$2:[Z

    iget-object v3, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$3:Ljava/io/File;

    iget-object v4, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$4:Lru/stalker/cop/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;->f$5:Ljava/lang/Runnable;

    move v6, p1

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/ModsPage;->lambda$manualInstallBox$28$ru-stalker-cop-ModsPage([Z[ZLjava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;Ljava/lang/Runnable;Z)V

    return-void
.end method
