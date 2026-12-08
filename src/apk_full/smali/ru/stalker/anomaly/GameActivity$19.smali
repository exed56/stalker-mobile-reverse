.class Lru/stalker/anomaly/GameActivity$19;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    .line 1682
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    move-object/from16 v0, p0

    .line 1684
    const-string v1, ""

    const-string v2, "|"

    iget-object v3, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetlegendBanner(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/LegendBanner;

    move-result-object v4

    if-nez v4, :cond_0

    return-void

    .line 1686
    :cond_0
    iget-object v3, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetlegendN(Lru/stalker/anomaly/GameActivity;)I

    move-result v5

    add-int/lit8 v6, v5, 0x1

    invoke-static {v3, v6}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputlegendN(Lru/stalker/anomaly/GameActivity;I)V

    rem-int/lit8 v5, v5, 0xa

    const/4 v3, 0x4

    const/4 v12, 0x0

    if-nez v5, :cond_1

    .line 1687
    iget-object v5, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v5}, Lru/stalker/anomaly/SocialApi;->legendOn(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/LegendBanner;->setPublic(Z)V

    .line 1688
    iget-object v5, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    const-string v6, "launcher_anomaly"

    invoke-virtual {v5, v6, v3}, Lru/stalker/anomaly/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "vibro"

    invoke-interface {v5, v6, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/LegendBanner;->setVibro(Z)V

    .line 1693
    :cond_1
    :try_start_0
    iget-object v5, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v5}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetlegendFile(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Ljava/lang/String;

    iget-object v6, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v6}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetlegendFile(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v6

    const-string v7, "windows-1251"

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_2
    move-object v5, v1

    .line 1695
    :goto_0
    iget-object v6, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v6}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetlegendLine(Lru/stalker/anomaly/GameActivity;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v14, 0x1

    if-nez v6, :cond_9

    .line 1696
    iget-object v6, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v6, v5}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputlegendLine(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V

    .line 1697
    const-string v6, "\\|"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 1699
    :try_start_1
    array-length v5, v15

    const/4 v6, 0x6

    if-lt v5, v6, :cond_9

    .line 1700
    invoke-virtual {v4}, Lru/stalker/anomaly/LegendBanner;->engineState()I

    move-result v5

    move v7, v5

    .line 1702
    aget-object v5, v15, v12

    aget-object v8, v15, v14

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    aget-object v10, v15, v9

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/4 v11, 0x3

    aget-object v11, v15, v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    const/16 v16, 0x5

    aget-object v16, v15, v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    array-length v9, v15

    if-le v9, v6, :cond_3

    aget-object v6, v15, v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move v3, v11

    move-object v11, v6

    move v6, v8

    move v8, v3

    goto :goto_1

    :cond_3
    move v6, v8

    move v8, v11

    const/4 v11, 0x0

    :goto_1
    move v13, v7

    move v7, v10

    move-wide/from16 v9, v16

    const/4 v3, 0x2

    const/16 v18, 0x0

    :try_start_2
    invoke-virtual/range {v4 .. v11}, Lru/stalker/anomaly/LegendBanner;->engine(Ljava/lang/String;IIIJLjava/lang/String;)V

    .line 1704
    aget-object v5, v15, v12

    aget-object v6, v15, v14

    aget-object v7, v15, v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1705
    const-string v6, "2"

    aget-object v7, v15, v14

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    array-length v6, v15

    const/4 v7, 0x7

    if-le v6, v7, :cond_6

    aget-object v6, v15, v7

    const-string v8, "[A-Za-z0-9_.\\-]{1,64}"

    invoke-virtual {v6, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1706
    array-length v6, v15

    const/16 v8, 0x8

    if-le v6, v8, :cond_4

    aget-object v6, v15, v8

    const-string v8, "[|\\r\\n<>&\"]"

    invoke-virtual {v6, v8, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1707
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v8, 0x28

    if-le v6, v8, :cond_5

    invoke-virtual {v1, v12, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1708
    :cond_5
    aget-object v6, v15, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1710
    :cond_6
    sput-object v5, Lru/stalker/anomaly/SocialApi;->legendBeat:Ljava/lang/String;

    .line 1711
    invoke-virtual {v4}, Lru/stalker/anomaly/LegendBanner;->engineState()I

    move-result v1

    if-eq v13, v1, :cond_7

    invoke-static {}, Lru/stalker/anomaly/SocialApi;->pokeLegend()V

    :cond_7
    if-ne v13, v14, :cond_a

    .line 1713
    invoke-virtual {v4}, Lru/stalker/anomaly/LegendBanner;->engineState()I

    move-result v1

    if-eq v1, v3, :cond_8

    invoke-virtual {v4}, Lru/stalker/anomaly/LegendBanner;->engineState()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_a

    :cond_8
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mlegendReport(Lru/stalker/anomaly/GameActivity;)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_1
    :cond_9
    const/16 v18, 0x0

    .line 1717
    :catch_2
    :cond_a
    :goto_2
    sget-object v1, Lru/stalker/anomaly/SocialApi;->legend:Lorg/json/JSONObject;

    invoke-virtual {v4, v1}, Lru/stalker/anomaly/LegendBanner;->server(Lorg/json/JSONObject;)V

    .line 1718
    sget-object v1, Lru/stalker/anomaly/SocialApi;->legendSoon:Lorg/json/JSONObject;

    invoke-virtual {v4, v1}, Lru/stalker/anomaly/LegendBanner;->soon(Lorg/json/JSONObject;)V

    .line 1719
    sget-object v1, Lru/stalker/anomaly/SocialApi;->legendPaid:Lorg/json/JSONArray;

    if-eqz v1, :cond_c

    .line 1721
    sput-object v18, Lru/stalker/anomaly/SocialApi;->legendPaid:Lorg/json/JSONArray;

    move v2, v12

    .line 1722
    :goto_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_c

    .line 1723
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 1724
    const-string v5, "tokens"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v3}, Lru/stalker/anomaly/LegendBanner;->paid(I)V

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1730
    :cond_c
    :try_start_3
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_d

    and-int/2addr v1, v14

    if-nez v1, :cond_d

    .line 1733
    :catchall_0
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgettalkShown(Lru/stalker/anomaly/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetinvShown(Lru/stalker/anomaly/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/anomaly/GameActivity;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_e

    :cond_d
    move v12, v14

    :cond_e
    invoke-virtual {v4, v12}, Lru/stalker/anomaly/LegendBanner;->hidePill(Z)V

    .line 1734
    iget-object v1, v0, Lru/stalker/anomaly/GameActivity$19;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
