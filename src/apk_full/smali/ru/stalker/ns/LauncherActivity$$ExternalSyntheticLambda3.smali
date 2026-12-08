.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;->f$0:Lru/stalker/ns/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;->f$0:Lru/stalker/ns/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda3;->f$2:Landroid/view/View;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/LauncherActivity;->lambda$buildDownloadPage$60$ru-stalker-ns-LauncherActivity(Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method
