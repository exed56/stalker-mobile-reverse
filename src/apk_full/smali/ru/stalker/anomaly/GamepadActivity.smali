.class public Lru/stalker/anomaly/GamepadActivity;
.super Landroid/app/Activity;
.source "GamepadActivity.java"


# static fields
.field private static final ACCENT:I = -0x267fc9

.field static final ACTIONS:[[Ljava/lang/String;

.field private static final BG:I = -0xeae9f1

.field private static final DIM:I = -0x65697c

.field private static final KEYS:[[Ljava/lang/Object;

.field private static final TEXT:I = -0x1d2619


# instance fields
.field private list:Landroid/widget/LinearLayout;

.field private prefs:Landroid/content/SharedPreferences;

.field private status:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$msaveStick(Lru/stalker/anomaly/GamepadActivity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/GamepadActivity;->saveStick(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 63

    .line 36
    const-string v0, "wpn_fire"

    const-string v1, "\u041e\u0433\u043e\u043d\u044c"

    const-string v2, "gpAXIS_TRIGGER_RIGHT"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "wpn_zoom"

    const-string v1, "\u041f\u0440\u0438\u0446\u0435\u043b"

    const-string v4, "gpAXIS_TRIGGER_LEFT"

    filled-new-array {v0, v1, v4}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "jump"

    const-string v5, "\u041f\u0440\u044b\u0436\u043e\u043a"

    const-string v6, "gpA"

    filled-new-array {v1, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v1, "crouch_toggle"

    const-string v7, "\u041f\u0440\u0438\u0441\u0435\u0441\u0442\u044c"

    const-string v8, "gpB"

    filled-new-array {v1, v7, v8}, [Ljava/lang/String;

    move-result-object v1

    const-string v7, "wpn_reload"

    const-string v9, "\u041f\u0435\u0440\u0435\u0437\u0430\u0440\u044f\u0434\u043a\u0430"

    const-string v10, "gpX"

    filled-new-array {v7, v9, v10}, [Ljava/lang/String;

    move-result-object v7

    const-string v9, "use"

    const-string v11, "\u0412\u0437\u044f\u0442\u044c / \u0433\u043e\u0432\u043e\u0440\u0438\u0442\u044c"

    const-string v12, "gpY"

    filled-new-array {v9, v11, v12}, [Ljava/lang/String;

    move-result-object v9

    const-string v11, "inventory"

    const-string v13, "\u0420\u044e\u043a\u0437\u0430\u043a"

    const-string v14, "gpRIGHT_SHOULDER"

    filled-new-array {v11, v13, v14}, [Ljava/lang/String;

    move-result-object v11

    const-string v13, "active_jobs"

    const-string v15, "\u041a\u041f\u041a"

    move-object/from16 v16, v0

    const-string v0, "gpLEFT_SHOULDER"

    filled-new-array {v13, v15, v0}, [Ljava/lang/String;

    move-result-object v13

    const-string v15, "sprint_toggle"

    move-object/from16 v17, v1

    const-string v1, "\u0411\u0435\u0433"

    move-object/from16 v46, v2

    const-string v2, "gpLEFT_STICK"

    filled-new-array {v15, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v15, "torch"

    move-object/from16 v18, v1

    const-string v1, "\u0424\u043e\u043d\u0430\u0440\u044c"

    move-object/from16 v47, v2

    const-string v2, "gpRIGHT_STICK"

    filled-new-array {v15, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v15, "quick_use_1"

    move-object/from16 v19, v1

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0441\u043b\u043e\u0442 1 (\u0430\u043f\u0442\u0435\u0447\u043a\u0430)"

    move-object/from16 v48, v2

    const-string v2, "gpDPAD_UP"

    filled-new-array {v15, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v15, "quick_use_2"

    move-object/from16 v20, v1

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0441\u043b\u043e\u0442 2 (\u0431\u0438\u043d\u0442)"

    move-object/from16 v49, v2

    const-string v2, "gpDPAD_LEFT"

    filled-new-array {v15, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v15, "quick_use_3"

    move-object/from16 v21, v1

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0441\u043b\u043e\u0442 3 (\u0430\u043d\u0442\u0438\u0440\u0430\u0434)"

    move-object/from16 v50, v2

    const-string v2, "gpDPAD_RIGHT"

    filled-new-array {v15, v1, v2}, [Ljava/lang/String;

    move-result-object v15

    const-string v1, "quick_use_4"

    move-object/from16 v22, v3

    const-string v3, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0441\u043b\u043e\u0442 4 (\u0435\u0434\u0430)"

    move-object/from16 v51, v2

    const-string v2, "gpDPAD_DOWN"

    filled-new-array {v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "quit"

    move-object/from16 v23, v1

    const-string v1, "\u041c\u0435\u043d\u044e (\u043f\u0430\u0443\u0437\u0430)"

    move-object/from16 v52, v2

    const-string v2, "gpBACK"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "next_slot"

    move-object/from16 v24, v1

    const-string v1, "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    move-object/from16 v53, v2

    const-string v2, "gpSTART"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "prev_slot"

    move-object/from16 v25, v1

    const-string v1, "\u041f\u0440\u0435\u0434\u044b\u0434\u0443\u0449\u0435\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    move-object/from16 v26, v4

    const-string v4, ""

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "wpn_4"

    move-object/from16 v27, v1

    const-string v1, "\u0413\u0440\u0430\u043d\u0430\u0442\u0430"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "wpn_6"

    move-object/from16 v28, v1

    const-string v1, "\u0411\u043e\u043b\u0442"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "night_vision"

    move-object/from16 v29, v1

    const-string v1, "\u041f\u0440\u0438\u0431\u043e\u0440 \u043d\u043e\u0447\u043d\u043e\u0433\u043e \u0432\u0438\u0434\u0435\u043d\u0438\u044f"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "map"

    move-object/from16 v30, v1

    const-string v1, "\u041a\u0430\u0440\u0442\u0430"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "wpn_firemode_next"

    move-object/from16 v31, v1

    const-string v1, "\u0420\u0435\u0436\u0438\u043c \u043e\u0433\u043d\u044f"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "wpn_func"

    move-object/from16 v32, v1

    const-string v1, "\u041f\u043e\u0434\u0441\u0442\u0432\u043e\u043b\u044c\u043d\u0438\u043a \u0438\u043b\u0438 \u0432\u0442\u043e\u0440\u043e\u0439 \u043f\u0440\u0438\u0446\u0435\u043b"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "llookout"

    move-object/from16 v33, v1

    const-string v1, "\u0412\u044b\u0433\u043b\u044f\u043d\u0443\u0442\u044c \u0432\u043b\u0435\u0432\u043e"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "rlookout"

    move-object/from16 v34, v1

    const-string v1, "\u0412\u044b\u0433\u043b\u044f\u043d\u0443\u0442\u044c \u0432\u043f\u0440\u0430\u0432\u043e"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "wpn_next"

    move-object/from16 v35, v1

    const-string v1, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0442\u0438\u043f \u043f\u0430\u0442\u0440\u043e\u043d\u043e\u0432"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "quick_save"

    move-object/from16 v36, v1

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "quick_load"

    move-object/from16 v37, v1

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u0430\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "show_detector"

    move-object/from16 v38, v1

    const-string v1, "\u0414\u0435\u0442\u0435\u043a\u0442\u043e\u0440"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "safemode"

    move-object/from16 v39, v1

    const-string v1, "\u041e\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0438\u043b\u0438 \u043f\u043e\u0434\u043d\u044f\u0442\u044c \u043e\u0440\u0443\u0436\u0438\u0435"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "freelook"

    move-object/from16 v40, v1

    const-string v1, "\u041e\u0441\u043c\u043e\u0442\u0440\u0435\u0442\u044c\u0441\u044f (\u0434\u0435\u0440\u0436\u0430\u0442\u044c)"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom19"

    move-object/from16 v41, v1

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0431\u0440\u043e\u0441\u043e\u043a \u0433\u0440\u0430\u043d\u0430\u0442\u044b"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom18"

    move-object/from16 v42, v1

    const-string v1, "\u041a\u043e\u043b\u0435\u0441\u043e \u043a\u043e\u043c\u0430\u043d\u0434 \u043d\u0430\u043f\u0430\u0440\u043d\u0438\u043a\u0430\u043c"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom2"

    move-object/from16 v43, v1

    const-string v1, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a\u0438: \u0436\u0434\u0430\u0442\u044c \u0438\u043b\u0438 \u0438\u0434\u0442\u0438 \u0437\u0430 \u043c\u043d\u043e\u0439"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom1"

    move-object/from16 v44, v1

    const-string v1, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a\u0438: \u0431\u043e\u0439 \u0438\u043b\u0438 \u043d\u0435 \u0441\u0442\u0440\u0435\u043b\u044f\u0442\u044c"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom4"

    move-object/from16 v45, v1

    const-string v1, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a\u0438: \u0442\u0438\u0445\u0438\u0439 \u0440\u0435\u0436\u0438\u043c"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom5"

    move-object/from16 v54, v1

    const-string v1, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a\u0438: \u0441\u043e\u0431\u0438\u0440\u0430\u0442\u044c \u0434\u043e\u0431\u044b\u0447\u0443"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom14"

    move-object/from16 v55, v1

    const-string v1, "\u0414\u043e\u0437\u0438\u043c\u0435\u0442\u0440"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom13"

    move-object/from16 v56, v1

    const-string v1, "\u0421\u043d\u044f\u0442\u044c \u0438\u043b\u0438 \u043d\u0430\u0434\u0435\u0442\u044c \u0433\u043b\u0443\u0448\u0438\u0442\u0435\u043b\u044c"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom15"

    move-object/from16 v57, v1

    const-string v1, "\u0420\u0430\u0437\u0440\u044f\u0434\u0438\u0442\u044c \u0432\u0441\u0451 \u043e\u0440\u0443\u0436\u0438\u0435"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "cam_zoom_in"

    move-object/from16 v58, v1

    const-string v1, "\u041f\u0440\u043e\u0442\u0435\u0440\u0435\u0442\u044c \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u0433\u0430\u0437"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom20"

    move-object/from16 v59, v1

    const-string v1, "\u041a\u0430\u0440\u0442\u0430 \u041a\u041f\u041a"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "custom6"

    move-object/from16 v60, v1

    const-string v1, "\u0421\u043a\u0440\u044b\u0442\u044c \u0438\u043b\u0438 \u043f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    filled-new-array {v3, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    move-object/from16 v61, v12

    move-object/from16 v62, v14

    move-object/from16 v4, v16

    move-object/from16 v12, v19

    move-object/from16 v14, v21

    move-object/from16 v3, v22

    move-object/from16 v16, v23

    move-object/from16 v19, v27

    move-object/from16 v21, v29

    move-object/from16 v22, v30

    move-object/from16 v23, v31

    move-object/from16 v27, v35

    move-object/from16 v29, v37

    move-object/from16 v30, v38

    move-object/from16 v31, v39

    move-object/from16 v35, v43

    move-object/from16 v37, v45

    move-object/from16 v38, v54

    move-object/from16 v39, v55

    move-object/from16 v43, v59

    move-object/from16 v45, v1

    move-object/from16 v54, v2

    move-object v2, v6

    move-object v1, v8

    move-object v8, v9

    move-object v9, v11

    move-object/from16 v6, v17

    move-object/from16 v11, v18

    move-object/from16 v17, v24

    move-object/from16 v18, v25

    move-object/from16 v55, v26

    move-object/from16 v24, v32

    move-object/from16 v25, v33

    move-object/from16 v26, v34

    move-object/from16 v32, v40

    move-object/from16 v33, v41

    move-object/from16 v34, v42

    move-object/from16 v40, v56

    move-object/from16 v41, v57

    move-object/from16 v42, v58

    move-object/from16 v56, v0

    move-object v0, v10

    move-object v10, v13

    move-object/from16 v13, v20

    move-object/from16 v20, v28

    move-object/from16 v28, v36

    move-object/from16 v36, v44

    move-object/from16 v44, v60

    filled-new-array/range {v3 .. v45}, [[Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    const/16 v3, 0x60

    .line 83
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "A"

    filled-new-array {v3, v2, v4}, [Ljava/lang/Object;

    move-result-object v5

    const/16 v2, 0x61

    .line 84
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "B"

    filled-new-array {v2, v1, v3}, [Ljava/lang/Object;

    move-result-object v6

    const/16 v1, 0x63

    .line 85
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "X"

    filled-new-array {v1, v0, v2}, [Ljava/lang/Object;

    move-result-object v7

    const/16 v0, 0x64

    .line 86
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Y"

    move-object/from16 v2, v61

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v8

    const/16 v0, 0x66

    .line 87
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043b\u0435\u0432\u044b\u0439 \u0431\u0430\u043c\u043f\u0435\u0440"

    move-object/from16 v2, v56

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v9

    const/16 v0, 0x67

    .line 88
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043f\u0440\u0430\u0432\u044b\u0439 \u0431\u0430\u043c\u043f\u0435\u0440"

    move-object/from16 v2, v62

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v10

    const/16 v0, 0x68

    .line 89
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043b\u0435\u0432\u044b\u0439 \u043a\u0443\u0440\u043e\u043a"

    move-object/from16 v2, v55

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v11

    const/16 v0, 0x69

    .line 90
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043f\u0440\u0430\u0432\u044b\u0439 \u043a\u0443\u0440\u043e\u043a"

    move-object/from16 v2, v46

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v12

    const/16 v0, 0x6a

    .line 91
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u043b\u0435\u0432\u043e\u0433\u043e \u0441\u0442\u0438\u043a\u0430"

    move-object/from16 v2, v47

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v13

    const/16 v0, 0x6b

    .line 92
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u043f\u0440\u0430\u0432\u043e\u0433\u043e \u0441\u0442\u0438\u043a\u0430"

    move-object/from16 v2, v48

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v14

    const/16 v0, 0x13

    .line 93
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043a\u0440\u0435\u0441\u0442\u043e\u0432\u0438\u043d\u0430 \u0432\u0432\u0435\u0440\u0445"

    move-object/from16 v2, v49

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v15

    const/16 v0, 0x14

    .line 94
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043a\u0440\u0435\u0441\u0442\u043e\u0432\u0438\u043d\u0430 \u0432\u043d\u0438\u0437"

    move-object/from16 v2, v52

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v16

    const/16 v0, 0x15

    .line 95
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043a\u0440\u0435\u0441\u0442\u043e\u0432\u0438\u043d\u0430 \u0432\u043b\u0435\u0432\u043e"

    move-object/from16 v2, v50

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v17

    const/16 v0, 0x16

    .line 96
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043a\u0440\u0435\u0441\u0442\u043e\u0432\u0438\u043d\u0430 \u0432\u043f\u0440\u0430\u0432\u043e"

    move-object/from16 v2, v51

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v18

    const/16 v0, 0x6c

    .line 97
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u0421\u0442\u0430\u0440\u0442"

    move-object/from16 v2, v54

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v19

    const/16 v0, 0x6d

    .line 98
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u041d\u0430\u0437\u0430\u0434 (Select)"

    move-object/from16 v2, v53

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v20

    const/16 v0, 0x6e

    .line 99
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "gpGUIDE"

    const-string v2, "\u0446\u0435\u043d\u0442\u0440\u0430\u043b\u044c\u043d\u0430\u044f \u043a\u043d\u043e\u043f\u043a\u0430"

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v21

    filled-new-array/range {v5 .. v21}, [[Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GamepadActivity;->KEYS:[[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private assign([Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 322
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 323
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "gpad_"

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 324
    sget-object v1, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v1, v5

    if-eq v6, p1, :cond_0

    iget-object v7, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v7, v6}, Lru/stalker/anomaly/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    aget-object v6, v6, v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 325
    :cond_1
    aget-object p1, p1, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "gpad_custom"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 326
    invoke-direct {p0}, Lru/stalker/anomaly/GamepadActivity;->refresh()V

    return-void
.end method

.method static binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 108
    aget-object v0, p1, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gpad_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aget-object p1, p1, v1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private button(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const/16 v0, 0x10

    const v1, -0xeae9f1

    .line 338
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 339
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, -0x267fc9

    .line 340
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 v0, 0x12

    .line 341
    invoke-direct {p0, v0}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 342
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 343
    invoke-direct {p0, v1}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 344
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method static buttonName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_3

    .line 111
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 112
    :cond_0
    sget-object v0, Lru/stalker/anomaly/GamepadActivity;->KEYS:[[Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    const/4 v4, 0x1

    aget-object v4, v3, v4

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x2

    aget-object p0, v3, p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object p0

    .line 111
    :cond_3
    :goto_1
    const-string p0, "\u2014"

    return-object p0
.end method

.method private capture([Ljava/lang/String;)V
    .locals 3

    .line 296
    new-instance v0, Lru/stalker/anomaly/Lang$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/Lang$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x1

    aget-object v1, p1, v1

    .line 297
    invoke-virtual {v0, v1}, Lru/stalker/anomaly/Lang$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0443 \u043d\u0430 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u0435"

    .line 298
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/GamepadActivity;[Ljava/lang/String;)V

    .line 299
    const-string v2, "\u0423\u0431\u0440\u0430\u0442\u044c \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 300
    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 302
    new-instance v1, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/GamepadActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 308
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 310
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    :cond_0
    if-eqz v2, :cond_1

    .line 311
    new-instance v1, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1, v0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/GamepadActivity;[Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    :cond_1
    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 348
    invoke-virtual {p0}, Lru/stalker/anomaly/GamepadActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static fromKeyCode(I)Ljava/lang/String;
    .locals 6

    .line 117
    sget-object v0, Lru/stalker/anomaly/GamepadActivity;->KEYS:[[Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, p0, :cond_0

    const/4 p0, 0x1

    aget-object p0, v4, p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private hideBars()V
    .locals 3

    .line 358
    invoke-virtual {p0}, Lru/stalker/anomaly/GamepadActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    .line 359
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 360
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    .line 361
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 362
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 364
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 365
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void

    .line 368
    :cond_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private refresh()V
    .locals 12

    .line 278
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 279
    sget-object v0, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 280
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x6

    .line 281
    invoke-direct {p0, v6}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x9

    invoke-direct {p0, v8}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v8}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v6, 0x1

    .line 282
    aget-object v7, v4, v6

    const v8, -0x1d2619

    const/16 v9, 0xf

    invoke-direct {p0, v7, v9, v8}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 283
    iget-object v8, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v8, v4}, Lru/stalker/anomaly/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/anomaly/GamepadActivity;->buttonName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const v10, -0x267fc9

    invoke-direct {p0, v8, v9, v10}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    const v9, 0x800005

    .line 284
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 285
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    new-instance v7, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda12;

    invoke-direct {v7, p0, v4}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/GamepadActivity;[Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 288
    iget-object v4, p0, Lru/stalker/anomaly/GamepadActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v5, 0x33e2d9e7

    .line 290
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 291
    iget-object v5, p0, Lru/stalker/anomaly/GamepadActivity;->list:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private saveStick(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 258
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 259
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1, v0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/GamepadActivity;Ljava/io/File;Ljava/util/Map;)V

    const-string p1, "gpad-sens"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private stickSlider(Ljava/lang/String;Ljava/lang/String;FLjava/io/File;)Landroid/widget/LinearLayout;
    .locals 11

    .line 233
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 234
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0xe

    const v2, -0x1d2619

    .line 235
    const-string v3, ""

    invoke-direct {p0, v3, v1, v2}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 236
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x113

    .line 237
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 238
    invoke-static {p3}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, p4, p2, v2}, Lru/stalker/anomaly/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p3}, Lru/stalker/anomaly/GameSettings;->parse(Ljava/lang/String;F)F

    move-result v2

    div-float/2addr v2, p3

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    .line 239
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0x12c

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, 0x19

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v3, v2, -0x19

    .line 240
    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    const v3, -0x267fc9

    .line 241
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 242
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 243
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    new-instance v4, Lru/stalker/anomaly/GamepadActivity$1;

    move-object v5, p0

    move-object v7, p1

    move-object v9, p2

    move v10, p3

    move-object v8, p4

    invoke-direct/range {v4 .. v10}, Lru/stalker/anomaly/GamepadActivity$1;-><init>(Lru/stalker/anomaly/GamepadActivity;Landroid/widget/TextView;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;F)V

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 251
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 p1, 0x4

    .line 253
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1, p2, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 330
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 331
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    int-to-float p2, p2

    .line 333
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object v0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 31
    invoke-static {p1}, Lru/stalker/anomaly/Stage;->config(Landroid/content/Context;)Landroid/content/res/Configuration;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 32
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GamepadActivity;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$capture$10$ru-stalker-anomaly-GamepadActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 299
    const-string p2, ""

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/GamepadActivity;->assign([Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$capture$11$ru-stalker-anomaly-GamepadActivity([Ljava/lang/String;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 303
    invoke-static {p3}, Lru/stalker/anomaly/GamepadActivity;->fromKeyCode(I)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return p1

    .line 305
    :cond_0
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p4

    const/4 v0, 0x1

    if-ne p4, v0, :cond_1

    invoke-direct {p0, p1, p3}, Lru/stalker/anomaly/GamepadActivity;->assign([Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    :cond_1
    return v0
.end method

.method synthetic lambda$capture$12$ru-stalker-anomaly-GamepadActivity([Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 312
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getSource()I

    move-result p3

    const v0, 0x1000010

    and-int/2addr p3, v0

    const/4 v0, 0x0

    if-eqz p3, :cond_4

    invoke-virtual {p4}, Landroid/view/MotionEvent;->getAction()I

    move-result p3

    const/4 v1, 0x2

    if-eq p3, v1, :cond_0

    goto :goto_2

    :cond_0
    const/16 p3, 0x11

    .line 313
    invoke-virtual {p4, p3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p3

    const/16 v1, 0x17

    invoke-virtual {p4, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    invoke-static {p3, v1}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const/16 v1, 0x12

    .line 314
    invoke-virtual {p4, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v2, 0x16

    invoke-virtual {p4, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p4

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const v1, 0x3f19999a    # 0.6f

    cmpl-float v2, p3, v1

    if-gtz v2, :cond_2

    cmpl-float v1, p4, v1

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    cmpl-float p3, p3, p4

    if-lez p3, :cond_3

    .line 315
    const-string p3, "gpAXIS_TRIGGER_LEFT"

    goto :goto_1

    :cond_3
    const-string p3, "gpAXIS_TRIGGER_RIGHT"

    :goto_1
    invoke-direct {p0, p1, p3}, Lru/stalker/anomaly/GamepadActivity;->assign([Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_2
    return v0
.end method

.method synthetic lambda$onCreate$0$ru-stalker-anomaly-GamepadActivity(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 151
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pad_hide"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 152
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const-string v0, "pad_hide_joy"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    xor-int/lit8 v0, p2, 0x1

    .line 153
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p2, :cond_0

    const p2, 0x3ee66666    # 0.45f

    goto :goto_0

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method synthetic lambda$onCreate$1$ru-stalker-anomaly-GamepadActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 161
    iget-object p1, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pad_hide_joy"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$onCreate$2$ru-stalker-anomaly-GamepadActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 173
    iget-object p1, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pad_force"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$onCreate$3$ru-stalker-anomaly-GamepadActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 180
    iget-object p1, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pad_wheels"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$onCreate$4$ru-stalker-anomaly-GamepadActivity(Ljava/io/File;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 0
    if-eqz p3, :cond_0

    .line 193
    const-string p2, "on"

    goto :goto_0

    :cond_0
    const-string p2, "off"

    :goto_0
    const-string p3, "gamepad_invert_y"

    invoke-direct {p0, p1, p3, p2}, Lru/stalker/anomaly/GamepadActivity;->saveStick(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$5$ru-stalker-anomaly-GamepadActivity(Ljava/io/File;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 0
    if-eqz p3, :cond_0

    .line 200
    const-string p2, "1"

    goto :goto_0

    :cond_0
    const-string p2, "0"

    :goto_0
    const-string p3, "g_stick_sprint"

    invoke-direct {p0, p1, p3, p2}, Lru/stalker/anomaly/GamepadActivity;->saveStick(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$6$ru-stalker-anomaly-GamepadActivity(Landroid/view/View;)V
    .locals 7

    .line 213
    iget-object p1, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 214
    sget-object v0, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    aget-object v4, v4, v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "gpad_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 215
    :cond_0
    const-string v0, "gpad_custom"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 216
    invoke-direct {p0}, Lru/stalker/anomaly/GamepadActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$onCreate$7$ru-stalker-anomaly-GamepadActivity(Landroid/view/View;)V
    .locals 0

    .line 219
    invoke-virtual {p0}, Lru/stalker/anomaly/GamepadActivity;->finish()V

    return-void
.end method

.method synthetic lambda$refresh$9$ru-stalker-anomaly-GamepadActivity([Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 287
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GamepadActivity;->capture([Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$saveStick$8$ru-stalker-anomaly-GamepadActivity(Ljava/io/File;Ljava/util/Map;)V
    .locals 1

    .line 260
    invoke-virtual {p0}, Lru/stalker/anomaly/GamepadActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lru/stalker/anomaly/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 123
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 124
    const-string p1, "launcher_anomaly"

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/GamepadActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    .line 126
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 127
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, -0xeae9f1

    .line 128
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v1, 0x10

    .line 129
    invoke-direct {p0, v1}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    .line 130
    invoke-direct {p0, v2}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/GamepadActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 134
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 137
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    const-string v1, "\u0413\u0435\u0439\u043c\u043f\u0430\u0434"

    const/16 v3, 0x16

    const v4, -0x267fc9

    invoke-direct {p0, v1, v3, v4}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 140
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 141
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    const-string v1, ""

    const/16 v3, 0xd

    const v7, -0x65697c

    invoke-direct {p0, v1, v3, v7}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/GamepadActivity;->status:Landroid/widget/TextView;

    .line 143
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v3, "\u041f\u0440\u044f\u0442\u0430\u0442\u044c \u0441\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438, \u043a\u043e\u0433\u0434\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0451\u043d \u0433\u0435\u0439\u043c\u043f\u0430\u0434"

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x1d2619

    .line 147
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 148
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 149
    iget-object v8, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "pad_hide"

    invoke-interface {v8, v9, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-virtual {v1, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 150
    new-instance v8, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/GamepadActivity;)V

    invoke-virtual {v1, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 155
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance v8, Landroid/widget/CheckBox;

    invoke-direct {v8, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 157
    const-string v9, "\u041f\u0440\u044f\u0442\u0430\u0442\u044c \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u044f: \u0445\u043e\u0434\u0438\u0442\u044c \u043b\u0435\u0432\u044b\u043c \u0441\u0442\u0438\u043a\u043e\u043c, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u0441\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f"

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 158
    invoke-virtual {v8, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 159
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 160
    iget-object v9, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v10, "pad_hide_joy"

    invoke-interface {v9, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 161
    new-instance v9, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda2;

    invoke-direct {v9, p0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/GamepadActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 162
    invoke-virtual {v8, v10}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 163
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v9

    xor-int/2addr v9, v0

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 164
    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_0

    const v6, 0x3ee66666    # 0.45f

    :cond_0
    invoke-virtual {v8, v6}, Landroid/widget/CheckBox;->setAlpha(F)V

    .line 165
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 168
    const-string v6, "\u041f\u0440\u044f\u0442\u0430\u0442\u044c \u0441\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u0432\u0441\u0435\u0433\u0434\u0430 \u2014 \u0435\u0441\u043b\u0438 \u0433\u0435\u0439\u043c\u043f\u0430\u0434, \u043a\u043b\u0430\u0432\u0438\u0430\u0442\u0443\u0440\u0430 \u0438\u043b\u0438 \u043c\u044b\u0448\u044c \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442, \u0430 \u043a\u043d\u043e\u043f\u043a\u0438 \u043d\u0435 \u043f\u0440\u044f\u0447\u0443\u0442\u0441\u044f (\u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043d\u0435 \u0443\u0437\u043d\u0430\u043b \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e). \u0412 \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b \u043a\u0430\u0441\u0430\u043d\u0438\u044f \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u043a\u0430\u043a \u043e\u0431\u044b\u0447\u043d\u043e; \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0438 \u2014 \u0441\u043d\u044f\u0442\u044c \u0433\u0430\u043b\u043e\u0447\u043a\u0443"

    invoke-virtual {v1, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 170
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 171
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 172
    iget-object v6, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "pad_force"

    invoke-interface {v6, v8, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 173
    new-instance v5, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/GamepadActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 174
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 176
    const-string v5, "\u041a\u043e\u043b\u0451\u0441\u0430 \u043d\u0430 \u0431\u0430\u043c\u043f\u0435\u0440\u0430\u0445: \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u043f\u0440\u0430\u0432\u043e\u0433\u043e \u2014 \u043e\u0440\u0443\u0436\u0438\u0435, \u043b\u0435\u0432\u043e\u0433\u043e \u2014 \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u044b (\u0432\u044b\u0431\u043e\u0440 \u043f\u0440\u0430\u0432\u044b\u043c \u0441\u0442\u0438\u043a\u043e\u043c). \u041a\u043e\u0440\u043e\u0442\u043a\u043e\u0435 \u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u2014 \u043a\u0430\u043a \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043e \u043d\u0438\u0436\u0435"

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 177
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 178
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 179
    iget-object v5, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "pad_wheels"

    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 180
    new-instance v5, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/GamepadActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 181
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    iget-object v1, p0, Lru/stalker/anomaly/GamepadActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "game_dir"

    const/4 v6, 0x0

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 185
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 186
    :cond_1
    const-string v1, "gamepad_stick_sens_x"

    const v5, 0x3df5c28f    # 0.12f

    const-string v8, "\u041e\u0431\u0437\u043e\u0440 \u0441\u0442\u0438\u043a\u043e\u043c \u043f\u043e \u0433\u043e\u0440\u0438\u0437\u043e\u043d\u0442\u0430\u043b\u0438"

    invoke-direct {p0, v8, v1, v5, v6}, Lru/stalker/anomaly/GamepadActivity;->stickSlider(Ljava/lang/String;Ljava/lang/String;FLjava/io/File;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    const-string v1, "gamepad_stick_sens_y"

    const v5, 0x3e23d70a    # 0.16f

    const-string v8, "\u041e\u0431\u0437\u043e\u0440 \u0441\u0442\u0438\u043a\u043e\u043c \u043f\u043e \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u0438"

    invoke-direct {p0, v8, v1, v5, v6}, Lru/stalker/anomaly/GamepadActivity;->stickSlider(Ljava/lang/String;Ljava/lang/String;FLjava/io/File;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 189
    const-string v5, "\u0418\u043d\u0432\u0435\u0440\u0441\u0438\u044f \u043f\u043e \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u0438"

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 190
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 191
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 192
    const-string v5, "gamepad_invert_y"

    const-string v8, "off"

    invoke-static {p0, v6, v5, v8}, Lru/stalker/anomaly/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "on"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 193
    new-instance v5, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0, v6}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/GamepadActivity;Ljava/io/File;)V

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 194
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 196
    const-string v5, "\u0411\u0435\u0433, \u043a\u043e\u0433\u0434\u0430 \u043b\u0435\u0432\u044b\u0439 \u0441\u0442\u0438\u043a \u0434\u043e \u0443\u043f\u043e\u0440\u0430 \u0432\u043f\u0435\u0440\u0451\u0434"

    invoke-virtual {v1, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 197
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 198
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 199
    const-string v3, "g_stick_sprint"

    const-string v4, "1"

    invoke-static {p0, v6, v3, v4}, Lru/stalker/anomaly/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 200
    new-instance v3, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v6}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/GamepadActivity;Ljava/io/File;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 201
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    const-string v1, "\u0422\u0430\u043f \u043f\u043e \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044e \u2014 \u0437\u0430\u0442\u0435\u043c \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0443 \u043d\u0430 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u0435. \u0421\u0442\u0438\u043a\u0438: \u043b\u0435\u0432\u044b\u0439 \u2014 \u0445\u043e\u0434\u044c\u0431\u0430, \u043f\u0440\u0430\u0432\u044b\u0439 \u2014 \u043e\u0431\u0437\u043e\u0440."

    const/16 v3, 0xc

    invoke-direct {p0, v1, v3, v7}, Lru/stalker/anomaly/GamepadActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/GamepadActivity;->list:Landroid/widget/LinearLayout;

    .line 206
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 207
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x800005

    .line 210
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 211
    const-string v1, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    invoke-direct {p0, v1}, Lru/stalker/anomaly/GamepadActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 212
    new-instance v2, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/GamepadActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-direct {p0, v2}, Lru/stalker/anomaly/GamepadActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 219
    new-instance v3, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/GamepadActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GamepadActivity;->setContentView(Landroid/view/View;)V

    .line 225
    invoke-direct {p0}, Lru/stalker/anomaly/GamepadActivity;->hideBars()V

    .line 226
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->init(Landroid/content/Context;)V

    .line 227
    invoke-virtual {p0}, Lru/stalker/anomaly/GamepadActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->watch(Landroid/view/View;)V

    .line 228
    invoke-direct {p0}, Lru/stalker/anomaly/GamepadActivity;->refresh()V

    return-void
.end method

.method protected onResume()V
    .locals 8

    .line 265
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 267
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget v4, v0, v3

    .line 268
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 269
    invoke-virtual {v4}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v5

    if-nez v5, :cond_1

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1d

    if-lt v5, v6, :cond_0

    invoke-virtual {v4}, Landroid/view/InputDevice;->isExternal()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    invoke-virtual {v4}, Landroid/view/InputDevice;->getSources()I

    move-result v5

    const v6, 0x1000010

    and-int v7, v5, v6

    if-ne v7, v6, :cond_1

    and-int/lit16 v5, v5, 0x401

    const/16 v6, 0x401

    if-ne v5, v6, :cond_1

    .line 272
    invoke-virtual {v4}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 274
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity;->status:Landroid/widget/TextView;

    if-eqz v2, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0451\u043d: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    const-string v1, "\u0413\u0435\u0439\u043c\u043f\u0430\u0434 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u2014 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u043f\u043e \u043f\u0440\u043e\u0432\u043e\u0434\u0443 \u0438\u043b\u0438 \u0431\u043b\u044e\u0442\u0443\u0441\u0443"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 352
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 353
    invoke-direct {p0}, Lru/stalker/anomaly/GamepadActivity;->hideBars()V

    :cond_0
    return-void
.end method
