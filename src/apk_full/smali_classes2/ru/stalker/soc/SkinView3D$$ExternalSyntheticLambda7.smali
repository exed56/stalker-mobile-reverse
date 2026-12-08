.class public final synthetic Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SkinView3D;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SkinView3D;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;->f$0:Lru/stalker/soc/SkinView3D;

    iput-object p2, p0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 12

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;->f$0:Lru/stalker/soc/SkinView3D;

    iget-object v1, p0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;->f$2:Landroid/widget/TextView;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-virtual/range {v0 .. v11}, Lru/stalker/soc/SkinView3D;->lambda$new$6$ru-stalker-soc-SkinView3D(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;IIIIIIII)V

    return-void
.end method
