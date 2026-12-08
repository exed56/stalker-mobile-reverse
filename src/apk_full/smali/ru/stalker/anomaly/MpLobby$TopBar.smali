.class final Lru/stalker/anomaly/MpLobby$TopBar;
.super Landroid/widget/FrameLayout;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "TopBar"
.end annotation


# instance fields
.field private final coins:Landroid/widget/TextView;

.field private final lvl:Landroid/widget/TextView;

.field private final nick:Landroid/widget/TextView;

.field private final portrait:Lru/stalker/anomaly/MpLobby$Portrait;

.field final synthetic this$0:Lru/stalker/anomaly/MpLobby;

.field private final xp:Lru/stalker/anomaly/MpLobby$XpBar;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;)V
    .locals 13

    .line 1451
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->this$0:Lru/stalker/anomaly/MpLobby;

    .line 1452
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 1453
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MpLobby$TopBar;->setClipChildren(Z)V

    .line 1454
    new-instance v2, Lru/stalker/anomaly/MpLobby$TopBar$1;

    invoke-direct {v2, p0, p2, p1}, Lru/stalker/anomaly/MpLobby$TopBar$1;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/anomaly/MpLobby;)V

    .line 1458
    new-instance v0, Lru/stalker/anomaly/MpLobby$TopBar$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/MpLobby$TopBar$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42000000    # 32.0f

    const/4 v3, 0x0

    const/high16 v4, 0x40c00000    # 6.0f

    move-object v1, p0

    .line 1459
    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move-object v7, v1

    .line 1460
    new-instance v8, Lru/stalker/anomaly/MpLobby$Portrait;

    invoke-direct {v8, p2}, Lru/stalker/anomaly/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    iput-object v8, v7, Lru/stalker/anomaly/MpLobby$TopBar;->portrait:Lru/stalker/anomaly/MpLobby$Portrait;

    .line 1461
    new-instance v0, Lru/stalker/anomaly/MpLobby$TopBar$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/MpLobby$TopBar$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;)V

    invoke-virtual {v8, v0}, Lru/stalker/anomaly/MpLobby$Portrait;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v11, 0x42080000    # 34.0f

    const/high16 v12, 0x42080000    # 34.0f

    const/high16 v9, 0x42000000    # 32.0f

    const/high16 v10, 0x40a00000    # 5.0f

    .line 1462
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1463
    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3d75c28f    # 0.06f

    const-string v1, ""

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0x17110e

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/anomaly/MpLobby$TopBar;->nick:Landroid/widget/TextView;

    const/high16 v11, 0x42dc0000    # 110.0f

    const/high16 v12, 0x41b00000    # 22.0f

    const/high16 v9, 0x42980000    # 76.0f

    const/high16 v10, 0x41500000    # 13.0f

    .line 1464
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1465
    new-instance v8, Lru/stalker/anomaly/MpLobby$TopBar$2;

    invoke-direct {v8, p0, v0, p1}, Lru/stalker/anomaly/MpLobby$TopBar$2;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/anomaly/MpLobby;)V

    const/high16 v11, 0x41c00000    # 24.0f

    const/high16 v12, 0x41c00000    # 24.0f

    const/high16 v9, 0x433e0000    # 190.0f

    const/high16 v10, 0x41200000    # 10.0f

    .line 1469
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1470
    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3da3d70a    # 0.08f

    const-string v1, ""

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/anomaly/MpLobby$TopBar;->lvl:Landroid/widget/TextView;

    const/high16 v11, 0x42b40000    # 90.0f

    const/high16 v12, 0x41800000    # 16.0f

    const/high16 v9, 0x435c0000    # 220.0f

    const/high16 v10, 0x41000000    # 8.0f

    .line 1471
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1472
    new-instance v8, Lru/stalker/anomaly/MpLobby$XpBar;

    invoke-direct {v8, v0}, Lru/stalker/anomaly/MpLobby$XpBar;-><init>(Landroid/content/Context;)V

    iput-object v8, v7, Lru/stalker/anomaly/MpLobby$TopBar;->xp:Lru/stalker/anomaly/MpLobby$XpBar;

    const/high16 v11, 0x42dc0000    # 110.0f

    const/high16 v12, 0x40a00000    # 5.0f

    const/high16 v10, 0x41d00000    # 26.0f

    .line 1473
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1474
    new-instance v8, Lru/stalker/anomaly/MpLobby$TopBar$3;

    invoke-direct {v8, p0, v0, p1}, Lru/stalker/anomaly/MpLobby$TopBar$3;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/anomaly/MpLobby;)V

    const/high16 v11, 0x41c00000    # 24.0f

    const/high16 v12, 0x41c00000    # 24.0f

    const/high16 v9, 0x44230000    # 652.0f

    const/high16 v10, 0x41200000    # 10.0f

    .line 1478
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1479
    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3d23d70a    # 0.04f

    const-string v1, ""

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/anomaly/MpLobby$TopBar;->coins:Landroid/widget/TextView;

    const/high16 v11, 0x428c0000    # 70.0f

    const/high16 v12, 0x41a00000    # 20.0f

    const v9, 0x442a8000    # 682.0f

    const/high16 v10, 0x41500000    # 13.0f

    .line 1480
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1481
    new-instance v8, Lru/stalker/anomaly/MpLobby$TopBar$4;

    invoke-direct {v8, p0, v0, p1}, Lru/stalker/anomaly/MpLobby$TopBar$4;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/anomaly/MpLobby;)V

    .line 1485
    new-instance p1, Lru/stalker/anomaly/MpLobby$TopBar$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/MpLobby$TopBar$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/MpLobby$TopBar;)V

    invoke-virtual {v8, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v11, 0x41f00000    # 30.0f

    const/high16 v12, 0x41e00000    # 28.0f

    const v9, 0x443d8000    # 758.0f

    const/high16 v10, 0x41000000    # 8.0f

    .line 1486
    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1487
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object p2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v0, -0x1ffafcfd

    const v1, 0x50303

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/MpLobby$TopBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method bind(Lorg/json/JSONObject;J)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    .line 1493
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->portrait:Lru/stalker/anomaly/MpLobby$Portrait;

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$TopBar;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Lru/stalker/anomaly/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 1494
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->nick:Landroid/widget/TextView;

    const-string v1, "\u0413\u041e\u0421\u0422\u042c"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1495
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->lvl:Landroid/widget/TextView;

    const-string v1, "\u041d\u0415\u0422 \u041f\u0420\u041e\u0424\u0418\u041b\u042f"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1496
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->xp:Lru/stalker/anomaly/MpLobby$XpBar;

    iput v0, p1, Lru/stalker/anomaly/MpLobby$XpBar;->k:F

    goto :goto_0

    .line 1498
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby$TopBar;->portrait:Lru/stalker/anomaly/MpLobby$Portrait;

    invoke-virtual {p0}, Lru/stalker/anomaly/MpLobby$TopBar;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "portrait"

    invoke-virtual {p1, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lru/stalker/anomaly/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 1499
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->nick:Landroid/widget/TextView;

    const-string v3, "nick"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1500
    const-string v1, "xp"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 1501
    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->level(Lorg/json/JSONObject;)I

    move-result p1

    .line 1502
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->lvl:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0420. "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1503
    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->levelStart(I)J

    move-result-wide v5

    add-int/2addr p1, v2

    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->levelStart(I)J

    move-result-wide v1

    .line 1504
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->xp:Lru/stalker/anomaly/MpLobby$XpBar;

    cmp-long v7, v1, v5

    const/high16 v8, 0x3f800000    # 1.0f

    if-lez v7, :cond_1

    sub-long/2addr v3, v5

    long-to-float v3, v3

    sub-long/2addr v1, v5

    long-to-float v1, v1

    div-float/2addr v3, v1

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v8

    :cond_1
    iput v8, p1, Lru/stalker/anomaly/MpLobby$XpBar;->k:F

    .line 1506
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->xp:Lru/stalker/anomaly/MpLobby$XpBar;

    invoke-virtual {p1}, Lru/stalker/anomaly/MpLobby$XpBar;->invalidate()V

    .line 1507
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->coins:Landroid/widget/TextView;

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "%,d"

    invoke-static {v0, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x2c

    const/16 v0, 0x20

    invoke-virtual {p2, p3, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    const-string p2, "\u2014"

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-MpLobby$TopBar(Landroid/view/View;)V
    .locals 0

    .line 1458
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-virtual {p1}, Lru/stalker/anomaly/MpLobby;->back()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->-$$Nest$fgethost(Lru/stalker/anomaly/MpLobby;)Lru/stalker/anomaly/MpLobby$Host;

    move-result-object p1

    invoke-interface {p1}, Lru/stalker/anomaly/MpLobby$Host;->back()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-MpLobby$TopBar(Landroid/view/View;)V
    .locals 1

    .line 1461
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->this$0:Lru/stalker/anomaly/MpLobby;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lru/stalker/anomaly/MpLobby;->-$$Nest$mselectTab(Lru/stalker/anomaly/MpLobby;I)V

    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->-$$Nest$fgethub(Lru/stalker/anomaly/MpLobby;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/MpLobby;->-$$Nest$mshow(Lru/stalker/anomaly/MpLobby;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-anomaly-MpLobby$TopBar(Landroid/view/View;)V
    .locals 0

    .line 1485
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby$TopBar;->this$0:Lru/stalker/anomaly/MpLobby;

    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->-$$Nest$fgethost(Lru/stalker/anomaly/MpLobby;)Lru/stalker/anomaly/MpLobby$Host;

    move-result-object p1

    invoke-interface {p1}, Lru/stalker/anomaly/MpLobby$Host;->openSettings()V

    return-void
.end method
