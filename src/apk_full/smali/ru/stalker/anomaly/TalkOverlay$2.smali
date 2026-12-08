.class Lru/stalker/anomaly/TalkOverlay$2;
.super Landroid/widget/ScrollView;
.source "TalkOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/TalkOverlay;-><init>(Landroid/content/Context;Lru/stalker/anomaly/TalkOverlay$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TalkOverlay;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lru/stalker/anomaly/TalkOverlay$2;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 140
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay$2;->this$0:Lru/stalker/anomaly/TalkOverlay;

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f28f5c3    # 0.66f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    if-lez v0, :cond_0

    const/high16 p2, -0x80000000

    .line 141
    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 142
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method
