.class public final synthetic Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/TouchControls;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lru/stalker/anomaly/TouchControls$Btn;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/TouchControls;Landroid/widget/EditText;Lru/stalker/anomaly/TouchControls$Btn;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;->f$0:Lru/stalker/anomaly/TouchControls;

    iput-object p2, p0, Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;->f$2:Lru/stalker/anomaly/TouchControls$Btn;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;->f$0:Lru/stalker/anomaly/TouchControls;

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$$ExternalSyntheticLambda23;->f$2:Lru/stalker/anomaly/TouchControls$Btn;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/anomaly/TouchControls;->lambda$tuneSelected$6$ru-stalker-anomaly-TouchControls(Landroid/widget/EditText;Lru/stalker/anomaly/TouchControls$Btn;Landroid/content/DialogInterface;I)V

    return-void
.end method
