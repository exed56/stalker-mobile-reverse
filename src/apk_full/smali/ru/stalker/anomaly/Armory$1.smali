.class Lru/stalker/anomaly/Armory$1;
.super Ljava/lang/Object;
.source "Armory.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/Armory;->addDailyCard(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/Armory;

.field final synthetic val$btn:Landroid/widget/TextView;

.field final synthetic val$sub:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/Armory;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2361
    iput-object p1, p0, Lru/stalker/anomaly/Armory$1;->this$0:Lru/stalker/anomaly/Armory;

    iput-object p2, p0, Lru/stalker/anomaly/Armory$1;->val$sub:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/Armory$1;->val$btn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 2361
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/Armory$1;->accept(Lorg/json/JSONObject;)V

    return-void
.end method

.method public accept(Lorg/json/JSONObject;)V
    .locals 5

    const/16 v0, 0x8

    if-nez p1, :cond_0

    .line 2363
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$sub:Landroid/widget/TextView;

    const-string v1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u2014 \u0442\u0430\u0439\u043d\u0438\u043a \u043f\u043e\u0434\u043e\u0436\u0434\u0451\u0442"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2364
    :cond_0
    const-string v1, "today"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 2365
    const-string v2, "week"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v1, :cond_1

    .line 2366
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$sub:Landroid/widget/TextView;

    const-string v0, "\u0422\u0430\u0439\u043d\u0438\u043a \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2367
    :cond_1
    const-string v3, "day"

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 2368
    invoke-static {v1}, Lru/stalker/anomaly/Armory;->-$$Nest$smdailyName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 2369
    const-string v4, "got"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 2371
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$sub:Landroid/widget/TextView;

    invoke-static {v4}, Lru/stalker/anomaly/Armory;->-$$Nest$smdailyName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0417\u0430\u0431\u0440\u0430\u043d\u043e: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2014 \u0443\u0436\u0435 \u0432 \u0438\u0433\u0440\u0435"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2372
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2373
    :cond_2
    const-string v4, "claimed"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    const-string v4, "\u0414\u0435\u043d\u044c "

    if-eqz p1, :cond_5

    if-eqz v2, :cond_3

    .line 2374
    rem-int/lit8 p1, v3, 0x7

    invoke-virtual {v2, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 2375
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/Armory$1;->val$sub:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    invoke-static {p1}, Lru/stalker/anomaly/Armory;->-$$Nest$smdailyName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    const-string p1, "\u043d\u043e\u0432\u0430\u044f \u0432\u0435\u0449\u044c"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0438\u0437 7 \u0437\u0430\u0431\u0440\u0430\u043d \u00b7 \u0437\u0430\u0432\u0442\u0440\u0430: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2376
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2378
    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$sub:Landroid/widget/TextView;

    const/4 v0, 0x7

    if-ne v3, v0, :cond_6

    const-string v0, ""

    goto :goto_2

    :cond_6
    const-string v0, " \u00b7 \u043d\u0430 7-\u0439 \u0434\u0435\u043d\u044c \u2014 \u0430\u0440\u0442\u0435\u0444\u0430\u043a\u0442"

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0438\u0437 7 \u00b7 \u0441\u0435\u0433\u043e\u0434\u043d\u044f: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2379
    iget-object p1, p0, Lru/stalker/anomaly/Armory$1;->val$btn:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
