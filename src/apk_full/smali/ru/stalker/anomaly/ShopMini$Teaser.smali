.class final Lru/stalker/anomaly/ShopMini$Teaser;
.super Landroid/view/View;
.source "ShopMini.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopMini;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Teaser"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ShopMini$Teaser$Source;,
        Lru/stalker/anomaly/ShopMini$Teaser$OnPick;
    }
.end annotation


# static fields
.field private static final SHOW_MS:J = 0xfa0L


# instance fields
.field private final anim:Landroid/animation/ValueAnimator;

.field private idx:I

.field private key:Ljava/lang/String;

.field private final onPick:Lru/stalker/anomaly/ShopMini$Teaser$OnPick;

.field private final paint:Landroid/graphics/Paint;

.field private phase:F

.field private picks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopMini$Pick;",
            ">;"
        }
    .end annotation
.end field

.field private final rf:Landroid/graphics/RectF;

.field private running:Z

.field private shownAt:J

.field private final src:Lru/stalker/anomaly/ShopMini$Teaser$Source;

.field private final tick:Ljava/lang/Runnable;

.field private final tp:Landroid/text/TextPaint;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetpicks(Lru/stalker/anomaly/ShopMini$Teaser;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/anomaly/ShopMini$Teaser;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshownAt(Lru/stalker/anomaly/ShopMini$Teaser;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->shownAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/ShopMini$Teaser;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnext(Lru/stalker/anomaly/ShopMini$Teaser;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->next()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lru/stalker/anomaly/ShopMini$Teaser;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->refresh()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/ShopMini$Teaser$Source;Lru/stalker/anomaly/ShopMini$Teaser$OnPick;)V
    .locals 1

    .line 159
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 146
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->ui:Landroid/os/Handler;

    .line 147
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    .line 148
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    .line 149
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    .line 151
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    .line 152
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->key:Ljava/lang/String;

    .line 219
    new-instance p1, Lru/stalker/anomaly/ShopMini$Teaser$1;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/ShopMini$Teaser$1;-><init>(Lru/stalker/anomaly/ShopMini$Teaser;)V

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->tick:Ljava/lang/Runnable;

    .line 160
    iput-object p2, p0, Lru/stalker/anomaly/ShopMini$Teaser;->src:Lru/stalker/anomaly/ShopMini$Teaser$Source;

    .line 161
    iput-object p3, p0, Lru/stalker/anomaly/ShopMini$Teaser;->onPick:Lru/stalker/anomaly/ShopMini$Teaser$OnPick;

    .line 162
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopMini$Teaser;->setClickable(Z)V

    .line 163
    new-instance p1, Lru/stalker/anomaly/ShopMini$Teaser$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p3}, Lru/stalker/anomaly/ShopMini$Teaser$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ShopMini$Teaser;Lru/stalker/anomaly/ShopMini$Teaser$OnPick;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ShopMini$Teaser;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x2

    .line 167
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 p2, 0x960

    .line 168
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 p2, -0x1

    .line 169
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    const/4 p2, 0x0

    .line 170
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 171
    new-instance p2, Lru/stalker/anomaly/ShopMini$Teaser$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ShopMini$Teaser$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ShopMini$Teaser;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const/16 p1, 0x8

    .line 175
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ShopMini$Teaser;->setVisibility(I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static blend(IIF)I
    .locals 7

    ushr-int/lit8 v0, p0, 0x18

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p0, p0, 0xff

    ushr-int/lit8 v3, p1, 0x18

    shr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v5, p1, 0x8

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v6, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr v6, v0

    .line 344
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    int-to-float v3, v1

    sub-int/2addr v4, v1

    int-to-float v1, v4

    mul-float/2addr v1, p2

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    int-to-float v1, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 345
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method private static lighten(I)I
    .locals 3

    shr-int/lit8 v0, p0, 0x10

    const/16 v1, 0xff

    and-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x28

    .line 337
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    shr-int/lit8 v2, p0, 0x8

    and-int/2addr v2, v1

    add-int/lit8 v2, v2, 0x28

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    and-int/2addr p0, v1

    add-int/lit8 p0, p0, 0x28

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/high16 v1, -0x1000000

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    or-int/2addr v0, v1

    or-int/2addr p0, v0

    return p0
.end method

.method private next()V
    .locals 3

    .line 229
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->shownAt:J

    .line 230
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 231
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v1

    neg-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaa

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/ShopMini$Teaser$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/ShopMini$Teaser$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopMini$Teaser;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private px(F)F
    .locals 1

    .line 348
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private refresh()V
    .locals 5

    .line 198
    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->src:Lru/stalker/anomaly/ShopMini$Teaser$Source;

    invoke-interface {v0}, Lru/stalker/anomaly/ShopMini$Teaser$Source;->host()Lru/stalker/anomaly/ShopMini$Host;

    move-result-object v0

    if-nez v0, :cond_0

    .line 199
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lru/stalker/anomaly/ShopMini;->build(Landroid/content/Context;Lru/stalker/anomaly/ShopMini$Host;)Ljava/util/List;

    move-result-object v0

    .line 200
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 201
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopMini$Pick;

    iget-object v4, v3, Lru/stalker/anomaly/ShopMini$Pick;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v4, v4, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x3a

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lru/stalker/anomaly/ShopMini$Pick;->price()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x3b

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 202
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/ShopMini$Teaser;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 203
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->cur()Lru/stalker/anomaly/ShopMini$Pick;

    move-result-object v2

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->cur()Lru/stalker/anomaly/ShopMini$Pick;

    move-result-object v2

    iget-object v2, v2, Lru/stalker/anomaly/ShopMini$Pick;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    .line 204
    :goto_2
    iput-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    .line 205
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->key:Ljava/lang/String;

    const/4 v0, 0x0

    .line 206
    iput v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->idx:I

    move v1, v0

    .line 207
    :goto_3
    iget-object v3, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_4

    iget-object v3, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopMini$Pick;

    iget-object v3, v3, Lru/stalker/anomaly/ShopMini$Pick;->it:Lru/stalker/anomaly/ShopPage$Item;

    iget-object v3, v3, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iput v1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->idx:I

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 208
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->shownAt:J

    .line 209
    iget-object v1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 210
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_5

    .line 211
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopMini$Teaser;->setVisibility(I)V

    const/4 v0, 0x0

    .line 212
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopMini$Teaser;->setAlpha(F)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 213
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v1

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ShopMini$Teaser;->setTranslationY(F)V

    .line 214
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_5
    if-eqz v1, :cond_6

    const/16 v0, 0x8

    .line 215
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopMini$Teaser;->setVisibility(I)V

    :cond_6
    return-void
.end method


# virtual methods
.method cur()Lru/stalker/anomaly/ShopMini$Pick;
    .locals 2

    .line 178
    iget v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->idx:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->idx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ShopMini$Pick;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-ShopMini$Teaser(Lru/stalker/anomaly/ShopMini$Teaser$OnPick;Landroid/view/View;)V
    .locals 0

    .line 164
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->cur()Lru/stalker/anomaly/ShopMini$Pick;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 165
    invoke-interface {p1, p2}, Lru/stalker/anomaly/ShopMini$Teaser$OnPick;->open(Lru/stalker/anomaly/ShopMini$Pick;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-ShopMini$Teaser(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 172
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->phase:F

    .line 173
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->invalidate()V

    return-void
.end method

.method synthetic lambda$next$2$ru-stalker-anomaly-ShopMini$Teaser()V
    .locals 3

    .line 232
    iget v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->idx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->idx:I

    const/high16 v0, 0x41900000    # 18.0f

    .line 233
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v0

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ShopMini$Teaser;->setTranslationX(F)V

    .line 234
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xe6

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 239
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->cur()Lru/stalker/anomaly/ShopMini$Pick;

    move-result-object v7

    if-nez v7, :cond_0

    goto/16 :goto_2

    .line 241
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->getHeight()I

    move-result v3

    int-to-float v12, v3

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    .line 243
    iget-object v5, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v8

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v9

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v10

    sub-float v10, v2, v10

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v11

    sub-float v11, v12, v11

    invoke-virtual {v5, v8, v9, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 244
    iget-object v5, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    const v14, -0xdf1f2f7

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v13, -0xddbe3eb

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 245
    iget-object v5, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 246
    iget-object v5, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 247
    iget v5, v0, Lru/stalker/anomaly/ShopMini$Teaser;->phase:F

    float-to-double v9, v5

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v9, v13

    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    mul-double/2addr v9, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v5, v9

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v5, v9

    add-float/2addr v5, v9

    .line 248
    iget-object v9, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 249
    iget-object v9, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v11

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 250
    iget-object v9, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    const v11, 0x66a89f86

    move-wide/from16 v17, v13

    iget v13, v7, Lru/stalker/anomaly/ShopMini$Pick;->color:I

    invoke-static {v11, v13, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->blend(IIF)I

    move-result v5

    invoke-virtual {v9, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 251
    iget-object v5, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 252
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 254
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    sub-float v4, v12, v4

    .line 255
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v11

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v13

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v14

    const/high16 v19, 0x3fa00000    # 1.25f

    mul-float v19, v19, v4

    add-float v14, v14, v19

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v19

    add-float v4, v19, v4

    invoke-direct {v5, v11, v13, v14, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 256
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/RadialGradient;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v20

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v21

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v11

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const v13, 0x3f19999a    # 0.6f

    mul-float v22, v11, v13

    iget v11, v7, Lru/stalker/anomaly/ShopMini$Pick;->color:I

    const v13, 0xffffff

    and-int/2addr v11, v13

    const/high16 v14, 0x55000000

    or-int v23, v11, v14

    iget v11, v7, Lru/stalker/anomaly/ShopMini$Pick;->color:I

    and-int v24, v11, v13

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v11, v19

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 258
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 259
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 260
    iget v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->phase:F

    float-to-double v13, v4

    mul-double v13, v13, v17

    mul-double/2addr v13, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v4, v13

    invoke-direct {v0, v10}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v10

    mul-float/2addr v4, v10

    .line 261
    new-instance v10, Landroid/graphics/RectF;

    iget v11, v5, Landroid/graphics/RectF;->left:F

    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v14

    add-float/2addr v11, v14

    iget v14, v5, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v13}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v19

    add-float v14, v14, v19

    add-float/2addr v14, v4

    move-wide/from16 v19, v15

    iget v15, v5, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v13}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v16

    sub-float v15, v15, v16

    move/from16 v16, v6

    iget v6, v5, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v13}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v21

    sub-float v6, v6, v21

    add-float/2addr v6, v4

    invoke-direct {v10, v11, v14, v15, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 262
    iget-object v4, v7, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1

    .line 263
    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v6, v7, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v6

    iget-object v11, v7, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v6, v11

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 264
    iget-object v6, v7, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    iget-object v11, v7, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v4

    .line 265
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    div-float/2addr v6, v13

    sub-float/2addr v14, v6

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    div-float/2addr v11, v13

    sub-float/2addr v15, v11

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v21

    add-float v6, v21, v6

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    add-float/2addr v10, v11

    invoke-virtual {v4, v14, v15, v6, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 266
    iget-object v4, v7, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    iget-object v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v8, v6, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 268
    :cond_1
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->src:Lru/stalker/anomaly/ShopMini$Teaser$Source;

    invoke-interface {v4}, Lru/stalker/anomaly/ShopMini$Teaser$Source;->host()Lru/stalker/anomaly/ShopMini$Host;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 269
    iget-object v6, v7, Lru/stalker/anomaly/ShopMini$Pick;->it:Lru/stalker/anomaly/ShopPage$Item;

    invoke-interface {v4, v1, v6, v10}, Lru/stalker/anomaly/ShopMini$Host;->drawItem(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;Landroid/graphics/RectF;)V

    .line 271
    :cond_2
    :goto_0
    iget v4, v5, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v6

    add-float v10, v4, v6

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    sub-float v11, v2, v4

    .line 273
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 274
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41180000    # 9.5f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 275
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    iget-object v4, v7, Lru/stalker/anomaly/ShopMini$Pick;->badge:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    invoke-direct {v0, v3}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    add-float/2addr v2, v4

    const/high16 v4, 0x41700000    # 15.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v5

    .line 276
    iget v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->phase:F

    float-to-double v14, v6

    mul-double v14, v14, v17

    mul-double v14, v14, v19

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    move/from16 v17, v5

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, v5

    add-float v4, v4, v16

    .line 277
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v5, 0x40c00000    # 6.0f

    .line 278
    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v14

    div-float v15, v17, v13

    add-float/2addr v14, v15

    invoke-virtual {v1, v4, v4, v10, v14}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 279
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v14

    add-float/2addr v2, v10

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v15

    add-float v15, v15, v17

    invoke-virtual {v4, v10, v14, v2, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 280
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v14, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->bottom:F

    iget v15, v7, Lru/stalker/anomaly/ShopMini$Pick;->color:I

    invoke-static {v15}, Lru/stalker/anomaly/ShopMini$Teaser;->lighten(I)I

    move-result v22

    iget v15, v7, Lru/stalker/anomaly/ShopMini$Pick;->color:I

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    move/from16 v19, v4

    move/from16 v21, v14

    move/from16 v23, v15

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v17

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 281
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v14

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v15

    iget-object v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v14, v15, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 282
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 283
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const v6, -0xebf2fb

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 284
    iget-object v2, v7, Lru/stalker/anomaly/ShopMini$Pick;->badge:Ljava/lang/String;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v6

    add-float/2addr v6, v10

    iget-object v8, v0, Lru/stalker/anomaly/ShopMini$Teaser;->rf:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    iget-object v14, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v14}, Landroid/text/TextPaint;->ascent()F

    move-result v14

    iget-object v15, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v15}, Landroid/text/TextPaint;->descent()F

    move-result v15

    add-float/2addr v14, v15

    div-float/2addr v14, v13

    sub-float/2addr v8, v14

    iget-object v14, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v6, v8, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 285
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 287
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 288
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41480000    # 12.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 289
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const v6, -0xc183a

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    sub-float v8, v11, v10

    .line 290
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v6, 0xa

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v21

    .line 291
    new-instance v18, Landroid/text/StaticLayout;

    invoke-virtual {v7}, Lru/stalker/anomaly/ShopMini$Pick;->name()Ljava/lang/String;

    move-result-object v19

    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    sget-object v22, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v23, 0x3f733333    # 0.95f

    move-object/from16 v20, v2

    invoke-direct/range {v18 .. v25}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    move/from16 v2, v21

    .line 292
    invoke-virtual/range {v18 .. v18}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v6

    const/4 v14, 0x2

    invoke-static {v14, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 293
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v15, 0x41c80000    # 25.0f

    .line 294
    invoke-direct {v0, v15}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v15

    invoke-virtual {v1, v10, v15}, Landroid/graphics/Canvas;->translate(FF)V

    .line 295
    invoke-virtual/range {v18 .. v18}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v15

    if-le v15, v14, :cond_3

    .line 296
    invoke-virtual {v7}, Lru/stalker/anomaly/ShopMini$Pick;->name()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    int-to-float v13, v2

    const v18, 0x3feccccd    # 1.85f

    mul-float v13, v13, v18

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v14, v15, v13, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v19

    .line 297
    new-instance v18, Landroid/text/StaticLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    sget-object v22, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v23, 0x3f733333    # 0.95f

    move/from16 v21, v2

    move-object/from16 v20, v4

    invoke-direct/range {v18 .. v25}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    :cond_3
    move-object/from16 v4, v18

    const/4 v13, 0x1

    sub-int/2addr v6, v13

    .line 299
    invoke-virtual {v4, v6}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v6

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v14, v2, v6}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 300
    invoke-virtual {v4, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 301
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 303
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v2

    sub-float v14, v12, v2

    .line 304
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v3

    add-float/2addr v3, v10

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    sub-float v4, v14, v4

    const/high16 v6, 0x40d00000    # 6.5f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v6

    invoke-static {v1, v2, v3, v4, v6}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 305
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 306
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const v3, -0x85ba0

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 307
    invoke-virtual {v7}, Lru/stalker/anomaly/ShopMini$Pick;->price()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    .line 308
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    add-float/2addr v4, v10

    iget-object v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v4, v14, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 309
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v3

    add-float/2addr v3, v10

    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v3, v2

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v2

    add-float/2addr v2, v3

    .line 310
    invoke-virtual {v7}, Lru/stalker/anomaly/ShopMini$Pick;->old()I

    move-result v3

    .line 311
    invoke-virtual {v7}, Lru/stalker/anomaly/ShopMini$Pick;->price()I

    move-result v4

    const/high16 v9, 0x41300000    # 11.0f

    if-le v3, v4, :cond_4

    .line 312
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 313
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 314
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const v5, -0x737d90

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    int-to-long v3, v3

    .line 315
    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    .line 316
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v14, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 317
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 318
    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    move/from16 v5, v16

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 319
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v6

    sub-float v6, v14, v6

    iget-object v15, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v15, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, v2

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v4

    sub-float v4, v14, v4

    move v5, v4

    move v4, v3

    move v3, v6

    iget-object v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    move/from16 v15, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_4
    move/from16 v15, v16

    .line 321
    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 322
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 323
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const v3, -0x167ed4

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 325
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    const-string v3, "\u041a\u0423\u041f\u0418\u0422\u042c \u203a"

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v2, v11, v2

    iget-object v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v14, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 327
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->picks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v13, :cond_5

    .line 328
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lru/stalker/anomaly/ShopMini$Teaser;->shownAt:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x457a0000    # 4000.0f

    div-float/2addr v2, v3

    invoke-static {v15, v2}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 329
    iget-object v2, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v13, 0x40400000    # 3.0f

    .line 330
    invoke-direct {v0, v13}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v2

    sub-float v3, v12, v2

    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v2

    sub-float v5, v12, v2

    iget-object v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    move v2, v10

    move v4, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 331
    iget-object v1, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    iget v3, v7, Lru/stalker/anomaly/ShopMini$Pick;->color:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 332
    invoke-direct {v0, v13}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v1

    sub-float v3, v12, v1

    mul-float/2addr v8, v9

    add-float v4, v2, v8

    invoke-direct {v0, v14}, Lru/stalker/anomaly/ShopMini$Teaser;->px(F)F

    move-result v1

    sub-float v5, v12, v1

    iget-object v6, v0, Lru/stalker/anomaly/ShopMini$Teaser;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_5
    :goto_2
    return-void
.end method

.method setRunning(Z)V
    .locals 3

    .line 182
    iget-boolean v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->running:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 183
    :cond_0
    iput-boolean p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->running:Z

    .line 184
    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_2

    .line 186
    invoke-direct {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->refresh()V

    .line 187
    iget-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 188
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser;->tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 190
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 191
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopMini$Teaser;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 p1, 0x8

    .line 192
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ShopMini$Teaser;->setVisibility(I)V

    .line 193
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser;->key:Ljava/lang/String;

    return-void
.end method
