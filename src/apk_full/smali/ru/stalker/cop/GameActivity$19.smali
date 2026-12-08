.class Lru/stalker/cop/GameActivity$19;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 1838
    iput-object p1, p0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    move-object/from16 v0, p0

    .line 1840
    const-string v1, ""

    const-string v2, "|"

    iget-object v3, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlegendBanner(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/LegendBanner;

    move-result-object v4

    if-nez v4, :cond_0

    return-void

    .line 1842
    :cond_0
    iget-object v3, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlegendN(Lru/stalker/cop/GameActivity;)I

    move-result v5

    add-int/lit8 v6, v5, 0x1

    invoke-static {v3, v6}, Lru/stalker/cop/GameActivity;->-$$Nest$fputlegendN(Lru/stalker/cop/GameActivity;I)V

    rem-int/lit8 v5, v5, 0xa

    if-nez v5, :cond_1

    .line 1843
    iget-object v3, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/SocialApi;->legendOn(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v4, v3}, Lru/stalker/cop/LegendBanner;->setPublic(Z)V

    .line 1844
    iget-object v3, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$mvibroOn(Lru/stalker/cop/GameActivity;)Z

    move-result v3

    invoke-virtual {v4, v3}, Lru/stalker/cop/LegendBanner;->setVibro(Z)V

    .line 1849
    :cond_1
    :try_start_0
    iget-object v3, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlegendFile(Lru/stalker/cop/GameActivity;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/String;

    iget-object v5, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v5}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlegendFile(Lru/stalker/cop/GameActivity;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v5

    const-string v6, "windows-1251"

    invoke-direct {v3, v5, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_2
    move-object v3, v1

    .line 1851
    :goto_0
    iget-object v5, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v5}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlegendLine(Lru/stalker/cop/GameActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-nez v5, :cond_9

    .line 1852
    iget-object v5, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v5, v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fputlegendLine(Lru/stalker/cop/GameActivity;Ljava/lang/String;)V

    .line 1853
    const-string v5, "\\|"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1855
    :try_start_1
    array-length v5, v3

    const/4 v6, 0x6

    if-lt v5, v6, :cond_9

    .line 1856
    invoke-virtual {v4}, Lru/stalker/cop/LegendBanner;->engineState()I

    move-result v15

    .line 1858
    aget-object v5, v3, v13

    aget-object v7, v3, v14

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x2

    aget-object v9, v3, v8

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x3

    aget-object v10, v3, v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/4 v11, 0x5

    aget-object v11, v3, v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    array-length v11, v3

    if-le v11, v6, :cond_3

    aget-object v6, v3, v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v11, v6

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    :goto_1
    move v6, v7

    move v12, v8

    move v7, v9

    move v8, v10

    move-wide/from16 v9, v16

    const/16 v18, 0x0

    :try_start_2
    invoke-virtual/range {v4 .. v11}, Lru/stalker/cop/LegendBanner;->engine(Ljava/lang/String;IIIJLjava/lang/String;)V

    .line 1860
    aget-object v5, v3, v13

    aget-object v6, v3, v14

    aget-object v7, v3, v12

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1861
    const-string v6, "2"

    aget-object v7, v3, v14

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    array-length v6, v3

    const/4 v7, 0x7

    if-le v6, v7, :cond_6

    aget-object v6, v3, v7

    const-string v8, "[A-Za-z0-9_.\\-]{1,64}"

    invoke-virtual {v6, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1862
    array-length v6, v3

    const/16 v8, 0x8

    if-le v6, v8, :cond_4

    aget-object v6, v3, v8

    const-string v8, "[|\\r\\n<>&\"]"

    invoke-virtual {v6, v8, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1863
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v8, 0x28

    if-le v6, v8, :cond_5

    invoke-virtual {v1, v13, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1864
    :cond_5
    aget-object v3, v3, v7

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1866
    :cond_6
    sput-object v5, Lru/stalker/cop/SocialApi;->legendBeat:Ljava/lang/String;

    .line 1867
    invoke-virtual {v4}, Lru/stalker/cop/LegendBanner;->engineState()I

    move-result v1

    if-eq v15, v1, :cond_7

    invoke-static {}, Lru/stalker/cop/SocialApi;->pokeLegend()V

    :cond_7
    if-ne v15, v14, :cond_a

    .line 1869
    invoke-virtual {v4}, Lru/stalker/cop/LegendBanner;->engineState()I

    move-result v1

    if-eq v1, v12, :cond_8

    invoke-virtual {v4}, Lru/stalker/cop/LegendBanner;->engineState()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_a

    :cond_8
    iget-object v1, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$mlegendReport(Lru/stalker/cop/GameActivity;)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_1
    :cond_9
    const/16 v18, 0x0

    .line 1873
    :catch_2
    :cond_a
    :goto_2
    sget-object v1, Lru/stalker/cop/SocialApi;->legend:Lorg/json/JSONObject;

    invoke-virtual {v4, v1}, Lru/stalker/cop/LegendBanner;->server(Lorg/json/JSONObject;)V

    .line 1874
    sget-object v1, Lru/stalker/cop/SocialApi;->legendSoon:Lorg/json/JSONObject;

    invoke-virtual {v4, v1}, Lru/stalker/cop/LegendBanner;->soon(Lorg/json/JSONObject;)V

    .line 1875
    sget-object v1, Lru/stalker/cop/SocialApi;->legendPaid:Lorg/json/JSONArray;

    if-eqz v1, :cond_c

    .line 1877
    sput-object v18, Lru/stalker/cop/SocialApi;->legendPaid:Lorg/json/JSONArray;

    move v2, v13

    .line 1878
    :goto_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_c

    .line 1879
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 1880
    const-string v5, "tokens"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v3}, Lru/stalker/cop/LegendBanner;->paid(I)V

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1886
    :cond_c
    :try_start_3
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeMenuState()I

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_d

    and-int/2addr v1, v14

    if-nez v1, :cond_d

    .line 1889
    :catchall_0
    iget-object v1, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgettalkShown(Lru/stalker/cop/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetinvShown(Lru/stalker/cop/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/cop/GameActivity;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_e

    :cond_d
    move v13, v14

    :cond_e
    invoke-virtual {v4, v13}, Lru/stalker/cop/LegendBanner;->hidePill(Z)V

    .line 1890
    iget-object v1, v0, Lru/stalker/cop/GameActivity$19;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
