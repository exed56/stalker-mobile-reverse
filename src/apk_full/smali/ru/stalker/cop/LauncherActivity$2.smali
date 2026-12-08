.class Lru/stalker/cop/LauncherActivity$2;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/LauncherActivity;->hubLaunchScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    .line 625
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$2;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 628
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$2;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgethubStatus(Lru/stalker/cop/LauncherActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$2;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgethubStatus(Lru/stalker/cop/LauncherActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
