.class Lru/stalker/anomaly/ModManager$2;
.super Ljava/lang/Object;
.source "ModManager.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModManager;->optionsView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModManager;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModManager;)V
    .locals 0

    .line 1702
    iput-object p1, p0, Lru/stalker/anomaly/ModManager$2;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1704
    iget-object p2, p0, Lru/stalker/anomaly/ModManager$2;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportTitle(Lru/stalker/anomaly/ModManager;Ljava/lang/String;)V

    return-void
.end method
