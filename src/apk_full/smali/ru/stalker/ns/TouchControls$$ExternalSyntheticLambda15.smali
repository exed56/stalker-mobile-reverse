.class public final synthetic Lru/stalker/ns/TouchControls$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/TouchControls;

.field public final synthetic f$1:Lru/stalker/ns/TouchControls$Btn;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/TouchControls;Lru/stalker/ns/TouchControls$Btn;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/TouchControls$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ns/TouchControls;

    iput-object p2, p0, Lru/stalker/ns/TouchControls$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ns/TouchControls$Btn;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/TouchControls$$ExternalSyntheticLambda15;->f$0:Lru/stalker/ns/TouchControls;

    iget-object v1, p0, Lru/stalker/ns/TouchControls$$ExternalSyntheticLambda15;->f$1:Lru/stalker/ns/TouchControls$Btn;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/ns/TouchControls;->lambda$tuneSelected$5$ru-stalker-ns-TouchControls(Lru/stalker/ns/TouchControls$Btn;Landroid/content/DialogInterface;I)V

    return-void
.end method
