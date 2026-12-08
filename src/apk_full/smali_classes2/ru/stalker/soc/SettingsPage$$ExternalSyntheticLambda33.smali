.class public final synthetic Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/SettingsWidgets$OnSlide;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SettingsPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SettingsPage;IILandroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/soc/SettingsPage;

    iput p2, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$1:I

    iput p3, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$2:I

    iput-object p4, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final changed(FZ)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$0:Lru/stalker/soc/SettingsPage;

    iget v1, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$1:I

    iget v2, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$2:I

    iget-object v3, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lru/stalker/soc/SettingsPage$$ExternalSyntheticLambda33;->f$4:Ljava/lang/String;

    move v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lru/stalker/soc/SettingsPage;->lambda$prefSlider$24$ru-stalker-soc-SettingsPage(IILandroid/widget/TextView;Ljava/lang/String;FZ)V

    return-void
.end method
