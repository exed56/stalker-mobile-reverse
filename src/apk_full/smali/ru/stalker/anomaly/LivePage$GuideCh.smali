.class final Lru/stalker/anomaly/LivePage$GuideCh;
.super Ljava/lang/Object;
.source "LivePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LivePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GuideCh"
.end annotation


# instance fields
.field final action:Ljava/lang/String;

.field final go:I

.field final img:Ljava/lang/String;

.field final notes:[Ljava/lang/String;

.field final sub:Ljava/lang/String;

.field final text:[Ljava/lang/String;

.field final tip:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 2228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2229
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$GuideCh;->title:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$GuideCh;->sub:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$GuideCh;->img:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/LivePage$GuideCh;->text:[Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/LivePage$GuideCh;->tip:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/anomaly/LivePage$GuideCh;->notes:[Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/anomaly/LivePage$GuideCh;->action:Ljava/lang/String;

    iput p8, p0, Lru/stalker/anomaly/LivePage$GuideCh;->go:I

    return-void
.end method
