.class final Lru/stalker/soc/UpdateChecker$Info;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/UpdateChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Info"
.end annotation


# instance fields
.field changelog:Ljava/lang/String;

.field final download:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field sha256:Ljava/lang/String;

.field size:J

.field version:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/soc/UpdateChecker$Info;->sha256:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/UpdateChecker$Info;->download:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method downloadUrl()Ljava/lang/String;
    .locals 2

    .line 48
    iget-object v0, p0, Lru/stalker/soc/UpdateChecker$Info;->download:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "https://stalker-mobile.ru/obnovlenie"

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/soc/UpdateChecker$Info;->download:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
