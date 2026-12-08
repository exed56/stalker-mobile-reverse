.class Lru/stalker/anomaly/AimSettings$2;
.super Ljava/lang/Object;
.source "AimSettings.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/AimSettings;->slider(Landroid/content/Context;IIILru/stalker/anomaly/AimSettings$IntCb;)Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lru/stalker/anomaly/AimSettings$IntCb;

.field final synthetic val$min:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/AimSettings$IntCb;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lru/stalker/anomaly/AimSettings$2;->val$cb:Lru/stalker/anomaly/AimSettings$IntCb;

    iput p2, p0, Lru/stalker/anomaly/AimSettings$2;->val$min:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 133
    iget-object p1, p0, Lru/stalker/anomaly/AimSettings$2;->val$cb:Lru/stalker/anomaly/AimSettings$IntCb;

    iget p3, p0, Lru/stalker/anomaly/AimSettings$2;->val$min:I

    add-int/2addr p2, p3

    invoke-interface {p1, p2}, Lru/stalker/anomaly/AimSettings$IntCb;->on(I)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 136
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 137
    instance-of v1, v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {v0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_0
    return-void
.end method
