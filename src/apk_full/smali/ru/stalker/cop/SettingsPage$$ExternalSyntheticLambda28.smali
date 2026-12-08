.class public final synthetic Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SettingsWidgets$OnSlide;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SettingsPage;

.field public final synthetic f$1:Lru/stalker/cop/GameSettings$Opt;

.field public final synthetic f$2:Lru/stalker/cop/SettingsPage$Bound;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SettingsPage;Lru/stalker/cop/GameSettings$Opt;Lru/stalker/cop/SettingsPage$Bound;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;->f$0:Lru/stalker/cop/SettingsPage;

    iput-object p2, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;->f$1:Lru/stalker/cop/GameSettings$Opt;

    iput-object p3, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;->f$2:Lru/stalker/cop/SettingsPage$Bound;

    return-void
.end method


# virtual methods
.method public final changed(FZ)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;->f$0:Lru/stalker/cop/SettingsPage;

    iget-object v1, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;->f$1:Lru/stalker/cop/GameSettings$Opt;

    iget-object v2, p0, Lru/stalker/cop/SettingsPage$$ExternalSyntheticLambda28;->f$2:Lru/stalker/cop/SettingsPage$Bound;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/cop/SettingsPage;->lambda$optTile$6$ru-stalker-cop-SettingsPage(Lru/stalker/cop/GameSettings$Opt;Lru/stalker/cop/SettingsPage$Bound;FZ)V

    return-void
.end method
