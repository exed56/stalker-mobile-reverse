.class final Lru/stalker/soc/ShopPage$Row;
.super Ljava/lang/Object;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Row"
.end annotation


# instance fields
.field final color:I

.field final frac:F

.field final label:Ljava/lang/String;

.field final value:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;FI)V
    .locals 0

    .line 2556
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2557
    iput-object p1, p0, Lru/stalker/soc/ShopPage$Row;->label:Ljava/lang/String;

    .line 2558
    iput-object p2, p0, Lru/stalker/soc/ShopPage$Row;->value:Ljava/lang/String;

    .line 2559
    iput p3, p0, Lru/stalker/soc/ShopPage$Row;->frac:F

    .line 2560
    iput p4, p0, Lru/stalker/soc/ShopPage$Row;->color:I

    return-void
.end method
