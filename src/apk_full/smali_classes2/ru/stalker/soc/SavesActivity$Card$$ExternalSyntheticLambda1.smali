.class public final synthetic Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SavesActivity$Card;

.field public final synthetic f$1:Lru/stalker/soc/SavesActivity$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SavesActivity$Card;Lru/stalker/soc/SavesActivity$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/SavesActivity$Card;

    iput-object p2, p0, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;->f$1:Lru/stalker/soc/SavesActivity$Item;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/SavesActivity$Card;

    iget-object v1, p0, Lru/stalker/soc/SavesActivity$Card$$ExternalSyntheticLambda1;->f$1:Lru/stalker/soc/SavesActivity$Item;

    invoke-virtual {v0, v1, p1}, Lru/stalker/soc/SavesActivity$Card;->lambda$new$1$ru-stalker-soc-SavesActivity$Card(Lru/stalker/soc/SavesActivity$Item;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
