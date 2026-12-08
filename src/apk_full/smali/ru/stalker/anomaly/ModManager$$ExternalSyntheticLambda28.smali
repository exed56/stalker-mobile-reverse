.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModManager;

.field public final synthetic f$1:Lru/stalker/anomaly/ModImport$Option;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Option;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;->f$0:Lru/stalker/anomaly/ModManager;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;->f$1:Lru/stalker/anomaly/ModImport$Option;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;->f$0:Lru/stalker/anomaly/ModManager;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;->f$1:Lru/stalker/anomaly/ModImport$Option;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/anomaly/ModManager;->lambda$optionsView$41$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Option;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
