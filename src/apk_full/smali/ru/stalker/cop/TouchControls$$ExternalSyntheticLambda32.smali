.class public final synthetic Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/TouchControls;

.field public final synthetic f$1:Lru/stalker/cop/TouchControls$Btn;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/TouchControls;Lru/stalker/cop/TouchControls$Btn;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda32;->f$0:Lru/stalker/cop/TouchControls;

    iput-object p2, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda32;->f$1:Lru/stalker/cop/TouchControls$Btn;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda32;->f$0:Lru/stalker/cop/TouchControls;

    iget-object v1, p0, Lru/stalker/cop/TouchControls$$ExternalSyntheticLambda32;->f$1:Lru/stalker/cop/TouchControls$Btn;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/cop/TouchControls;->lambda$tuneSelected$4$ru-stalker-cop-TouchControls(Lru/stalker/cop/TouchControls$Btn;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
