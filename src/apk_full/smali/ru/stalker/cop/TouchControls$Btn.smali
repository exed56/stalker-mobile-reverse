.class final Lru/stalker/cop/TouchControls$Btn;
.super Ljava/lang/Object;
.source "TouchControls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Btn"
.end annotation


# instance fields
.field caption:Ljava/lang/String;

.field contents:[Ljava/lang/String;

.field copyOf:Ljava/lang/String;

.field count:I

.field cx:F

.field cy:F

.field defContents:[Ljava/lang/String;

.field final defVisible:Z

.field emptyText:Ljava/lang/String;

.field final fr:F

.field final fromBottom:Z

.field final fromRight:Z

.field final fx:F

.field fxw:F

.field final fy:F

.field glyph:Landroid/graphics/drawable/Drawable;

.field icon:Landroid/graphics/Bitmap;

.field final id:Ljava/lang/String;

.field items:Ljava/lang/String;

.field final key:I

.field label:Ljava/lang/String;

.field moved:Z

.field on:Z

.field op:F

.field pill:Z

.field pillW:F

.field pointer:I

.field qslot:I

.field r:F

.field shortName:Ljava/lang/String;

.field showLabel:Z

.field slot:I

.field slotAmmo:Ljava/lang/String;

.field slotKnown:Z

.field slotName:Ljava/lang/String;

.field sz:F

.field final synthetic this$0:Lru/stalker/cop/TouchControls;

.field title:Ljava/lang/String;

.field final type:I

.field visible:Z

.field x:F

.field y:F


# direct methods
.method constructor <init>(Lru/stalker/cop/TouchControls;Ljava/lang/String;Ljava/lang/String;IIZFZFFZ)V
    .locals 1

    .line 158
    iput-object p1, p0, Lru/stalker/cop/TouchControls$Btn;->this$0:Lru/stalker/cop/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 138
    iput p1, p0, Lru/stalker/cop/TouchControls$Btn;->sz:F

    const/high16 v0, -0x40800000    # -1.0f

    .line 139
    iput v0, p0, Lru/stalker/cop/TouchControls$Btn;->fxw:F

    const/4 v0, -0x1

    .line 141
    iput v0, p0, Lru/stalker/cop/TouchControls$Btn;->pointer:I

    .line 145
    iput v0, p0, Lru/stalker/cop/TouchControls$Btn;->count:I

    .line 149
    iput p1, p0, Lru/stalker/cop/TouchControls$Btn;->op:F

    .line 153
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/cop/TouchControls$Btn;->slotName:Ljava/lang/String;

    iput-object p1, p0, Lru/stalker/cop/TouchControls$Btn;->slotAmmo:Ljava/lang/String;

    .line 159
    iput-object p2, p0, Lru/stalker/cop/TouchControls$Btn;->id:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/TouchControls$Btn;->label:Ljava/lang/String;

    iput p4, p0, Lru/stalker/cop/TouchControls$Btn;->key:I

    iput p5, p0, Lru/stalker/cop/TouchControls$Btn;->type:I

    .line 160
    iput-boolean p6, p0, Lru/stalker/cop/TouchControls$Btn;->fromRight:Z

    iput p7, p0, Lru/stalker/cop/TouchControls$Btn;->fx:F

    iput-boolean p8, p0, Lru/stalker/cop/TouchControls$Btn;->fromBottom:Z

    iput p9, p0, Lru/stalker/cop/TouchControls$Btn;->fy:F

    iput p10, p0, Lru/stalker/cop/TouchControls$Btn;->fr:F

    .line 161
    iput-boolean p11, p0, Lru/stalker/cop/TouchControls$Btn;->visible:Z

    iput-boolean p11, p0, Lru/stalker/cop/TouchControls$Btn;->defVisible:Z

    return-void
.end method


# virtual methods
.method hit(FF)Z
    .locals 5

    .line 167
    iget v0, p0, Lru/stalker/cop/TouchControls$Btn;->x:F

    sub-float/2addr p1, v0

    iget v0, p0, Lru/stalker/cop/TouchControls$Btn;->y:F

    sub-float/2addr p2, v0

    .line 168
    iget v0, p0, Lru/stalker/cop/TouchControls$Btn;->type:I

    const/16 v1, 0xd

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lru/stalker/cop/TouchControls$Btn;->pill:Z

    if-eqz v0, :cond_2

    :cond_0
    iget v0, p0, Lru/stalker/cop/TouchControls$Btn;->pillW:F

    iget v1, p0, Lru/stalker/cop/TouchControls$Btn;->r:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lru/stalker/cop/TouchControls$Btn;->pillW:F

    iget v1, p0, Lru/stalker/cop/TouchControls$Btn;->r:F

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lru/stalker/cop/TouchControls$Btn;->r:F

    const v0, 0x3f8ccccd    # 1.1f

    mul-float/2addr p2, v0

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_1

    return v2

    :cond_1
    return v3

    :cond_2
    mul-float/2addr p1, p1

    mul-float/2addr p2, p2

    add-float/2addr p1, p2

    .line 169
    iget p2, p0, Lru/stalker/cop/TouchControls$Btn;->r:F

    const v0, 0x3f933333    # 1.15f

    mul-float v1, p2, v0

    mul-float/2addr p2, v0

    mul-float/2addr v1, p2

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_3

    return v2

    :cond_3
    return v3
.end method
