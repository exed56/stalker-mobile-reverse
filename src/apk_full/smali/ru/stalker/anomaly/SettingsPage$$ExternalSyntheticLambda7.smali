.class public final synthetic Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SettingsWidgets$OnSlide;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SettingsPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SettingsPage;IILandroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$0:Lru/stalker/anomaly/SettingsPage;

    iput p2, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$1:I

    iput p3, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$2:I

    iput-object p4, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final changed(FZ)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$0:Lru/stalker/anomaly/SettingsPage;

    iget v1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$1:I

    iget v2, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$2:I

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;->f$4:Ljava/lang/String;

    move v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/SettingsPage;->lambda$prefSlider$23$ru-stalker-anomaly-SettingsPage(IILandroid/widget/TextView;Ljava/lang/String;FZ)V

    return-void
.end method
