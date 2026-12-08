.class public final synthetic Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SettingsWidgets$OnPick;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SettingsPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SettingsPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda40;->f$0:Lru/stalker/cop/SettingsPage;

    return-void
.end method


# virtual methods
.method public final picked(I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda40;->f$0:Lru/stalker/cop/SettingsPage;

    invoke-virtual {v0, p1}, Lru/stalker/cop/SettingsPage;->lambda$buildControls$11$ru-stalker-cop-SettingsPage(I)V

    return-void
.end method
