.class Lru/stalker/ts/LauncherActivity$11;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/LauncherActivity;->buildMainPage()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ts/LauncherActivity;)V
    .locals 0

    .line 2075
    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$11;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 2078
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$11;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetstatusText(Lru/stalker/ts/LauncherActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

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
