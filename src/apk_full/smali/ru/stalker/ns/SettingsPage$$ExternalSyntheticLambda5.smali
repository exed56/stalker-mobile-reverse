.class public final synthetic Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/SettingsWidgets$OnToggle;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SettingsPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SettingsPage;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$0:Lru/stalker/ns/SettingsPage;

    iput-object p2, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final toggled(Z)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$0:Lru/stalker/ns/SettingsPage;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    move v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ns/SettingsPage;->lambda$p2pSwitch$40$ru-stalker-ns-SettingsPage(Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
