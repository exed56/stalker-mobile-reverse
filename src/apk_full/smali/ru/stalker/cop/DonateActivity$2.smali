.class Lru/stalker/cop/DonateActivity$2;
.super Ljava/lang/Object;
.source "DonateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/DonateActivity;->countUp(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/DonateActivity;

.field final synthetic val$donors:I

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lru/stalker/cop/DonateActivity;JI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 375
    iput-object p1, p0, Lru/stalker/cop/DonateActivity$2;->this$0:Lru/stalker/cop/DonateActivity;

    iput-wide p2, p0, Lru/stalker/cop/DonateActivity$2;->val$start:J

    iput p4, p0, Lru/stalker/cop/DonateActivity$2;->val$donors:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 377
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/cop/DonateActivity$2;->val$start:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const v1, 0x44898000    # 1100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float v2, v1, v0

    mul-float v3, v2, v2

    mul-float/2addr v3, v2

    sub-float v2, v1, v3

    .line 379
    iget-object v3, p0, Lru/stalker/cop/DonateActivity$2;->this$0:Lru/stalker/cop/DonateActivity;

    invoke-static {v3}, Lru/stalker/cop/DonateActivity;->-$$Nest$fgetstats(Lru/stalker/cop/DonateActivity;)Landroid/widget/TextView;

    move-result-object v3

    iget v4, p0, Lru/stalker/cop/DonateActivity$2;->val$donors:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, p0, Lru/stalker/cop/DonateActivity$2;->val$donors:I

    const-string v5, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    const-string v6, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u041e\u0412"

    const-string v7, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420"

    invoke-static {v4, v7, v5, v6}, Lru/stalker/cop/DonateActivity;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0410\u041b\u0418 \u041f\u0420\u041e\u0415\u041a\u0422 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  \u0421\u041f\u0410\u0421\u0418\u0411\u041e \u041a\u0410\u0416\u0414\u041e\u041c\u0423"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 381
    iget-object v0, p0, Lru/stalker/cop/DonateActivity$2;->this$0:Lru/stalker/cop/DonateActivity;

    invoke-static {v0}, Lru/stalker/cop/DonateActivity;->-$$Nest$fgetui(Lru/stalker/cop/DonateActivity;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x10

    add-long/2addr v1, v3

    const-string v3, "count"

    invoke-virtual {v0, p0, v3, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    :cond_0
    return-void
.end method
