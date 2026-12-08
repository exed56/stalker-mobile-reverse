.class final Lru/stalker/anomaly/AimSettings;
.super Ljava/lang/Object;
.source "AimSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/AimSettings$IntCb;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0x267fc9

.field static final GYRO_AIM:I = 0x1

.field static final GYRO_ALWAYS:I = 0x2

.field static final GYRO_OFF:I = 0x0

.field private static final TEXT:I = -0x1d2619


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static aimLook(Landroid/content/SharedPreferences;)Z
    .locals 2

    .line 36
    const-string v0, "aim_look"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static assistOn(Landroid/content/SharedPreferences;)Z
    .locals 2

    .line 32
    const-string v0, "assist_on"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static assistStrength(Landroid/content/SharedPreferences;)F
    .locals 2

    .line 37
    const-string v0, "assist_str"

    const/16 v1, 0x3c

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    return p0
.end method

.method private static check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    .locals 1

    .line 144
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x1d2619

    .line 146
    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextColor(I)V

    const p0, -0x267fc9

    .line 147
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 148
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-object v0
.end method

.method static fireLook(Landroid/content/SharedPreferences;)Z
    .locals 2

    .line 34
    const-string v0, "fire_look"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static gyroInvertY(Landroid/content/SharedPreferences;)Z
    .locals 2

    .line 31
    const-string v0, "gyro_inv_y"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static gyroMode(Landroid/content/SharedPreferences;)I
    .locals 2

    .line 27
    const-string v0, "gyro_mode"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static gyroOn(Landroid/content/SharedPreferences;)Z
    .locals 2

    .line 29
    const-string v0, "gyro_on"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static gyroSens(Landroid/content/SharedPreferences;)F
    .locals 2

    .line 30
    const-string v0, "gyro_sens"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    return p0
.end method

