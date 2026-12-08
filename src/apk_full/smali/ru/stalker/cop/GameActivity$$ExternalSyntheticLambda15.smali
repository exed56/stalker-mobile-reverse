.class public final synthetic Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SocialApi$LevelSource;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda15;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final level()Ljava/lang/String;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda15;->f$0:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->lambda$onResume$30(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
