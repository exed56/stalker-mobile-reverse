.class Lru/stalker/cop/GameActivity$6;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/GameActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field fixedH:I

.field fixedW:I

.field final synthetic this$0:Lru/stalker/cop/GameActivity;

.field final synthetic val$wantH:I


# direct methods
.method constructor <init>(Lru/stalker/cop/GameActivity;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 626
    iput-object p1, p0, Lru/stalker/cop/GameActivity$6;->this$0:Lru/stalker/cop/GameActivity;

    iput p2, p0, Lru/stalker/cop/GameActivity$6;->val$wantH:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 627
    invoke-virtual {p1}, Lru/stalker/cop/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "width"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/GameActivity$6;->fixedW:I

    iput p2, p0, Lru/stalker/cop/GameActivity$6;->fixedH:I

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    if-lez p4, :cond_4

    if-gtz p5, :cond_0

    goto/16 :goto_1

    .line 631
    :cond_0
    iget p1, p0, Lru/stalker/cop/GameActivity$6;->val$wantH:I

    if-lez p1, :cond_1

    invoke-static {p1, p5}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_1
    move p1, p5

    :goto_0
    int-to-float p2, p1

    int-to-float p3, p4

    mul-float/2addr p2, p3

    int-to-float p3, p5

    div-float/2addr p2, p3

    .line 632
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    and-int/lit8 p2, p2, -0x2

    .line 633
    iget p3, p0, Lru/stalker/cop/GameActivity$6;->fixedW:I

    if-nez p3, :cond_2

    iget p6, p0, Lru/stalker/cop/GameActivity$6;->fixedH:I

    if-nez p6, :cond_2

    if-ne p2, p4, :cond_2

    if-ne p1, p5, :cond_2

    goto :goto_1

    :cond_2
    if-ne p2, p3, :cond_3

    .line 634
    iget p3, p0, Lru/stalker/cop/GameActivity$6;->fixedH:I

    if-ne p1, p3, :cond_3

    goto :goto_1

    .line 635
    :cond_3
    iput p2, p0, Lru/stalker/cop/GameActivity$6;->fixedW:I

    .line 636
    iput p1, p0, Lru/stalker/cop/GameActivity$6;->fixedH:I

    const/4 p3, 0x1

    .line 638
    :try_start_0
    const-string p6, "SDL_ANDROID_BUFFER_WIDTH"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p7

    invoke-static {p6, p7, p3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 639
    const-string p6, "SDL_ANDROID_BUFFER_HEIGHT"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p7

    invoke-static {p6, p7, p3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 641
    :catch_0
    sput-boolean p3, Lorg/libsdl/app/SDLSurface;->sReportSurfaceAsDevice:Z

    .line 642
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p6, "buffer "

    invoke-direct {p3, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p6, "x"

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p7, " for view "

    invoke-virtual {p3, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V

    .line 643
    invoke-static {}, Lru/stalker/cop/GameActivity;->access$600()Lorg/libsdl/app/SDLSurface;

    move-result-object p3

    invoke-virtual {p3}, Lorg/libsdl/app/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p3

    invoke-interface {p3, p2, p1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :cond_4
    :goto_1
    return-void
.end method
