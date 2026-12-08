.class public final synthetic Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ILjava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput p4, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$5:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget v3, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/cop/ModImages$$ExternalSyntheticLambda0;->f$5:Landroid/widget/ImageView;

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/ModImages;->lambda$load$1(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ILjava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method
