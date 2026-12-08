.class public final synthetic Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/TouchControls;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/TouchControls;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda13;->f$0:Lru/stalker/cop/TouchControls;

    iput p2, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda13;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda13;->f$0:Lru/stalker/cop/TouchControls;

    iget v1, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda13;->f$1:I

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/cop/TouchControls;->lambda$chooseScheme$30$ru-stalker-cop-TouchControls(ILandroid/content/DialogInterface;I)V

    return-void
.end method
