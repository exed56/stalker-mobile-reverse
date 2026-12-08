.class public final synthetic Lru/stalker/ts/TalkOverlay$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/TalkOverlay$Icons$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/TalkOverlay$IconView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/TalkOverlay$IconView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/TalkOverlay$$ExternalSyntheticLambda6;->f$0:Lru/stalker/ts/TalkOverlay$IconView;

    return-void
.end method


# virtual methods
.method public final accept(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/TalkOverlay$$ExternalSyntheticLambda6;->f$0:Lru/stalker/ts/TalkOverlay$IconView;

    invoke-virtual {v0, p1}, Lru/stalker/ts/TalkOverlay$IconView;->set(Landroid/graphics/Bitmap;)V

    return-void
.end method
