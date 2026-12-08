.class public final synthetic Lru/stalker/cs/SettingsPage$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/SettingsWidgets$OnPick;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SettingsPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SettingsPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SettingsPage$$ExternalSyntheticLambda38;->f$0:Lru/stalker/cs/SettingsPage;

    return-void
.end method


# virtual methods
.method public final picked(I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SettingsPage$$ExternalSyntheticLambda38;->f$0:Lru/stalker/cs/SettingsPage;

    invoke-virtual {v0, p1}, Lru/stalker/cs/SettingsPage;->lambda$buildControls$11$ru-stalker-cs-SettingsPage(I)V

    return-void
.end method
