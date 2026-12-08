.class public final synthetic Lru/stalker/cs/CoopChat$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/CoopChat;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/CoopChat;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/CoopChat$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/CoopChat;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/CoopChat$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/CoopChat;

    invoke-virtual {v0, p1, p2, p3}, Lru/stalker/cs/CoopChat;->lambda$new$1$ru-stalker-cs-CoopChat(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
