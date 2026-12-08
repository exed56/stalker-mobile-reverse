.class public final synthetic Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ModelView;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:J

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ModelView;Ljava/lang/String;JI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cop/ModelView;

    iput-object p2, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-wide p3, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$2:J

    iput p5, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cop/ModelView;

    iget-object v1, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-wide v2, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$2:J

    iget v4, p0, Lru/stalker/cop/ModelView$$ExternalSyntheticLambda2;->f$3:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/cop/ModelView;->lambda$request$3$ru-stalker-cop-ModelView(Ljava/lang/String;JI)V

    return-void
.end method
