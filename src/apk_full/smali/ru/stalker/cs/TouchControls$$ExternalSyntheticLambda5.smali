.class public final synthetic Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/TouchControls;

.field public final synthetic f$1:Landroid/widget/PopupWindow;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/TouchControls;Landroid/widget/PopupWindow;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cs/TouchControls;

    iput-object p2, p0, Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;->f$1:Landroid/widget/PopupWindow;

    iput p3, p0, Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cs/TouchControls;

    iget-object v1, p0, Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;->f$1:Landroid/widget/PopupWindow;

    iget v2, p0, Lru/stalker/cs/TouchControls$$ExternalSyntheticLambda5;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cs/TouchControls;->lambda$chooseUiKey$20$ru-stalker-cs-TouchControls(Landroid/widget/PopupWindow;ILandroid/view/View;)V

    return-void
.end method
