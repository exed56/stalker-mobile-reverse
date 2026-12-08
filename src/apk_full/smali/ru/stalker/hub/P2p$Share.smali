.class public final Lru/stalker/hub/P2p$Share;
.super Ljava/lang/Object;
.source "P2p.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/P2p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Share"
.end annotation


# instance fields
.field public final asset:Ljava/lang/String;

.field public final hash:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field modVersion:Ljava/lang/String;

.field public final prefs:Ljava/lang/String;

.field public final root:Ljava/lang/String;

.field final rootIsGameDir:Z

.field public final title:Ljava/lang/String;

.field url:Ljava/lang/String;

.field final web:[Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput-object p1, p0, Lru/stalker/hub/P2p$Share;->id:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/hub/P2p$Share;->title:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/hub/P2p$Share;->prefs:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/hub/P2p$Share;->hash:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/hub/P2p$Share;->asset:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/hub/P2p$Share;->root:Ljava/lang/String;

    .line 143
    iput-boolean p7, p0, Lru/stalker/hub/P2p$Share;->rootIsGameDir:Z

    iput-object p8, p0, Lru/stalker/hub/P2p$Share;->web:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public saveDir(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 148
    iget-boolean v0, p0, Lru/stalker/hub/P2p$Share;->rootIsGameDir:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    :cond_0
    return-object p1
.end method
