.class public final synthetic Lru/stalker/cs/TalkOverlay$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/TalkOverlay$Icons$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/TalkOverlay$IconView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/TalkOverlay$IconView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/TalkOverlay$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cs/TalkOverlay$IconView;

    return-void
.end method


# virtual methods
.method public final accept(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/TalkOverlay$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cs/TalkOverlay$IconView;

    invoke-virtual {v0, p1}, Lru/stalker/cs/TalkOverlay$IconView;->set(Landroid/graphics/Bitmap;)V

    return-void
.end method
