.class interface abstract Lru/stalker/anomaly/ModsPage$Host;
.super Ljava/lang/Object;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract back()V
.end method

.method public abstract downloadDir()Ljava/io/File;
.end method

.method public abstract gameDir()Ljava/io/File;
.end method

.method public abstract openUrl(Ljava/lang/String;)V
.end method

.method public abstract pickArchive(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract prefs()Landroid/content/SharedPreferences;
.end method

.method public abstract shopDir()Ljava/io/File;
.end method

.method public abstract slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
.end method

.method public abstract startModDownload(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract stopDownload()V
.end method

.method public abstract toast(Ljava/lang/String;)V
.end method
