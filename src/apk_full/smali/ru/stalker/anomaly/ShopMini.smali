.class final Lru/stalker/anomaly/ShopMini;
.super Ljava/lang/Object;
.source "ShopMini.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ShopMini$Host;,
        Lru/stalker/anomaly/ShopMini$Pick;,
        Lru/stalker/anomaly/ShopMini$Teaser;
    }
.end annotation


# static fields
.field static final AMBER:I = -0x167ed4

.field static final AMBER_HI:I = -0x85ba0

.field static final KIT:I = -0x85ba0

.field static final MAX:I = 0x8

.field static final NEW:I = -0xc03740

.field static final RARE:I = -0xa4576

.field static final RED:I = -0x1aacc3

.field static final TOP:I = -0x85c4


# direct methods
.method constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/List;Ljava/util/Set;Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)Lru/stalker/anomaly/ShopMini$Pick;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopMini$Pick;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lru/stalker/anomaly/ShopPage$Item;",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            "Ljava/lang/String;",
            "I)",
            "Lru/stalker/anomaly/ShopMini$Pick;"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 122
    iget-object v0, p2, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    iget-object v0, p2, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 124
    new-instance p1, Lru/stalker/anomaly/ShopMini$Pick;

    invoke-direct {p1, p2, p3, p4, p5}, Lru/stalker/anomaly/ShopMini$Pick;-><init>(Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)V

    .line 125
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static build(Landroid/content/Context;Lru/stalker/anomaly/ShopMini$Host;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lru/stalker/anomaly/ShopMini$Host;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopMini$Pick;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    invoke-interface {p1}, Lru/stalker/anomaly/ShopMini$Host;->priced()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_14

    .line 78
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    invoke-interface {p1}, Lru/stalker/anomaly/ShopMini$Host;->ready()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_c

    .line 79
    :cond_0
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 80
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-lez v3, :cond_1

    iget-object v2, v2, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v7, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 81
    :cond_2
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 82
    invoke-interface {p1}, Lru/stalker/anomaly/ShopMini$Host;->hit()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 83
    invoke-interface {v7, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1, v2}, Lru/stalker/anomaly/ShopMini$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v2

    const-string v4, "\u0425\u0418\u0422 \u0414\u041d\u042f"

    const v5, -0x1aacc3

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/ShopMini;->add(Ljava/util/List;Ljava/util/Set;Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)Lru/stalker/anomaly/ShopMini$Pick;

    .line 84
    :cond_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 85
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ShopPage$Item;

    iget v5, v4, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget v8, v4, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-le v5, v8, :cond_4

    iget v5, v4, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-lez v5, :cond_4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 86
    :cond_5
    new-instance v3, Lru/stalker/anomaly/ShopMini$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lru/stalker/anomaly/ShopMini$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 87
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v9, "%"

    if-eqz v2, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ShopPage$Item;

    .line 88
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x4

    if-lt v3, v4, :cond_6

    goto :goto_3

    .line 89
    :cond_6
    iget v3, v2, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget v4, v2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    iget v4, v2, Lru/stalker/anomaly/ShopPage$Item;->old:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0421\u041a\u0418\u0414\u041a\u0410 \u2212"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v5, -0x1aacc3

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/ShopMini;->add(Ljava/util/List;Ljava/util/Set;Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)Lru/stalker/anomaly/ShopMini$Pick;

    goto :goto_2

    .line 91
    :cond_7
    :goto_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p1}, Lru/stalker/anomaly/ShopMini$Host;->kits()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 92
    new-instance v3, Lru/stalker/anomaly/ShopMini$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lru/stalker/anomaly/ShopMini$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 94
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v10, 0x0

    move v11, v10

    :cond_8
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lru/stalker/anomaly/ShopHome$Offer;

    const/4 v2, 0x2

    if-ge v11, v2, :cond_d

    .line 95
    iget v2, v3, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    if-gtz v2, :cond_9

    goto :goto_7

    .line 96
    :cond_9
    invoke-interface {p1, v3}, Lru/stalker/anomaly/ShopMini$Host;->offerItem(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v2

    if-nez v2, :cond_a

    goto :goto_4

    .line 98
    :cond_a
    invoke-virtual {v3}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v4

    if-lez v4, :cond_b

    invoke-virtual {v3}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v12, "\u041d\u0410\u0411\u041e\u0420 \u2212"

    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_b
    const-string v4, "\u0412\u042b\u0413\u041e\u0414\u041d\u042b\u0419 \u041d\u0410\u0411\u041e\u0420"

    :goto_5
    const v5, -0x85ba0

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/ShopMini;->add(Ljava/util/List;Ljava/util/Set;Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)Lru/stalker/anomaly/ShopMini$Pick;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 100
    iget-object v4, v3, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    if-nez v4, :cond_c

    const/4 v3, 0x0

    goto :goto_6

    :cond_c
    iget-object v3, v3, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    invoke-static {p0, v3}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_6
    iput-object v3, v2, Lru/stalker/anomaly/ShopMini$Pick;->art:Landroid/graphics/Bitmap;

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 105
    :cond_d
    :goto_7
    invoke-interface {p1}, Lru/stalker/anomaly/ShopMini$Host;->popular()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v8, 0x8

    if-eqz v2, :cond_10

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 106
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v8, :cond_e

    goto :goto_9

    .line 107
    :cond_e
    invoke-interface {v7, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    goto :goto_8

    :cond_f
    add-int/lit8 v10, v10, 0x1

    .line 109
    invoke-interface {p1, v2}, Lru/stalker/anomaly/ShopMini$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0425\u0418\u0422 \u041f\u0420\u041e\u0414\u0410\u0416 \u2116"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v5, -0x85c4

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/ShopMini;->add(Ljava/util/List;Ljava/util/Set;Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)Lru/stalker/anomaly/ShopMini$Pick;

    goto :goto_8

    .line 111
    :cond_10
    :goto_9
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 112
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_11
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ShopPage$Item;

    iget v3, v2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-lez v3, :cond_11

    invoke-virtual {v2}, Lru/stalker/anomaly/ShopPage$Item;->special()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 113
    :cond_12
    new-instance p1, Lru/stalker/anomaly/ShopMini$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lru/stalker/anomaly/ShopMini$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 114
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lru/stalker/anomaly/ShopPage$Item;

    .line 115
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lt p1, v8, :cond_13

    goto :goto_c

    .line 116
    :cond_13
    const-string v4, "\u0420\u0415\u0414\u041a\u041e\u0415"

    const v5, -0xa4576

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/ShopMini;->add(Ljava/util/List;Ljava/util/Set;Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/String;I)Lru/stalker/anomaly/ShopMini$Pick;

    goto :goto_b

    :cond_14
    :goto_c
    return-object v0
.end method

.method static synthetic lambda$build$0(Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopPage$Item;)I
    .locals 2

    .line 86
    iget v0, p1, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget v1, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget p1, p1, Lru/stalker/anomaly/ShopPage$Item;->old:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget p1, p0, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget v1, p0, Lru/stalker/anomaly/ShopPage$Item;->price:I

    sub-int/2addr p1, v1

    int-to-float p1, p1

    iget p0, p0, Lru/stalker/anomaly/ShopPage$Item;->old:I

    int-to-float p0, p0

    div-float/2addr p1, p0

    invoke-static {v0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$build$1(Lru/stalker/anomaly/ShopHome$Offer;Lru/stalker/anomaly/ShopHome$Offer;)I
    .locals 0

    .line 92
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$build$2(Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopPage$Item;)I
    .locals 0

    .line 113
    iget p1, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    iget p0, p0, Lru/stalker/anomaly/ShopPage$Item;->price:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method
