.class final Lru/stalker/soc/LivePage$BoldFace;
.super Landroid/text/style/MetricAffectingSpan;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/LivePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BoldFace"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 740
    invoke-direct {p0}, Landroid/text/style/MetricAffectingSpan;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/soc/LivePage-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LivePage$BoldFace;-><init>()V

    return-void
.end method


# virtual methods
.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 741
    sget-object v0, Lru/stalker/soc/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .locals 1

    .line 742
    sget-object v0, Lru/stalker/soc/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method
