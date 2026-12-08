.class public final synthetic Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/anomaly/ModelView;->lambda$new$0(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
