.class Lru/stalker/anomaly/SocialPage$21;
.super Landroid/view/View;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->rationCard(Lorg/json/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final pp:Landroid/graphics/Paint;

.field private final rr:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/content/Context;)V
    .locals 0

    .line 6781
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$21;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 6782
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$21;->pp:Landroid/graphics/Paint;

    .line 6783
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$21;->rr:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 6785
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$21;->rr:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$21;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$21;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 6786
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$21;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetctx(Lru/stalker/anomaly/SocialPage;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "sc_ration"

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$21;->rr:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$21;->pp:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1, v2}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method
