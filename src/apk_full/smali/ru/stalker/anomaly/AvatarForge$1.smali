.class Lru/stalker/anomaly/AvatarForge$1;
.super Ljava/lang/Object;
.source "AvatarForge.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/AvatarForge;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Consumer;Lru/stalker/anomaly/AvatarForge$Done;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/AvatarForge;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/AvatarForge;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$1;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 247
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge$1;->this$0:Lru/stalker/anomaly/AvatarForge;

    invoke-static {v0}, Lru/stalker/anomaly/AvatarForge;->-$$Nest$fgetcounter(Lru/stalker/anomaly/AvatarForge;)Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/240"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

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
