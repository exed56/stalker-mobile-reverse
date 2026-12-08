.class Lorg/libtorrent4j/SessionManager$5;
.super Ljava/lang/Object;
.source "SessionManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/libtorrent4j/SessionManager;->alertsLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/libtorrent4j/SessionManager;


# direct methods
.method constructor <init>(Lorg/libtorrent4j/SessionManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1155
    iput-object p1, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 1158
    new-instance v0, Lorg/libtorrent4j/swig/alert_ptr_vector;

    invoke-direct {v0}, Lorg/libtorrent4j/swig/alert_ptr_vector;-><init>()V

    .line 1160
    :cond_0
    :goto_0
    iget-object v1, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v1}, Lorg/libtorrent4j/SessionManager;->access$500(Lorg/libtorrent4j/SessionManager;)Lorg/libtorrent4j/swig/session;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 1161
    iget-object v1, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v1}, Lorg/libtorrent4j/SessionManager;->access$500(Lorg/libtorrent4j/SessionManager;)Lorg/libtorrent4j/swig/session;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Lorg/libtorrent4j/swig/session;->wait_for_alert_ms(J)Lorg/libtorrent4j/swig/alert;

    move-result-object v1

    .line 1163
    iget-object v2, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v2}, Lorg/libtorrent4j/SessionManager;->access$500(Lorg/libtorrent4j/SessionManager;)Lorg/libtorrent4j/swig/session;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    :cond_1
    if-eqz v1, :cond_8

    .line 1168
    iget-object v1, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v1}, Lorg/libtorrent4j/SessionManager;->access$500(Lorg/libtorrent4j/SessionManager;)Lorg/libtorrent4j/swig/session;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/libtorrent4j/swig/session;->pop_alerts(Lorg/libtorrent4j/swig/alert_ptr_vector;)V

    .line 1169
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/alert_ptr_vector;->size()I

    move-result v1

    int-to-long v1, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    int-to-long v5, v4

    cmp-long v5, v5, v1

    if-gez v5, :cond_7

    .line 1171
    invoke-virtual {v0, v4}, Lorg/libtorrent4j/swig/alert_ptr_vector;->get(I)Lorg/libtorrent4j/swig/alert;

    move-result-object v5

    .line 1172
    invoke-virtual {v5}, Lorg/libtorrent4j/swig/alert;->type()I

    move-result v6

    .line 1176
    sget-object v7, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    invoke-static {v6}, Lorg/libtorrent4j/alerts/AlertType;->fromSwig(I)Lorg/libtorrent4j/alerts/AlertType;

    move-result-object v8

    invoke-virtual {v8}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v8

    aget v7, v7, v8

    packed-switch v7, :pswitch_data_0

    goto :goto_2

    .line 1196
    :pswitch_0
    invoke-static {v5}, Lorg/libtorrent4j/alerts/Alerts;->cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;

    move-result-object v7

    .line 1197
    iget-object v8, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    move-object v9, v7

    check-cast v9, Lorg/libtorrent4j/alerts/AddTorrentAlert;

    invoke-static {v8, v9}, Lorg/libtorrent4j/SessionManager;->access$1000(Lorg/libtorrent4j/SessionManager;Lorg/libtorrent4j/alerts/AddTorrentAlert;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_4

    .line 1192
    :pswitch_1
    invoke-static {v5}, Lorg/libtorrent4j/alerts/Alerts;->cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;

    move-result-object v7

    .line 1193
    iget-object v8, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    move-object v9, v7

    check-cast v9, Lorg/libtorrent4j/alerts/ExternalIpAlert;

    invoke-static {v8, v9}, Lorg/libtorrent4j/SessionManager;->access$900(Lorg/libtorrent4j/SessionManager;Lorg/libtorrent4j/alerts/ExternalIpAlert;)V

    goto :goto_3

    .line 1188
    :pswitch_2
    invoke-static {v5}, Lorg/libtorrent4j/alerts/Alerts;->cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;

    move-result-object v7

    .line 1189
    iget-object v8, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    move-object v9, v7

    check-cast v9, Lorg/libtorrent4j/alerts/ListenSucceededAlert;

    invoke-static {v8, v9}, Lorg/libtorrent4j/SessionManager;->access$800(Lorg/libtorrent4j/SessionManager;Lorg/libtorrent4j/alerts/ListenSucceededAlert;)V

    goto :goto_3

    .line 1185
    :pswitch_3
    iget-object v7, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lorg/libtorrent4j/SessionManager;->access$702(Lorg/libtorrent4j/SessionManager;Z)Z

    goto :goto_2

    .line 1182
    :pswitch_4
    iget-object v7, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v7, v3}, Lorg/libtorrent4j/SessionManager;->access$702(Lorg/libtorrent4j/SessionManager;Z)Z

    goto :goto_2

    .line 1178
    :pswitch_5
    invoke-static {v5}, Lorg/libtorrent4j/alerts/Alerts;->cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;

    move-result-object v7

    .line 1179
    iget-object v8, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v8}, Lorg/libtorrent4j/SessionManager;->access$600(Lorg/libtorrent4j/SessionManager;)Lorg/libtorrent4j/SessionStats;

    move-result-object v8

    move-object v9, v7

    check-cast v9, Lorg/libtorrent4j/alerts/SessionStatsAlert;

    invoke-virtual {v8, v9}, Lorg/libtorrent4j/SessionStats;->update(Lorg/libtorrent4j/alerts/SessionStatsAlert;)V

    goto :goto_3

    :goto_2
    const/4 v7, 0x0

    .line 1203
    :cond_2
    :goto_3
    iget-object v8, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v8}, Lorg/libtorrent4j/SessionManager;->access$1100(Lorg/libtorrent4j/SessionManager;)[Lorg/libtorrent4j/AlertListener;

    move-result-object v8

    aget-object v8, v8, v6

    if-eqz v8, :cond_4

    if-nez v7, :cond_3

    .line 1205
    invoke-static {v5}, Lorg/libtorrent4j/alerts/Alerts;->cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;

    move-result-object v7

    .line 1207
    :cond_3
    iget-object v8, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v8, v7, v6}, Lorg/libtorrent4j/SessionManager;->access$1200(Lorg/libtorrent4j/SessionManager;Lorg/libtorrent4j/alerts/Alert;I)V

    .line 1210
    :cond_4
    invoke-static {v6}, Lorg/libtorrent4j/SessionManager;->access$1300(I)Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v6}, Lorg/libtorrent4j/SessionManager;->access$1100(Lorg/libtorrent4j/SessionManager;)[Lorg/libtorrent4j/AlertListener;

    move-result-object v6

    sget v8, Lorg/libtorrent4j/alerts/Alerts;->NUM_ALERT_TYPES:I

    aget-object v6, v6, v8

    if-eqz v6, :cond_6

    if-nez v7, :cond_5

    .line 1212
    invoke-static {v5}, Lorg/libtorrent4j/alerts/Alerts;->cast(Lorg/libtorrent4j/swig/alert;)Lorg/libtorrent4j/alerts/Alert;

    move-result-object v7

    .line 1214
    :cond_5
    iget-object v5, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    sget v6, Lorg/libtorrent4j/alerts/Alerts;->NUM_ALERT_TYPES:I

    invoke-static {v5, v7, v6}, Lorg/libtorrent4j/SessionManager;->access$1200(Lorg/libtorrent4j/SessionManager;Lorg/libtorrent4j/alerts/Alert;I)V

    :cond_6
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 1217
    :cond_7
    invoke-virtual {v0}, Lorg/libtorrent4j/swig/alert_ptr_vector;->clear()V

    .line 1220
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1221
    iget-object v3, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v3}, Lorg/libtorrent4j/SessionManager;->access$1400(Lorg/libtorrent4j/SessionManager;)J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3e8

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    .line 1222
    iget-object v3, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-static {v3, v1, v2}, Lorg/libtorrent4j/SessionManager;->access$1402(Lorg/libtorrent4j/SessionManager;J)J

    .line 1223
    iget-object v1, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-virtual {v1}, Lorg/libtorrent4j/SessionManager;->postSessionStats()V

    .line 1224
    iget-object v1, p0, Lorg/libtorrent4j/SessionManager$5;->this$0:Lorg/libtorrent4j/SessionManager;

    invoke-virtual {v1}, Lorg/libtorrent4j/SessionManager;->postTorrentUpdates()V

    goto/16 :goto_0

    :cond_9
    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
