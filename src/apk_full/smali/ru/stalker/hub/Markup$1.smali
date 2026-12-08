.class Lru/stalker/hub/Markup$1;
.super Landroid/text/style/ClickableSpan;
.source "Markup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/Markup;->inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;ILru/stalker/hub/Markup$Link;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$accent:I

.field final synthetic val$link:Lru/stalker/hub/Markup$Link;

.field final synthetic val$target:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/hub/Markup$Link;Ljava/lang/String;I)V
    .locals 0

    .line 140
    iput-object p1, p0, Lru/stalker/hub/Markup$1;->val$link:Lru/stalker/hub/Markup$Link;

    iput-object p2, p0, Lru/stalker/hub/Markup$1;->val$target:Ljava/lang/String;

    iput p3, p0, Lru/stalker/hub/Markup$1;->val$accent:I

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 141
    iget-object p1, p0, Lru/stalker/hub/Markup$1;->val$link:Lru/stalker/hub/Markup$Link;

    iget-object v0, p0, Lru/stalker/hub/Markup$1;->val$target:Ljava/lang/String;

    invoke-interface {p1, v0}, Lru/stalker/hub/Markup$Link;->open(Ljava/lang/String;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 143
    iget v0, p0, Lru/stalker/hub/Markup$1;->val$accent:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v0, 0x1

    .line 144
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    return-void
.end method
