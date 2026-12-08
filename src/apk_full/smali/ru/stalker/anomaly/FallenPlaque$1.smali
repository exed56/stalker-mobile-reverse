.class Lru/stalker/anomaly/FallenPlaque$1;
.super Ljava/lang/Object;
.source "FallenPlaque.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/FallenPlaque;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/FallenPlaque;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/FallenPlaque;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 111
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v0}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetstarted(Lru/stalker/anomaly/FallenPlaque;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 113
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetlastFetch(Lru/stalker/anomaly/FallenPlaque;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 114
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2, v0, v1}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fputlastFetch(Lru/stalker/anomaly/FallenPlaque;J)V

    .line 115
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$mfetch(Lru/stalker/anomaly/FallenPlaque;)V

    .line 117
    :cond_1
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$mreadNear(Lru/stalker/anomaly/FallenPlaque;)V

    .line 119
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    const-wide/16 v4, 0x0

    if-ltz v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetshownAt(Lru/stalker/anomaly/FallenPlaque;)J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-lez v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetnearId(Lru/stalker/anomaly/FallenPlaque;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetshownAt(Lru/stalker/anomaly/FallenPlaque;)J

    move-result-wide v6

    sub-long v6, v0, v6

    const-wide/16 v8, 0x2ee0

    cmp-long v2, v6, v8

    if-gtz v2, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgethonoredAt(Lru/stalker/anomaly/FallenPlaque;)J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-lez v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgethonoredAt(Lru/stalker/anomaly/FallenPlaque;)J

    move-result-wide v6

    sub-long v6, v0, v6

    const-wide/16 v8, 0xbb8

    cmp-long v2, v6, v8

    if-lez v2, :cond_3

    .line 120
    :cond_2
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetdismissed(Lru/stalker/anomaly/FallenPlaque;)Ljava/util/Set;

    move-result-object v2

    iget-object v6, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v6}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetnearId(Lru/stalker/anomaly/FallenPlaque;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_3
    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetgate(Lru/stalker/anomaly/FallenPlaque;)Lru/stalker/anomaly/FallenPlaque$Gate;

    move-result-object v2

    invoke-interface {v2}, Lru/stalker/anomaly/FallenPlaque$Gate;->open()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetnearDist(Lru/stalker/anomaly/FallenPlaque;)I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x41700000    # 15.0f

    cmpg-float v2, v2, v6

    if-gtz v2, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetbyId(Lru/stalker/anomaly/FallenPlaque;)Ljava/util/Map;

    move-result-object v2

    iget-object v6, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v6}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetnearId(Lru/stalker/anomaly/FallenPlaque;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v2}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetdismissed(Lru/stalker/anomaly/FallenPlaque;)Ljava/util/Set;

    move-result-object v2

    iget-object v6, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v6}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetnearId(Lru/stalker/anomaly/FallenPlaque;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    .line 122
    invoke-virtual {v2}, Lru/stalker/anomaly/FallenPlaque;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/SocialApi;->plaquesOn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    :goto_0
    const/4 v6, 0x0

    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    move v3, v6

    .line 124
    :goto_1
    iget-object v7, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v7}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v7

    sub-float/2addr v7, v3

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3a83126f    # 0.001f

    cmpl-float v7, v7, v8

    if-lez v7, :cond_8

    if-eqz v2, :cond_6

    .line 125
    iget-object v7, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v7}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v7

    cmpl-float v7, v7, v6

    if-nez v7, :cond_6

    iget-object v7, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v7, v0, v1}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fputshownAt(Lru/stalker/anomaly/FallenPlaque;J)V

    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v0, v4, v5}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fputhonoredAt(Lru/stalker/anomaly/FallenPlaque;J)V

    .line 126
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v0}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v1

    iget-object v4, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v4}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v4

    sub-float v4, v3, v4

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    invoke-static {v0, v1}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fputappear(Lru/stalker/anomaly/FallenPlaque;F)V

    .line 127
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v0}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v0

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_7

    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v0, v3}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fputappear(Lru/stalker/anomaly/FallenPlaque;F)V

    .line 128
    :cond_7
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    goto :goto_2

    :cond_8
    if-eqz v2, :cond_9

    .line 129
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-virtual {v0}, Lru/stalker/anomaly/FallenPlaque;->invalidate()V

    .line 130
    :cond_9
    :goto_2
    iget-object v0, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v0}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgeth(Lru/stalker/anomaly/FallenPlaque;)Landroid/os/Handler;

    move-result-object v0

    if-nez v2, :cond_b

    iget-object v1, p0, Lru/stalker/anomaly/FallenPlaque$1;->this$0:Lru/stalker/anomaly/FallenPlaque;

    invoke-static {v1}, Lru/stalker/anomaly/FallenPlaque;->-$$Nest$fgetappear(Lru/stalker/anomaly/FallenPlaque;)F

    move-result v1

    cmpl-float v1, v1, v6

    if-lez v1, :cond_a

    goto :goto_3

    :cond_a
    const-wide/16 v1, 0x190

    goto :goto_4

    :cond_b
    :goto_3
    const-wide/16 v1, 0x21

    :goto_4
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
