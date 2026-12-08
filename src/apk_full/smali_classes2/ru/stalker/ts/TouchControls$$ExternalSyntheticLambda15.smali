.class public final synthetic Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/TouchControls;

.field public final synthetic f$1:Lru/stalker/ts/TouchControls$Btn;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/TouchControls;Lru/stalker/ts/TouchControls$Btn;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ts/TouchControls;

    iput-object p2, p0, Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ts/TouchControls$Btn;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ts/TouchControls;

    iget-object v1, p0, Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ts/TouchControls$Btn;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/ts/TouchControls;->lambda$tuneSelected$4$ru-stalker-ts-TouchControls(Lru/stalker/ts/TouchControls$Btn;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
