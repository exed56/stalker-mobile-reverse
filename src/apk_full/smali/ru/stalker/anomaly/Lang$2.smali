.class Lru/stalker/anomaly/Lang$2;
.super Ljava/lang/Object;
.source "Lang.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/Lang;->watch(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lru/stalker/anomaly/Lang$2;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 1

    .line 151
    iget-object v0, p0, Lru/stalker/anomaly/Lang$2;->val$root:Landroid/view/View;

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->-$$Nest$smwalk(Landroid/view/View;)V

    const/4 v0, 0x1

    return v0
.end method
