.class final Lru/stalker/soc/MpLobby$TopBar;
.super Landroid/widget/FrameLayout;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "TopBar"
.end annotation


# instance fields
.field private final coins:Landroid/widget/TextView;

.field private final lvl:Landroid/widget/TextView;

.field private final nick:Landroid/widget/TextView;

.field private final portrait:Lru/stalker/soc/MpLobby$Portrait;

.field private final rank:Lru/stalker/soc/MpHq$RankBadge;

.field private final rankSub:Landroid/widget/TextView;

.field private final rankText:Landroid/widget/TextView;

.field final synthetic this$0:Lru/stalker/soc/MpLobby;

.field private final xp:Lru/stalker/soc/MpLobby$XpBar;


# direct methods
.method constructor <init>(Lru/stalker/soc/MpLobby;Landroid/content/Context;)V
    .locals 13

    .line 2373
    iput-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    .line 2374
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 2375
    invoke-virtual {p0, v0}, Lru/stalker/soc/MpLobby$TopBar;->setClipChildren(Z)V

    .line 2376
    new-instance v2, Lru/stalker/soc/MpLobby$TopBar$1;

    invoke-direct {v2, p0, p2, p1}, Lru/stalker/soc/MpLobby$TopBar$1;-><init>(Lru/stalker/soc/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/soc/MpLobby;)V

    .line 2380
    new-instance v1, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/MpLobby$TopBar;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42000000    # 32.0f

    const/4 v3, 0x0

    const/high16 v4, 0x40c00000    # 6.0f

    move-object v1, p0

    .line 2381
    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move-object v7, v1

    .line 2382
    new-instance v8, Lru/stalker/soc/MpLobby$Portrait;

    invoke-direct {v8, p2}, Lru/stalker/soc/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->portrait:Lru/stalker/soc/MpLobby$Portrait;

    .line 2383
    new-instance v1, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/MpLobby$TopBar;)V

    invoke-virtual {v8, v1}, Lru/stalker/soc/MpLobby$Portrait;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v11, 0x42080000    # 34.0f

    const/high16 v12, 0x42080000    # 34.0f

    const/high16 v9, 0x42000000    # 32.0f

    const/high16 v10, 0x40a00000    # 5.0f

    .line 2384
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2385
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3d75c28f    # 0.06f

    const-string v2, ""

    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0x17110e

    move-object v1, p2

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->nick:Landroid/widget/TextView;

    const/high16 v11, 0x42dc0000    # 110.0f

    const/high16 v12, 0x41b00000    # 22.0f

    const/high16 v9, 0x42980000    # 76.0f

    const/high16 v10, 0x41500000    # 13.0f

    .line 2386
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2387
    new-instance v8, Lru/stalker/soc/MpLobby$TopBar$2;

    invoke-direct {v8, p0, v1, p1}, Lru/stalker/soc/MpLobby$TopBar$2;-><init>(Lru/stalker/soc/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/soc/MpLobby;)V

    const/high16 v11, 0x41c00000    # 24.0f

    const/high16 v12, 0x41c00000    # 24.0f

    const/high16 v9, 0x433e0000    # 190.0f

    const/high16 v10, 0x41200000    # 10.0f

    .line 2391
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2392
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3da3d70a    # 0.08f

    const-string v2, ""

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->lvl:Landroid/widget/TextView;

    const/high16 v11, 0x42b40000    # 90.0f

    const/high16 v12, 0x41800000    # 16.0f

    const/high16 v9, 0x435c0000    # 220.0f

    const/high16 v10, 0x41000000    # 8.0f

    .line 2393
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2394
    new-instance v8, Lru/stalker/soc/MpLobby$XpBar;

    invoke-direct {v8, v1}, Lru/stalker/soc/MpLobby$XpBar;-><init>(Landroid/content/Context;)V

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->xp:Lru/stalker/soc/MpLobby$XpBar;

    const/high16 v11, 0x42dc0000    # 110.0f

    const/high16 v12, 0x40a00000    # 5.0f

    const/high16 v10, 0x41d00000    # 26.0f

    .line 2395
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2397
    new-instance v8, Lru/stalker/soc/MpHq$RankBadge;

    invoke-direct {v8, v1, v0}, Lru/stalker/soc/MpHq$RankBadge;-><init>(Landroid/content/Context;I)V

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->rank:Lru/stalker/soc/MpHq$RankBadge;

    const/16 p2, 0x8

    .line 2398
    invoke-virtual {v8, p2}, Lru/stalker/soc/MpHq$RankBadge;->setVisibility(I)V

    const/high16 v11, 0x42080000    # 34.0f

    const/high16 v12, 0x42080000    # 34.0f

    const/high16 v9, 0x43ab0000    # 342.0f

    const/high16 v10, 0x40a00000    # 5.0f

    .line 2399
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move-object p2, v8

    .line 2400
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3dcccccd    # 0.1f

    const-string v2, ""

    const/high16 v3, 0x41480000    # 12.5f

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->rankText:Landroid/widget/TextView;

    const/high16 v11, 0x432a0000    # 170.0f

    const/high16 v12, 0x41900000    # 18.0f

    const/high16 v9, 0x43be0000    # 380.0f

    const/high16 v10, 0x40e00000    # 7.0f

    .line 2401
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move-object v0, v8

    .line 2402
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3d75c28f    # 0.06f

    const-string v2, ""

    const/high16 v3, 0x41180000    # 9.5f

    const v4, -0x655852

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->rankSub:Landroid/widget/TextView;

    const/high16 v11, 0x43480000    # 200.0f

    const/high16 v12, 0x41600000    # 14.0f

    const/high16 v10, 0x41c80000    # 25.0f

    .line 2403
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2404
    new-instance v2, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/MpLobby$TopBar;)V

    .line 2405
    invoke-virtual {p2, v2}, Lru/stalker/soc/MpHq$RankBadge;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2406
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2407
    new-instance v8, Lru/stalker/soc/MpLobby$TopBar$3;

    invoke-direct {v8, p0, v1, p1}, Lru/stalker/soc/MpLobby$TopBar$3;-><init>(Lru/stalker/soc/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/soc/MpLobby;)V

    const/high16 v11, 0x41c00000    # 24.0f

    const/high16 v12, 0x41c00000    # 24.0f

    const/high16 v9, 0x44230000    # 652.0f

    const/high16 v10, 0x41200000    # 10.0f

    .line 2411
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2412
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3d23d70a    # 0.04f

    const-string v2, ""

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0x17110e

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v7, Lru/stalker/soc/MpLobby$TopBar;->coins:Landroid/widget/TextView;

    const/high16 v11, 0x428c0000    # 70.0f

    const/high16 v12, 0x41a00000    # 20.0f

    const v9, 0x442a8000    # 682.0f

    const/high16 v10, 0x41500000    # 13.0f

    .line 2413
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2414
    new-instance v8, Lru/stalker/soc/MpLobby$TopBar$4;

    invoke-direct {v8, p0, v1, p1}, Lru/stalker/soc/MpLobby$TopBar$4;-><init>(Lru/stalker/soc/MpLobby$TopBar;Landroid/content/Context;Lru/stalker/soc/MpLobby;)V

    .line 2418
    new-instance p1, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lru/stalker/soc/MpLobby$TopBar$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/MpLobby$TopBar;)V

    invoke-virtual {v8, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v11, 0x41f00000    # 30.0f

    const/high16 v12, 0x41e00000    # 28.0f

    const v9, 0x443d8000    # 758.0f

    const/high16 v10, 0x41000000    # 8.0f

    .line 2419
    invoke-static/range {v7 .. v12}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 2420
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object p2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v0, -0x1ffafcfd

    const v1, 0x50303

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/MpLobby$TopBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method bind(Lorg/json/JSONObject;J)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    .line 2426
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->portrait:Lru/stalker/soc/MpLobby$Portrait;

    invoke-virtual {p0}, Lru/stalker/soc/MpLobby$TopBar;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lru/stalker/soc/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Lru/stalker/soc/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 2427
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->nick:Landroid/widget/TextView;

    const-string v1, "\u0413\u041e\u0421\u0422\u042c"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2428
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->lvl:Landroid/widget/TextView;

    const-string v1, "\u041d\u0415\u0422 \u041f\u0420\u041e\u0424\u0418\u041b\u042f"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2429
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->xp:Lru/stalker/soc/MpLobby$XpBar;

    iput v0, p1, Lru/stalker/soc/MpLobby$XpBar;->k:F

    goto :goto_0

    .line 2431
    :cond_0
    iget-object v3, p0, Lru/stalker/soc/MpLobby$TopBar;->portrait:Lru/stalker/soc/MpLobby$Portrait;

    invoke-virtual {p0}, Lru/stalker/soc/MpLobby$TopBar;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "portrait"

    invoke-virtual {p1, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v4, v5}, Lru/stalker/soc/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lru/stalker/soc/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 2432
    iget-object v1, p0, Lru/stalker/soc/MpLobby$TopBar;->nick:Landroid/widget/TextView;

    const-string v3, "nick"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2433
    const-string v1, "xp"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 2434
    invoke-static {p1}, Lru/stalker/soc/MpLobby;->level(Lorg/json/JSONObject;)I

    move-result p1

    .line 2435
    iget-object v1, p0, Lru/stalker/soc/MpLobby$TopBar;->lvl:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0420. "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2436
    invoke-static {p1}, Lru/stalker/soc/MpLobby;->levelStart(I)J

    move-result-wide v5

    add-int/2addr p1, v2

    invoke-static {p1}, Lru/stalker/soc/MpLobby;->levelStart(I)J

    move-result-wide v1

    .line 2437
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->xp:Lru/stalker/soc/MpLobby$XpBar;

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
    iput v8, p1, Lru/stalker/soc/MpLobby$XpBar;->k:F

    .line 2439
    :goto_0
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->xp:Lru/stalker/soc/MpLobby$XpBar;

    invoke-virtual {p1}, Lru/stalker/soc/MpLobby$XpBar;->invalidate()V

    .line 2440
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->coins:Landroid/widget/TextView;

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

.method bindRank(Lorg/json/JSONObject;)V
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 2445
    :cond_0
    const-string v1, "mp"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2446
    :goto_0
    const-string v1, ""

    if-nez p1, :cond_1

    .line 2447
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->rank:Lru/stalker/soc/MpHq$RankBadge;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lru/stalker/soc/MpHq$RankBadge;->setVisibility(I)V

    .line 2448
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->rankText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2449
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->rankSub:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2452
    :cond_1
    const-string v2, "points"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lru/stalker/soc/MpHq;->rankOf(J)I

    move-result v3

    .line 2453
    iget-object v4, p0, Lru/stalker/soc/MpLobby$TopBar;->rank:Lru/stalker/soc/MpHq$RankBadge;

    iput v3, v4, Lru/stalker/soc/MpHq$RankBadge;->idx:I

    .line 2454
    iget-object v4, p0, Lru/stalker/soc/MpLobby$TopBar;->rank:Lru/stalker/soc/MpHq$RankBadge;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lru/stalker/soc/MpHq$RankBadge;->setVisibility(I)V

    .line 2455
    iget-object v4, p0, Lru/stalker/soc/MpLobby$TopBar;->rank:Lru/stalker/soc/MpHq$RankBadge;

    invoke-virtual {v4}, Lru/stalker/soc/MpHq$RankBadge;->invalidate()V

    .line 2456
    iget-object v4, p0, Lru/stalker/soc/MpLobby$TopBar;->rankText:Landroid/widget/TextView;

    invoke-static {v3}, Lru/stalker/soc/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2457
    iget-object v4, p0, Lru/stalker/soc/MpLobby$TopBar;->rankText:Landroid/widget/TextView;

    invoke-static {v3}, Lru/stalker/soc/MpHq;->rankColor(I)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2458
    iget-object v3, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v3}, Lru/stalker/soc/MpLobby;->-$$Nest$fgethq(Lru/stalker/soc/MpLobby;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgethq(Lru/stalker/soc/MpLobby;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "myWeek"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2459
    :goto_1
    iget-object v3, p0, Lru/stalker/soc/MpLobby$TopBar;->rankSub:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lru/stalker/soc/MpHq;->num(J)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_3

    const-string v1, "place"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  #"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u041d\u0415\u0414\u0415\u041b\u0418"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u041e\u0427\u041a. \u0411\u041e\u042f"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-soc-MpLobby$TopBar(Landroid/view/View;)V
    .locals 0

    .line 2380
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-virtual {p1}, Lru/stalker/soc/MpLobby;->back()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {p1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgethost(Lru/stalker/soc/MpLobby;)Lru/stalker/soc/MpLobby$Host;

    move-result-object p1

    invoke-interface {p1}, Lru/stalker/soc/MpLobby$Host;->back()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-soc-MpLobby$TopBar(Landroid/view/View;)V
    .locals 1

    .line 2383
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lru/stalker/soc/MpLobby;->-$$Nest$mselectTab(Lru/stalker/soc/MpLobby;I)V

    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {p1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgethub(Lru/stalker/soc/MpLobby;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-static {p1, v0}, Lru/stalker/soc/MpLobby;->-$$Nest$mshow(Lru/stalker/soc/MpLobby;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-soc-MpLobby$TopBar(Landroid/view/View;)V
    .locals 2

    .line 2404
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {p1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetme(Lru/stalker/soc/MpLobby;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {p1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetme(Lru/stalker/soc/MpLobby;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetfighter(Lru/stalker/soc/MpLobby;)Lru/stalker/soc/MpHq$FighterPlate;

    move-result-object v1

    iget-object v1, v1, Lru/stalker/soc/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    invoke-static {p1, v0, v1}, Lru/stalker/soc/MpLobby;->-$$Nest$mshowCard(Lru/stalker/soc/MpLobby;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-soc-MpLobby$TopBar(Landroid/view/View;)V
    .locals 0

    .line 2418
    iget-object p1, p0, Lru/stalker/soc/MpLobby$TopBar;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {p1}, Lru/stalker/soc/MpLobby;->-$$Nest$fgethost(Lru/stalker/soc/MpLobby;)Lru/stalker/soc/MpLobby$Host;

    move-result-object p1

    invoke-interface {p1}, Lru/stalker/soc/MpLobby$Host;->openSettings()V

    return-void
.end method
