.class final Lru/stalker/anomaly/ModImport$Option;
.super Ljava/lang/Object;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Option"
.end annotation


# instance fields
.field about:Ljava/lang/String;

.field def:Z

.field final folders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field group:Ljava/lang/String;

.field required:Z

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$Option;->about:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$Option;->group:Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    return-void
.end method
