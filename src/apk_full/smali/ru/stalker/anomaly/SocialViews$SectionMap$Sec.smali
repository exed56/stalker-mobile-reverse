.class final Lru/stalker/anomaly/SocialViews$SectionMap$Sec;
.super Ljava/lang/Object;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews$SectionMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sec"
.end annotation


# instance fields
.field final game:Ljava/lang/String;

.field final level:Ljava/lang/String;

.field final point:Z

.field final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;FFFF)V
    .locals 0

    .line 1235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1236
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    .line 1237
    iput-object p2, p0, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    const/4 p1, 0x0

    cmpg-float p1, p5, p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1238
    :goto_0
    iput-boolean p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    if-eqz p1, :cond_1

    move p5, p3

    move p6, p4

    .line 1241
    :cond_1
    const-string p1, "cop"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    new-instance p1, Landroid/graphics/RectF;

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float p6, p2, p6

    sub-float/2addr p2, p4

    invoke-direct {p1, p6, p3, p2, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_1

    :cond_2
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1, p3, p4, p5, p6}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_1
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    return-void
.end method
