.class final Lru/stalker/hub/HubActivity$Pill;
.super Landroid/widget/LinearLayout;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Pill"
.end annotation


# static fields
.field static final GOOGLE:I = 0x2

.field static final SITE:I = 0x3

.field static final TG:I = 0x1

.field static final VK:I


# instance fields
.field private final label:Landroid/widget/TextView;

.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;ILjava/lang/String;)V
    .locals 5

    .line 1597
    iput-object p1, p0, Lru/stalker/hub/HubActivity$Pill;->this$0:Lru/stalker/hub/HubActivity;

    .line 1598
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 1599
    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity$Pill;->setOrientation(I)V

    const/16 v1, 0x10

    .line 1600
    invoke-virtual {p0, v1}, Lru/stalker/hub/HubActivity$Pill;->setGravity(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 1601
    invoke-static {p1, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {p1, v3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v3

    invoke-virtual {p0, v2, v0, v3, v0}, Lru/stalker/hub/HubActivity$Pill;->setPadding(IIII)V

    .line 1602
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0x4cf5f2f6

    .line 1603
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 1604
    invoke-static {p1, v2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1605
    invoke-static {p1, v2}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const v4, 0x40ffffff    # 7.9999995f

    invoke-virtual {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1606
    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity$Pill;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1607
    new-instance v0, Lru/stalker/hub/HubActivity$Brand;

    invoke-direct {v0, p1, p2, p3}, Lru/stalker/hub/HubActivity$Brand;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;I)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x41a80000    # 21.0f

    invoke-static {p1, p3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result v2

    invoke-static {p1, p3}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p3

    invoke-direct {p2, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p2}, Lru/stalker/hub/HubActivity$Pill;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const p2, -0x171b28

    .line 1608
    invoke-static {}, Lru/stalker/hub/HubActivity;->-$$Nest$sfgetCOND()Landroid/graphics/Typeface;

    move-result-object p3

    const/high16 v0, 0x41280000    # 10.5f

    invoke-static {p1, v0, p2, p3}, Lru/stalker/hub/HubActivity;->-$$Nest$mtext(Lru/stalker/hub/HubActivity;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/hub/HubActivity$Pill;->label:Landroid/widget/TextView;

    .line 1609
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, 0x3d4ccccd    # 0.05f

    .line 1610
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1611
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1612
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x2

    invoke-direct {p3, p4, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1613
    invoke-static {p1, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$mu(Lru/stalker/hub/HubActivity;F)I

    move-result p1

    iput p1, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1614
    invoke-virtual {p0, p2, p3}, Lru/stalker/hub/HubActivity$Pill;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method setText(Ljava/lang/String;)V
    .locals 1

    .line 1617
    iget-object v0, p0, Lru/stalker/hub/HubActivity$Pill;->label:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
