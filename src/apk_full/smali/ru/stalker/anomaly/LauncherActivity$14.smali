.class Lru/stalker/anomaly/LauncherActivity$14;
.super Landroid/widget/TextView;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LauncherActivity;Landroid/content/Context;)V
    .locals 0

    .line 2767
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$14;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {p0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 2769
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x1

    return p1
.end method
