.class Lru/stalker/anomaly/MpLobby$TopBar$3;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/MpLobby$TopBar;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final pp:Landroid/graphics/Paint;

.field final synthetic this$1:Lru/stalker/anomaly/MpLobby$TopBar;

.field final synthetic val$this$0:Lru/stalker/anomaly/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/anomaly/MpLobby;)V
    .locals 0

    .line 1474
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar$3;->this$1:Lru/stalker/anomaly/MpLobby$TopBar;

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby$TopBar$3;->val$this$0:Lru/stalker/anomaly/MpLobby;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1475
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar$3;->pp:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 1476
    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$TopBar$3;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v4, v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$TopBar$3;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v5, v0, v1

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$TopBar$3;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ee66666    # 0.45f

    mul-float v6, v0, v1

    const v7, -0x1747b6

    iget-object v8, p0, Lru/stalker/anomaly/MpLobby$TopBar$3;->pp:Landroid/graphics/Paint;

    const/4 v3, 0x5

    move-object v2, p1

    invoke-static/range {v2 .. v8}, Lru/stalker/anomaly/MpLobby$Icons;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;)V

    return-void
.end method
