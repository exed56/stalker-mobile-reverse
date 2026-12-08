.class Lru/stalker/ts/ShopPage$8;
.super Landroid/graphics/drawable/GradientDrawable;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/ShopPage;->openCustom()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/ts/ShopPage;Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
    .locals 0

    .line 2425
    iput-object p1, p0, Lru/stalker/ts/ShopPage$8;->this$0:Lru/stalker/ts/ShopPage;

    invoke-direct {p0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 2426
    invoke-static {p1, p2}, Lru/stalker/ts/ShopPage;->-$$Nest$mpx(Lru/stalker/ts/ShopPage;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lru/stalker/ts/ShopPage$8;->setCornerRadius(F)V

    return-void
.end method
