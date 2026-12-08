.class Lru/stalker/cs/SocialPage$27;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/SocialPage;->withMpMaps(Ljava/util/List;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/SocialPage;

.field final synthetic val$bar:Landroid/widget/ProgressBar;

.field final synthetic val$btn:Lru/stalker/cs/SocialViews$Plate;

.field final synthetic val$c:Landroid/widget/LinearLayout;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$maps:Ljava/util/List;

.field final synthetic val$need:Ljava/util/List;

.field final synthetic val$status:Landroid/widget/TextView;

.field final synthetic val$stopped:[Z

.field final synthetic val$then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lru/stalker/cs/SocialPage;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/io/File;Ljava/util/List;Ljava/lang/Runnable;[ZLru/stalker/cs/SocialViews$Plate;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10620
    iput-object p1, p0, Lru/stalker/cs/SocialPage$27;->this$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$27;->val$c:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/cs/SocialPage$27;->val$bar:Landroid/widget/ProgressBar;

    iput-object p4, p0, Lru/stalker/cs/SocialPage$27;->val$status:Landroid/widget/TextView;

    iput-object p5, p0, Lru/stalker/cs/SocialPage$27;->val$dir:Ljava/io/File;

    iput-object p6, p0, Lru/stalker/cs/SocialPage$27;->val$need:Ljava/util/List;

    iput-object p7, p0, Lru/stalker/cs/SocialPage$27;->val$then:Ljava/lang/Runnable;

    iput-object p8, p0, Lru/stalker/cs/SocialPage$27;->val$stopped:[Z

    iput-object p9, p0, Lru/stalker/cs/SocialPage$27;->val$btn:Lru/stalker/cs/SocialViews$Plate;

    iput-object p10, p0, Lru/stalker/cs/SocialPage$27;->val$maps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-cs-SocialPage$27(Ljava/util/List;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 10640
    iget-object p3, p0, Lru/stalker/cs/SocialPage$27;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {p3, p1, p2}, Lru/stalker/cs/SocialPage;->-$$Nest$mwithMpMaps(Lru/stalker/cs/SocialPage;Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method

.method public run()V
    .locals 8

    .line 10622
    iget-object v0, p0, Lru/stalker/cs/SocialPage$27;->val$c:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 10623
    :cond_0
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    .line 10624
    iget-wide v1, v0, Lru/stalker/cs/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/cs/DownloadService$State;->total:J

    .line 10625
    iget-boolean v5, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-eqz v5, :cond_3

    .line 10626
    iget-object v5, p0, Lru/stalker/cs/SocialPage$27;->val$bar:Landroid/widget/ProgressBar;

    const-wide/16 v6, 0x0

    cmp-long v6, v3, v6

    if-lez v6, :cond_1

    long-to-float v1, v1

    long-to-float v2, v3

    div-float/2addr v1, v2

    goto :goto_0

    :cond_1
    const/high16 v1, -0x40800000    # -1.0f

    :goto_0
    invoke-static {v5, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$smsetBar(Landroid/widget/ProgressBar;F)V

    .line 10627
    iget-object v1, p0, Lru/stalker/cs/SocialPage$27;->val$status:Landroid/widget/TextView;

    if-lez v6, :cond_2

    invoke-static {v0}, Lru/stalker/cs/DownloadService;->describe(Lru/stalker/cs/DownloadService$State;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    iget-object v0, v0, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10628
    iget-object v0, p0, Lru/stalker/cs/SocialPage$27;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetui(Lru/stalker/cs/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 10631
    :cond_3
    iget-object v1, p0, Lru/stalker/cs/SocialPage$27;->val$dir:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$27;->val$need:Ljava/util/List;

    invoke-static {v1, v2}, Lru/stalker/cs/MpMaps;->missing(Ljava/io/File;Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 10632
    iget-object v0, p0, Lru/stalker/cs/SocialPage$27;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$mcloseLayerQuiet(Lru/stalker/cs/SocialPage;)V

    .line 10633
    iget-object v0, p0, Lru/stalker/cs/SocialPage$27;->val$then:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 10636
    :cond_4
    iget-object v1, p0, Lru/stalker/cs/SocialPage$27;->val$bar:Landroid/widget/ProgressBar;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lru/stalker/cs/SocialPage;->-$$Nest$smsetBar(Landroid/widget/ProgressBar;F)V

    .line 10637
    iget-object v1, p0, Lru/stalker/cs/SocialPage$27;->val$status:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$27;->val$stopped:[Z

    const/4 v3, 0x0

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_5

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    goto :goto_2

    .line 10638
    :cond_5
    iget-object v2, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v2, :cond_6

    iget-object v0, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043a\u0430\u0440\u0442\u044b."

    .line 10637
    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10639
    iget-object v0, p0, Lru/stalker/cs/SocialPage$27;->val$btn:Lru/stalker/cs/SocialViews$Plate;

    const-string v1, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-virtual {v0, v1}, Lru/stalker/cs/SocialViews$Plate;->setText(Ljava/lang/String;)V

    .line 10640
    iget-object v0, p0, Lru/stalker/cs/SocialPage$27;->val$btn:Lru/stalker/cs/SocialViews$Plate;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$27;->val$maps:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$27;->val$then:Ljava/lang/Runnable;

    new-instance v3, Lru/stalker/cs/SocialPage$27$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, v2}, Lru/stalker/cs/SocialPage$27$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/SocialPage$27;Ljava/util/List;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/SocialViews$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
