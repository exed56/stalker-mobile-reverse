.class Lru/stalker/hub/HubActivity$5;
.super Ljava/lang/Object;
.source "HubActivity.java"

# interfaces
.implements Lru/stalker/hub/HubNews$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/HubActivity;->showNews(Lru/stalker/hub/HubNews$Item;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;)V
    .locals 0

    .line 790
    iput-object p1, p0, Lru/stalker/hub/HubActivity$5;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public app(Ljava/lang/String;)V
    .locals 1

    .line 791
    iget-object v0, p0, Lru/stalker/hub/HubActivity$5;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0, p1}, Lru/stalker/hub/HubActivity;->-$$Nest$mnewsApp(Lru/stalker/hub/HubActivity;Ljava/lang/String;)V

    return-void
.end method

.method public url(Ljava/lang/String;)V
    .locals 2

    .line 792
    iget-object v0, p0, Lru/stalker/hub/HubActivity$5;->this$0:Lru/stalker/hub/HubActivity;

    const-string v1, "download"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p0, Lru/stalker/hub/HubActivity$5;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {p1}, Lru/stalker/soc/HubLinks;->downloadUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-static {v0, p1}, Lru/stalker/hub/HubActivity;->-$$Nest$mopenUrl(Lru/stalker/hub/HubActivity;Ljava/lang/String;)V

    return-void
.end method