.method static hasGyro(Landroid/content/Context;)Z
    .locals 1

    .line 42
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    if-eqz p0, :cond_1

    const/4 v0, 0x4

    .line 43
    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-nez v0, :cond_0

    const/16 v0, 0x10

    .line 44
    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 162
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x65697c

    .line 164
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 165
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method static synthetic lambda$show$0(Landroid/widget/TextView;I)V
    .locals 2

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f\u0430: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$show$1(Landroid/widget/TextView;I)V
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0421\u0438\u043b\u0430 \u043f\u043e\u043c\u043e\u0449\u0438: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$show$10(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 122
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$2(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Landroid/widget/RadioGroup;Landroid/widget/SeekBar;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V
    .locals 1

    .line 89
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "gyro_on"

    .line 90
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 91
    invoke-virtual {p2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    :goto_0
    const-string p1, "gyro_mode"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 92
    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0xa

    const-string p2, "gyro_sens"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "gyro_inv_y"

    .line 93
    invoke-virtual {p4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "assist_on"

    .line 94
    invoke-virtual {p5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "fire_look"

    .line 95
    invoke-virtual {p6}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "aim_look"

    .line 96
    invoke-virtual {p7}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "triggers_swap"

    .line 97
    invoke-virtual {p8}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 98
    invoke-virtual {p9}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0xa

    const-string p2, "assist_str"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 99
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    if-eqz p10, :cond_1

    .line 100
    invoke-interface {p10}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method static synthetic lambda$show$3(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 102
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$4(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 103
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$5(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 104
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$6(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 105
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$7(Ljava/lang/Runnable;Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 106
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$8(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 107
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$9(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 108
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 24
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static radio(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/RadioButton;
    .locals 1

    .line 153
    new-instance v0, Landroid/widget/RadioButton;

    invoke-direct {v0, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v0, p2}, Landroid/widget/RadioButton;->setId(I)V

    .line 155
    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x1d2619

    .line 156
    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setTextColor(I)V

    const p0, -0x267fc9

    .line 157
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    return-object v0
.end method

.method static show(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/app/AlertDialog;
    .locals 18

    move-object/from16 v0, p0

    .line 48
    invoke-static {v0}, Lru/stalker/anomaly/AimSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 49
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 50
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 51
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 52
    div-int/lit8 v4, v3, 0x2

    const/4 v5, 0x0

    invoke-virtual {v13, v3, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 54
    const-string v3, "\u041a\u043d\u043e\u043f\u043a\u0430 \u00ab\u041e\u0413\u041e\u041d\u042c\u00bb \u043f\u043e\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442 \u043a\u0430\u043c\u0435\u0440\u0443, \u0435\u0441\u043b\u0438 \u0432\u0435\u0441\u0442\u0438 \u043f\u043e \u043d\u0435\u0439 \u043f\u0430\u043b\u044c\u0446\u0435\u043c"

    invoke-static {v2}, Lru/stalker/anomaly/AimSettings;->fireLook(Landroid/content/SharedPreferences;)Z

    move-result v4

    invoke-static {v0, v3, v4}, Lru/stalker/anomaly/AimSettings;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v8

    .line 55
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    invoke-static {}, Lru/stalker/anomaly/Lang;->english()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "The AIM button turns the camera when you slide a finger on it (instead of leaning and zooming)"

    goto :goto_0

    :cond_0
    const-string v3, "\u041a\u043d\u043e\u043f\u043a\u0430 \u00ab\u041f\u0420\u0418\u0426\u0415\u041b\u00bb \u043f\u043e\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442 \u043a\u0430\u043c\u0435\u0440\u0443, \u0435\u0441\u043b\u0438 \u0432\u0435\u0441\u0442\u0438 \u043f\u043e \u043d\u0435\u0439 \u043f\u0430\u043b\u044c\u0446\u0435\u043c (\u0432\u043c\u0435\u0441\u0442\u043e \u0432\u044b\u0433\u043b\u044f\u0434\u044b\u0432\u0430\u043d\u0438\u044f \u0438 \u043f\u0440\u0438\u0431\u043b\u0438\u0436\u0435\u043d\u0438\u044f)"

    :goto_0
    invoke-static {v2}, Lru/stalker/anomaly/AimSettings;->aimLook(Landroid/content/SharedPreferences;)Z

    move-result v4

    invoke-static {v0, v3, v4}, Lru/stalker/anomaly/AimSettings;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v9

    .line 57
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    const-string v3, "triggers_swap"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "\u041a\u0443\u0440\u043a\u0438 \u043d\u0430 \u043a\u043e\u0440\u043f\u0443\u0441\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430: \u043b\u0435\u0432\u044b\u0439 \u2014 \u043e\u0433\u043e\u043d\u044c, \u043f\u0440\u0430\u0432\u044b\u0439 \u2014 \u043f\u0440\u0438\u0446\u0435\u043b (\u0434\u043b\u044f \u043b\u0435\u0432\u0448\u0435\u0439)"

    invoke-static {v0, v4, v3}, Lru/stalker/anomaly/AimSettings;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v10

    .line 60
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    invoke-static {v0}, Lru/stalker/anomaly/AimSettings;->hasGyro(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "\u0413\u0438\u0440\u043e\u0441\u043a\u043e\u043f: \u043a\u0430\u043c\u0435\u0440\u0430 \u043f\u043e\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442\u0441\u044f \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u043e\u043c"

    goto :goto_1

    .line 62
    :cond_1
    const-string v3, "\u0413\u0438\u0440\u043e\u0441\u043a\u043e\u043f: \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0434\u0430\u0442\u0447\u0438\u043a\u0430 \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f\u0430 \u043d\u0435\u0442 \u2014 \u043f\u043e\u0432\u043e\u0440\u043e\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u043e\u043c \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u0442"

    :goto_1
    invoke-static {v2}, Lru/stalker/anomaly/AimSettings;->gyroOn(Landroid/content/SharedPreferences;)Z

    move-result v4

    .line 61
    invoke-static {v0, v3, v4}, Lru/stalker/anomaly/AimSettings;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v3

    .line 63
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v4, Landroid/widget/RadioGroup;

    invoke-direct {v4, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v4, v5}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 66
    const-string v5, "\u0442\u043e\u043b\u044c\u043a\u043e \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435"

    invoke-static {v0, v5, v1}, Lru/stalker/anomaly/AimSettings;->radio(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/RadioButton;

    move-result-object v5

    const-string v6, "\u0432\u0441\u0435\u0433\u0434\u0430"

    const/4 v7, 0x2

    invoke-static {v0, v6, v7}, Lru/stalker/anomaly/AimSettings;->radio(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/RadioButton;

    move-result-object v6

    .line 67
    invoke-virtual {v4, v5}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 68
    invoke-virtual {v4, v6}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 69
    invoke-static {v2}, Lru/stalker/anomaly/AimSettings;->gyroMode(Landroid/content/SharedPreferences;)I

    move-result v5

    if-ne v5, v7, :cond_2

    move v1, v7

    :cond_2
    invoke-virtual {v4, v1}, Landroid/widget/RadioGroup;->check(I)V

    .line 70
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    const-string v1, ""

    invoke-static {v0, v1}, Lru/stalker/anomaly/AimSettings;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 72
    const-string v6, "gyro_sens"

    const/16 v7, 0x64

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    new-instance v12, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda0;

    invoke-direct {v12, v5}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    const/16 v14, 0xa

    const/16 v15, 0x12c

    invoke-static {v0, v14, v15, v11, v12}, Lru/stalker/anomaly/AimSettings;->slider(Landroid/content/Context;IIILru/stalker/anomaly/AimSettings$IntCb;)Landroid/widget/SeekBar;

    move-result-object v11

    .line 73
    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f\u0430: "

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "%"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    invoke-virtual {v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    const-string v5, "\u0418\u043d\u0432\u0435\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043f\u043e \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u0438"

    invoke-static {v2}, Lru/stalker/anomaly/AimSettings;->gyroInvertY(Landroid/content/SharedPreferences;)Z

    move-result v12

    invoke-static {v0, v5, v12}, Lru/stalker/anomaly/AimSettings;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v5

    .line 77
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    const-string v12, "\u041f\u043e\u043c\u043e\u0449\u044c \u0432 \u043d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0438: \u043f\u0440\u0438\u0446\u0435\u043b \u043f\u0440\u0438\u0442\u043e\u0440\u043c\u0430\u0436\u0438\u0432\u0430\u0435\u0442 \u043d\u0430 \u0432\u0440\u0430\u0433\u0435 \u0438 \u043f\u043e\u043c\u043e\u0433\u0430\u0435\u0442 \u0432\u0435\u0441\u0442\u0438 \u0435\u0433\u043e, \u043f\u0440\u0438 \u0432\u0445\u043e\u0434\u0435 \u0432 \u043f\u0440\u0438\u0446\u0435\u043b \u043c\u044f\u0433\u043a\u043e \u0434\u043e\u0432\u043e\u0434\u0438\u0442\u0441\u044f, \u043f\u0443\u043b\u0438 \u0447\u0443\u0442\u044c \u0434\u043e\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u044e\u0442 \u0432 \u0442\u0435\u043b\u043e \u2014 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0432\u0441\u0435\u0433\u0434\u0430 \u0443 \u0432\u0430\u0441"

    invoke-static {v2}, Lru/stalker/anomaly/AimSettings;->assistOn(Landroid/content/SharedPreferences;)Z

    move-result v15

    invoke-static {v0, v12, v15}, Lru/stalker/anomaly/AimSettings;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v12

    .line 80
    invoke-virtual {v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    invoke-static {v0, v1}, Lru/stalker/anomaly/AimSettings;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 82
    const-string v15, "assist_str"

    const/16 v7, 0x3c

    invoke-interface {v2, v15, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v14

    new-instance v7, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda2;

    invoke-direct {v7, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda2;-><init>(Landroid/widget/TextView;)V

    move-object/from16 v17, v3

    move-object/from16 v16, v4

    const/16 v3, 0xa

    const/16 v4, 0x64

    invoke-static {v0, v3, v4, v14, v7}, Lru/stalker/anomaly/AimSettings;->slider(Landroid/content/Context;IIILru/stalker/anomaly/AimSettings$IntCb;)Landroid/widget/SeekBar;

    move-result-object v3

    const/16 v4, 0x3c

    .line 83
    invoke-interface {v2, v15, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v14, "\u0421\u0438\u043b\u0430 \u043f\u043e\u043c\u043e\u0449\u0438: "

    invoke-direct {v7, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    const-string v1, "\u0412 \u0438\u0433\u0440\u0435 \u0438\u0445 \u043c\u043e\u0436\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u043e \u0432\u043a\u043b\u044e\u0447\u0430\u0442\u044c \u0438 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0430\u043c\u0438 \u00ab\u0413\u0418\u0420\u041e\u00bb \u0438 \u00ab\u041f\u041e\u041c\u041e\u0429\u042c\u00bb (\u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435, \u00ab\u041a\u043d\u043e\u043f\u043a\u0438\u2026\u00bb)."

    invoke-static {v0, v1}, Lru/stalker/anomaly/AimSettings;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    new-instance v1, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda3;

    move-object v6, v5

    move-object v5, v11

    move-object v7, v12

    move-object/from16 v4, v16

    move-object/from16 v12, p1

    move-object v11, v3

    move-object/from16 v3, v17

    invoke-direct/range {v1 .. v12}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda3;-><init>(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Landroid/widget/RadioGroup;Landroid/widget/SeekBar;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V

    .line 102
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 103
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v8, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 104
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v9, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 105
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v10, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 106
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda8;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v4, v2}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 107
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda9;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda9;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 108
    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda10;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda10;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v7, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 109
    new-instance v2, Lru/stalker/anomaly/AimSettings$1;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$1;-><init>(Ljava/lang/Runnable;)V

    .line 114
    invoke-virtual {v5, v2}, Landroid/widget/SeekBar;->setTag(Ljava/lang/Object;)V

    .line 115
    invoke-virtual {v11, v2}, Landroid/widget/SeekBar;->setTag(Ljava/lang/Object;)V

    .line 117
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {v2, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 119
    new-instance v3, Lru/stalker/anomaly/Lang$Builder;

    const v4, 0x10302d1

    invoke-direct {v3, v0, v4}, Lru/stalker/anomaly/Lang$Builder;-><init>(Landroid/content/Context;I)V

    const-string v0, "\u0413\u0438\u0440\u043e\u0441\u043a\u043e\u043f \u0438 \u043f\u043e\u043c\u043e\u0449\u044c \u0432 \u043d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0438"

    .line 120
    invoke-virtual {v3, v0}, Lru/stalker/anomaly/Lang$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 121
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/AimSettings$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    .line 122
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method private static slider(Landroid/content/Context;IIILru/stalker/anomaly/AimSettings$IntCb;)Landroid/widget/SeekBar;
    .locals 1

    .line 129
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sub-int/2addr p2, p1

    .line 130
    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int/2addr p3, p1

    .line 131
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p2, 0x0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 132
    new-instance p0, Lru/stalker/anomaly/AimSettings$2;

    invoke-direct {p0, p4, p1}, Lru/stalker/anomaly/AimSettings$2;-><init>(Lru/stalker/anomaly/AimSettings$IntCb;I)V

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-object v0
.end method
