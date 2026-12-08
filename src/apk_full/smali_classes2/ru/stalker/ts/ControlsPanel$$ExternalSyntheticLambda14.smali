.class public final synthetic Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/ControlsPanel$SlideCb;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ControlsPanel;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ControlsPanel;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$0:Lru/stalker/ts/ControlsPanel;

    iput-object p2, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$4:Z

    return-void
.end method


# virtual methods
.method public final on(IZ)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$0:Lru/stalker/ts/ControlsPanel;

    iget-object v1, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/ts/ControlsPanel$$ExternalSyntheticLambda14;->f$4:Z

    move v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lru/stalker/ts/ControlsPanel;->lambda$slider$20$ru-stalker-ts-ControlsPanel(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ZIZ)V

    return-void
.end method
