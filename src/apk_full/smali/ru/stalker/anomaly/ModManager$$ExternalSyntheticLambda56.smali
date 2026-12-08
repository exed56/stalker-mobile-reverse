.class public final synthetic Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;->f$1:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;->f$1:Ljava/util/function/Consumer;

    invoke-static {v0, v1, p1, p2}, Lru/stalker/anomaly/ModManager;->lambda$askName$35(Landroid/widget/EditText;Ljava/util/function/Consumer;Landroid/content/DialogInterface;I)V

    return-void
.end method
