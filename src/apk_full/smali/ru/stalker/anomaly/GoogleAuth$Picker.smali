.class public final Lru/stalker/anomaly/GoogleAuth$Picker;
.super Landroid/app/Fragment;
.source "GoogleAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GoogleAuth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Picker"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/GoogleAuth$Picker$Result;
    }
.end annotation


# instance fields
.field private intent:Landroid/content/Intent;

.field private result:Lru/stalker/anomaly/GoogleAuth$Picker$Result;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 207
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method private remove()V
    .locals 1

    .line 242
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/GoogleAuth$Picker;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static start(Landroid/app/Activity;Landroid/content/Intent;Lru/stalker/anomaly/GoogleAuth$Picker$Result;)V
    .locals 1

    .line 214
    new-instance v0, Lru/stalker/anomaly/GoogleAuth$Picker;

    invoke-direct {v0}, Lru/stalker/anomaly/GoogleAuth$Picker;-><init>()V

    .line 215
    iput-object p1, v0, Lru/stalker/anomaly/GoogleAuth$Picker;->intent:Landroid/content/Intent;

    .line 216
    iput-object p2, v0, Lru/stalker/anomaly/GoogleAuth$Picker;->result:Lru/stalker/anomaly/GoogleAuth$Picker$Result;

    .line 217
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p0

    const-string p1, "google-pick"

    invoke-virtual {p0, v0, p1}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 235
    iget-object p1, p0, Lru/stalker/anomaly/GoogleAuth$Picker;->result:Lru/stalker/anomaly/GoogleAuth$Picker$Result;

    const/4 v0, 0x0

    .line 236
    iput-object v0, p0, Lru/stalker/anomaly/GoogleAuth$Picker;->result:Lru/stalker/anomaly/GoogleAuth$Picker$Result;

    .line 237
    invoke-direct {p0}, Lru/stalker/anomaly/GoogleAuth$Picker;->remove()V

    if-eqz p1, :cond_0

    .line 238
    invoke-interface {p1, p2, p3}, Lru/stalker/anomaly/GoogleAuth$Picker$Result;->done(ILandroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 221
    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 223
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$Picker;->intent:Landroid/content/Intent;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0x1c8f

    .line 225
    :try_start_0
    invoke-virtual {p0, v0, p1}, Lru/stalker/anomaly/GoogleAuth$Picker;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 227
    :catch_0
    iget-object p1, p0, Lru/stalker/anomaly/GoogleAuth$Picker;->result:Lru/stalker/anomaly/GoogleAuth$Picker$Result;

    const/4 v0, 0x0

    .line 228
    iput-object v0, p0, Lru/stalker/anomaly/GoogleAuth$Picker;->result:Lru/stalker/anomaly/GoogleAuth$Picker$Result;

    .line 229
    invoke-direct {p0}, Lru/stalker/anomaly/GoogleAuth$Picker;->remove()V

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    .line 230
    invoke-interface {p1, v1, v0}, Lru/stalker/anomaly/GoogleAuth$Picker$Result;->done(ILandroid/content/Intent;)V

    :cond_1
    return-void

    .line 223
    :cond_2
    :goto_0
    invoke-direct {p0}, Lru/stalker/anomaly/GoogleAuth$Picker;->remove()V

    return-void
.end method
