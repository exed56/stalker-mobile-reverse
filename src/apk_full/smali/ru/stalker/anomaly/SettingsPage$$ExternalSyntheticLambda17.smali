.class public final synthetic Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SettingsPage;

.field public final synthetic f$1:Lru/stalker/anomaly/SettingsPage$Bound;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/SettingsPage$Bound;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;->f$0:Lru/stalker/anomaly/SettingsPage;

    iput-object p2, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;->f$1:Lru/stalker/anomaly/SettingsPage$Bound;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;->f$0:Lru/stalker/anomaly/SettingsPage;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;->f$1:Lru/stalker/anomaly/SettingsPage$Bound;

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/SettingsPage;->lambda$confirmOverCap$8$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/SettingsPage$Bound;Landroid/content/DialogInterface;)V

    return-void
.end method
