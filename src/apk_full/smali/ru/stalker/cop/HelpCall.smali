.class final Lru/stalker/cop/HelpCall;
.super Landroid/view/View;
.source "HelpCall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/HelpCall$Host;
    }
.end annotation


# static fields
.field private static final ARRIVED:I = 0x5

.field private static final ASK:I = 0x1

.field private static final CALLING:I = 0x3

.field private static final CAME:I = 0x4

.field private static final CREAM:I = -0x131c38

.field private static final DIM:I = -0x65697c

.field private static final GOLD:I = -0xd4dcd

.field private static final GOLD_HI:I = -0x2c96

.field private static final GREEN:I = -0x8126a9

.field private static final IDLE:I = 0x0

.field private static final IN_ASK:I = 0x2

.field private static final IN_GOING:I = 0x3

.field private static final IN_NONE:I = 0x0

.field private static final IN_PILL:I = 0x4

.field private static final IN_SHOW:I = 0x1

.field private static final LEVELS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NOBODY:I = 0x6

.field private static final OPENING:I = 0x2

.field private static final PANEL_BOT:I = -0x9f0f1f6

.field private static final PANEL_TOP:I = -0x9dfe1e9

.field static final PREF:Ljava/lang/String; = "help_call"

.field static final PREF_X:Ljava/lang/String; = "help_call_x"

.field static final PREF_Y:Ljava/lang/String; = "help_call_y"

.field private static final RED:I = -0x1acdd5

.field private static final RED_HI:I = -0xa5bc

.field private static final RED_LO:I = -0x71e4ea

.field private static final STEEL:I = -0xc5c7d4

.field private static final TEXT:I = -0x171b28


# instance fields
.field private final artBadge:Landroid/graphics/Bitmap;

.field private final artGrip:Landroid/graphics/Bitmap;

.field private final artRadar:Landroid/graphics/Bitmap;

.field private avatarBmp:Landroid/graphics/Bitmap;

.field private avatarFor:I

.field private final bClose:Landroid/graphics/RectF;

.field private final bPrimary:Landroid/graphics/RectF;

.field private final bSecond:Landroid/graphics/RectF;

.field private final bThird:Landroid/graphics/RectF;

.field private final br:F

.field private busy:Z

.field private bx:F

.field private by:F

.field private cameFailed:Z

.field private chipX:F

.field private final d:F

.field private downAt:J

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private error:Ljava/lang/String;

.field private expanded:Z

.field private final h:Landroid/os/Handler;

.field private helpId:I

.field private helperNick:Ljava/lang/String;

.field private helperPortrait:I

.field private final host:Lru/stalker/cop/HelpCall$Host;

.field private inAt:J

.field private inError:Ljava/lang/String;

.field private inState:I

.field private incoming:Lorg/json/JSONObject;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private lastCallsPoll:J

.field private lastGuests:I

.field private lastIncomingAt:J

.field private lastLevel:Ljava/lang/String;

.field private lastLevelTitle:Ljava/lang/String;

.field private lastPoll:J

.field private left:I

.field private leftAt:J

.field private online:I

.field private final p:Landroid/graphics/Paint;

.field private final panel:Landroid/graphics/RectF;

.field private final path:Landroid/graphics/Path;

.field private final prefs:Landroid/content/SharedPreferences;

.field private pressBtn:Z

.field private pressed:I

.field private final r:Landroid/graphics/RectF;

.field private room:Lorg/json/JSONObject;

.field private final rr:Landroid/graphics/RectF;

.field private final seen:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private startBX:F

.field private startBY:F

.field private started:Z

.field private state:I

.field private stateAt:J

.field private final tBig:Landroid/text/TextPaint;

.field private final tBody:Landroid/text/TextPaint;

.field private final tBtn:Landroid/text/TextPaint;

.field private final tSmall:Landroid/text/TextPaint;

.field private final tTitle:Landroid/text/TextPaint;

.field private final tick:Ljava/lang/Runnable;

.field private final vib:Landroid/os/Vibrator;

.field private wasVisible:Z


# direct methods
.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/cop/HelpCall;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarted(Lru/stalker/cop/HelpCall;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/HelpCall;->started:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$misAnimating(Lru/stalker/cop/HelpCall;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->isAnimating()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstep(Lru/stalker/cop/HelpCall;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->step()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 71

    .line 951
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/cop/HelpCall;->LEVELS:Ljava/util/Map;

    .line 953
    const-string v69, "stancia_2"

    const-string v70, "\u0427\u0410\u042d\u0421"

    const-string v1, "l01_escape"

    const-string v2, "\u041a\u043e\u0440\u0434\u043e\u043d"

    const-string v3, "l02_garbage"

    const-string v4, "\u0421\u0432\u0430\u043b\u043a\u0430"

    const-string v5, "l03_agroprom"

    const-string v6, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c"

    const-string v7, "l03u_agr_underground"

    const-string v8, "\u041f\u043e\u0434\u0437\u0435\u043c\u0435\u043b\u044c\u044f \u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c\u0430"

    const-string v9, "l04_darkvalley"

    const-string v10, "\u0422\u0451\u043c\u043d\u0430\u044f \u0434\u043e\u043b\u0438\u043d\u0430"

    const-string v11, "l04u_labx18"

    const-string v12, "\u041b\u0430\u0431\u043e\u0440\u0430\u0442\u043e\u0440\u0438\u044f X-18"

    const-string v13, "l05_bar"

    const-string v14, "\u0411\u0430\u0440"

    const-string v15, "l06_rostok"

    const-string v16, "\u0414\u0438\u043a\u0430\u044f \u0442\u0435\u0440\u0440\u0438\u0442\u043e\u0440\u0438\u044f"

    const-string v17, "l07_military"

    const-string v18, "\u0410\u0440\u043c\u0435\u0439\u0441\u043a\u0438\u0435 \u0441\u043a\u043b\u0430\u0434\u044b"

    const-string v19, "l08_yantar"

    const-string v20, "\u042f\u043d\u0442\u0430\u0440\u044c"

    const-string v21, "l08u_brainlab"

    const-string v22, "\u041b\u0430\u0431\u043e\u0440\u0430\u0442\u043e\u0440\u0438\u044f X-16"

    const-string v23, "l10_radar"

    const-string v24, "\u0420\u0430\u0434\u0430\u0440"

    const-string v25, "l10u_bunker"

    const-string v26, "\u041b\u0430\u0431\u043e\u0440\u0430\u0442\u043e\u0440\u0438\u044f X-10"

    const-string v27, "l11_pripyat"

    const-string v28, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    const-string v29, "l12_stancia"

    const-string v30, "\u0427\u0410\u042d\u0421"

    const-string v31, "l12_stancia_2"

    const-string v32, "\u0427\u0410\u042d\u0421"

    const-string v33, "l12u_sarcofag"

    const-string v34, "\u0421\u0430\u0440\u043a\u043e\u0444\u0430\u0433"

    const-string v35, "l12u_control_monolith"

    const-string v36, "\u041c\u043e\u043d\u043e\u043b\u0438\u0442"

    const-string v37, "zaton"

    const-string v38, "\u0417\u0430\u0442\u043e\u043d"

    const-string v39, "jupiter"

    const-string v40, "\u042e\u043f\u0438\u0442\u0435\u0440"

    const-string v41, "jupiter_underground"

    const-string v42, "\u041f\u0443\u0442\u0435\u043f\u0440\u043e\u0432\u043e\u0434 \u00ab\u041f\u0440\u0438\u043f\u044f\u0442\u044c-1\u00bb"

    const-string v43, "pripyat"

    const-string v44, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    const-string v45, "labx8"

    const-string v46, "\u041b\u0430\u0431\u043e\u0440\u0430\u0442\u043e\u0440\u0438\u044f X-8"

    const-string v47, "marsh"

    const-string v48, "\u0411\u043e\u043b\u043e\u0442\u0430"

    const-string v49, "escape"

    const-string v50, "\u041a\u043e\u0440\u0434\u043e\u043d"

    const-string v51, "garbage"

    const-string v52, "\u0421\u0432\u0430\u043b\u043a\u0430"

    const-string v53, "agroprom"

    const-string v54, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c"

    const-string v55, "agroprom_underground"

    const-string v56, "\u041f\u043e\u0434\u0437\u0435\u043c\u0435\u043b\u044c\u044f \u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c\u0430"

    const-string v57, "darkvalley"

    const-string v58, "\u0422\u0451\u043c\u043d\u0430\u044f \u0434\u043e\u043b\u0438\u043d\u0430"

    const-string v59, "yantar"

    const-string v60, "\u042f\u043d\u0442\u0430\u0440\u044c"

    const-string v61, "red_forest"

    const-string v62, "\u0420\u044b\u0436\u0438\u0439 \u043b\u0435\u0441"

    const-string v63, "military"

    const-string v64, "\u0410\u0440\u043c\u0435\u0439\u0441\u043a\u0438\u0435 \u0441\u043a\u043b\u0430\u0434\u044b"

    const-string v65, "limansk"

    const-string v66, "\u041b\u0438\u043c\u0430\u043d\u0441\u043a"

    const-string v67, "hospital"

    const-string v68, "\u0413\u043e\u0441\u043f\u0438\u0442\u0430\u043b\u044c"

    filled-new-array/range {v1 .. v70}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x46

    if-ge v2, v3, :cond_0

    .line 962
    sget-object v3, Lru/stalker/cop/HelpCall;->LEVELS:Ljava/util/Map;

    aget-object v4, v0, v1

    aget-object v2, v0, v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cop/HelpCall$Host;)V
    .locals 10

    .line 134
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 88
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    .line 89
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    .line 92
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    .line 93
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/cop/HelpCall;->tTitle:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    .line 95
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/cop/HelpCall;->rr:Landroid/graphics/RectF;

    .line 96
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    iput-object v6, p0, Lru/stalker/cop/HelpCall;->path:Landroid/graphics/Path;

    const/high16 v6, -0x40800000    # -1.0f

    .line 99
    iput v6, p0, Lru/stalker/cop/HelpCall;->bx:F

    iput v6, p0, Lru/stalker/cop/HelpCall;->by:F

    const/4 v6, 0x0

    .line 106
    iput v6, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v7, -0x1

    .line 109
    iput v7, p0, Lru/stalker/cop/HelpCall;->online:I

    .line 111
    const-string v8, ""

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->helperNick:Ljava/lang/String;

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    .line 112
    iput v1, p0, Lru/stalker/cop/HelpCall;->helperPortrait:I

    .line 117
    iput v6, p0, Lru/stalker/cop/HelpCall;->inState:I

    .line 120
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    iput-object v9, p0, Lru/stalker/cop/HelpCall;->seen:Ljava/util/Set;

    .line 122
    iput-object v8, p0, Lru/stalker/cop/HelpCall;->inError:Ljava/lang/String;

    .line 125
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->bThird:Landroid/graphics/RectF;

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    .line 126
    iput v7, p0, Lru/stalker/cop/HelpCall;->pressed:I

    .line 128
    iput v7, p0, Lru/stalker/cop/HelpCall;->avatarFor:I

    const-wide/32 v8, -0x186a0

    .line 131
    iput-wide v8, p0, Lru/stalker/cop/HelpCall;->lastPoll:J

    iput-wide v8, p0, Lru/stalker/cop/HelpCall;->lastCallsPoll:J

    .line 205
    new-instance v8, Lru/stalker/cop/HelpCall$1;

    invoke-direct {v8, p0}, Lru/stalker/cop/HelpCall$1;-><init>(Lru/stalker/cop/HelpCall;)V

    iput-object v8, p0, Lru/stalker/cop/HelpCall;->tick:Ljava/lang/Runnable;

    .line 610
    iput-boolean v1, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    .line 135
    iput-object p2, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    .line 136
    const-string p2, "launcher_cop"

    const/4 v1, 0x4

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/cop/HelpCall;->prefs:Landroid/content/SharedPreferences;

    .line 137
    const-string p2, "vibrator"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Vibrator;

    iput-object p2, p0, Lru/stalker/cop/HelpCall;->vib:Landroid/os/Vibrator;

    .line 138
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->plaqueScale(Landroid/content/Context;)F

    move-result p1

    mul-float/2addr p2, p1

    iput p2, p0, Lru/stalker/cop/HelpCall;->d:F

    const/high16 p1, 0x41b00000    # 22.0f

    .line 139
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->br:F

    .line 140
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x131c38

    .line 141
    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    const p2, 0x3d75c28f    # 0.06f

    .line 142
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 143
    sget-object p2, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 144
    invoke-virtual {v5, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 145
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x171b28

    .line 146
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 147
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x65697c

    .line 148
    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setColor(I)V

    const p1, 0x3da3d70a    # 0.08f

    .line 149
    invoke-virtual {v3, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 150
    sget-object p2, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 151
    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 152
    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 153
    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 154
    invoke-virtual {p0, v6}, Lru/stalker/cop/HelpCall;->setWillNotDraw(Z)V

    const p1, 0x7f010445

    .line 155
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->art(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->artBadge:Landroid/graphics/Bitmap;

    const p1, 0x7f010447

    .line 156
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->art(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->artRadar:Landroid/graphics/Bitmap;

    const p1, 0x7f010446

    .line 157
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->art(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->artGrip:Landroid/graphics/Bitmap;

    return-void
.end method

.method private answer(Z)V
    .locals 3

    .line 458
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->incoming:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 460
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v1}, Lru/stalker/cop/HelpCall$Host;->quickSave()V

    :cond_1
    const/4 v1, 0x3

    .line 461
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->setIn(I)V

    .line 462
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/HelpCall;ZLorg/json/JSONObject;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private appear(JJ)F
    .locals 2

    .line 807
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    long-to-float p1, v0

    long-to-float p2, p3

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    sub-float p1, p2, p1

    mul-float p3, p1, p1

    mul-float/2addr p3, p1

    sub-float/2addr p2, p3

    return p2
.end method

.method private applyMine(Lorg/json/JSONObject;)V
    .locals 3

    .line 323
    const-string v0, "online"

    iget v1, p0, Lru/stalker/cop/HelpCall;->online:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/HelpCall;->online:I

    .line 324
    const-string v0, "left"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/HelpCall;->left:I

    .line 325
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/HelpCall;->leftAt:J

    .line 326
    const-string v0, "state"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 327
    const-string v1, "helper"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 328
    const-string v1, "came"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_2

    iget v1, p0, Lru/stalker/cop/HelpCall;->state:I

    if-ne v1, v2, :cond_2

    if-eqz p1, :cond_0

    .line 329
    const-string v0, "nick"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    :goto_0
    iput-object v0, p0, Lru/stalker/cop/HelpCall;->helperNick:Ljava/lang/String;

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 330
    const-string v1, "portrait"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :cond_1
    iput v0, p0, Lru/stalker/cop/HelpCall;->helperPortrait:I

    const/4 p1, 0x4

    .line 331
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->setState(I)V

    .line 332
    new-array p1, p1, [J

    fill-array-data p1, :array_0

    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->buzz([J)V

    return-void

    .line 333
    :cond_2
    const-string p1, "expired"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "canceled"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_3
    iget v1, p0, Lru/stalker/cop/HelpCall;->state:I

    if-ne v1, v2, :cond_5

    .line 334
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x6

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->setState(I)V

    :cond_5
    return-void

    nop

    :array_0
    .array-data 8
        0x0
        0x28
        0x3c
        0x28
    .end array-data
.end method

.method private art(I)Landroid/graphics/Bitmap;
    .locals 1

    .line 165
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private avatar(I)Landroid/graphics/Bitmap;
    .locals 1

    .line 1075
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->avatarBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/cop/HelpCall;->avatarFor:I

    if-eq v0, p1, :cond_1

    .line 1077
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/cop/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/HelpCall;->avatarBmp:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 1079
    iput-object v0, p0, Lru/stalker/cop/HelpCall;->avatarBmp:Landroid/graphics/Bitmap;

    .line 1081
    :goto_0
    iput p1, p0, Lru/stalker/cop/HelpCall;->avatarFor:I

    .line 1083
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->avatarBmp:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private buzz([J)V
    .locals 3

    .line 282
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->vib:Landroid/os/Vibrator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/HelpCall;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "vibro"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->vib:Landroid/os/Vibrator;

    const/4 v1, -0x1

    invoke-static {p1, v1}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method private call()V
    .locals 4

    const/4 v0, 0x0

    .line 375
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->cameFailed:Z

    const/4 v0, 0x2

    .line 376
    invoke-direct {p0, v0}, Lru/stalker/cop/HelpCall;->setState(I)V

    .line 377
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->level()Ljava/lang/String;

    move-result-object v0

    .line 378
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v1}, Lru/stalker/cop/HelpCall$Host;->squadMode()Ljava/lang/String;

    move-result-object v1

    .line 379
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, v1, v0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/HelpCall;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cancelCall()V
    .locals 2

    const/4 v0, 0x0

    .line 438
    invoke-direct {p0, v0}, Lru/stalker/cop/HelpCall;->setState(I)V

    .line 439
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda11;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private centerBox(FF)Landroid/graphics/RectF;
    .locals 3

    .line 868
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42000000    # 32.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 869
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 870
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, p2

    div-float/2addr v2, v1

    .line 871
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr p1, v0

    add-float/2addr p2, v2

    invoke-direct {v1, v0, v2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method private chip(Landroid/graphics/Canvas;FFLjava/lang/String;IJ)F
    .locals 5

    .line 979
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 980
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v1, -0x131c38

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 981
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 982
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    add-float/2addr v0, p2

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    add-float/2addr v2, p3

    invoke-virtual {v1, p2, p3, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 983
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 984
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    iget-object v4, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    long-to-double p6, p6

    const-wide v2, 0x4072c00000000000L    # 300.0

    div-double/2addr p6, v2

    .line 985
    invoke-static {p6, p7}, Ljava/lang/Math;->sin(D)D

    move-result-wide p6

    double-to-float p6, p6

    const p7, 0x3ecccccd    # 0.4f

    mul-float/2addr p6, p7

    const p7, 0x3f19999a    # 0.6f

    add-float/2addr p6, p7

    .line 986
    iget-object p7, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-static {p5, p6}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result p5

    invoke-virtual {p7, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 987
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p5

    add-float/2addr p5, p2

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p6

    add-float/2addr p6, p3

    const/high16 p7, 0x40800000    # 4.0f

    invoke-direct {p0, p7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p7

    iget-object v0, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, p6, p7, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 p5, 0x41b80000    # 23.0f

    .line 988
    invoke-direct {p0, p5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p5

    add-float/2addr p2, p5

    const/high16 p5, 0x418c0000    # 17.5f

    invoke-direct {p0, p5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p5

    add-float/2addr p5, p3

    iget-object p6, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {p1, p4, p2, p5, p6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 989
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p2

    add-float/2addr p1, p2

    iput p1, p0, Lru/stalker/cop/HelpCall;->chipX:F

    return p3
.end method

.method private chipRight(Landroid/graphics/Canvas;FLjava/lang/String;)V
    .locals 4

    .line 994
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 995
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v1, -0x131c38

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 996
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 997
    iget v1, p0, Lru/stalker/cop/HelpCall;->chipX:F

    add-float/2addr v1, v0

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42200000    # 40.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    return-void

    .line 998
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v2, p0, Lru/stalker/cop/HelpCall;->chipX:F

    add-float/2addr v0, v2

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v3, p2

    invoke-virtual {v1, v2, p2, v0, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 999
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1000
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    iget-object v3, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1001
    iget v0, p0, Lru/stalker/cop/HelpCall;->chipX:F

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x418c0000    # 17.5f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr p2, v1

    iget-object v1, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {p1, p3, v0, p2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 567
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private closeX(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .locals 11

    .line 1139
    iget v0, p2, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    sub-float/2addr v0, v2

    iget p2, p2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr p2, v1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    .line 1140
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float v4, v0, v4

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float v5, p2, v5

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v6, v0

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v3, p2

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1141
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1142
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v3, 0x3fe66666    # 1.8f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1143
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1144
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    iget v3, p0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    const v3, -0x131c38

    goto :goto_0

    :cond_0
    const v3, -0x65697c

    :goto_0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v5, v0, v1

    sub-float v6, p2, v1

    add-float v7, v0, v1

    add-float v8, p2, v1

    .line 1145
    iget-object v9, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1146
    iget-object v9, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move v10, v7

    move v7, v5

    move v5, v10

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1147
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1148
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private static dots(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x190

    .line 1013
    div-long/2addr p0, v0

    const-wide/16 v0, 0x4

    rem-long/2addr p0, v0

    long-to-int p0, p0

    if-nez p0, :cond_0

    .line 1014
    const-string p0, ""

    return-object p0

    :cond_0
    const/4 p1, 0x1

    if-ne p0, p1, :cond_1

    const-string p0, "."

    return-object p0

    :cond_1
    const/4 p1, 0x2

    if-ne p0, p1, :cond_2

    const-string p0, ".."

    return-object p0

    :cond_2
    const-string p0, "..."

    return-object p0
.end method

.method private dp(F)F
    .locals 1

    .line 171
    iget v0, p0, Lru/stalker/cop/HelpCall;->d:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawArrived(Landroid/graphics/Canvas;J)V
    .locals 13

    .line 1153
    iget-wide v2, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    const-wide/16 v4, 0x1a4

    invoke-direct {p0, v2, v3, v4, v5}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v2

    .line 1154
    iget-wide v3, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    sub-long v3, p2, v3

    const-wide/16 v5, 0x1838

    sub-long/2addr v3, v5

    long-to-float v3, v3

    const/high16 v4, 0x44480000    # 800.0f

    div-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v5, v3, v4

    if-ltz v5, :cond_0

    return-void

    :cond_0
    const/high16 v5, 0x43d20000    # 420.0f

    .line 1156
    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42000000    # 32.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v6, 0x42b00000    # 88.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    .line 1157
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v5

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v7, v9

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float v10, v4, v2

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v11

    mul-float/2addr v10, v11

    sub-float/2addr v8, v10

    const/high16 v10, 0x42480000    # 50.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    mul-float/2addr v10, v3

    sub-float/2addr v8, v10

    .line 1158
    new-instance v10, Landroid/graphics/RectF;

    add-float/2addr v5, v7

    add-float/2addr v6, v8

    invoke-direct {v10, v7, v8, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1159
    iget-object v5, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v5, v10}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    sub-float/2addr v4, v3

    mul-float/2addr v2, v4

    const v11, -0x8126a9

    .line 1160
    invoke-direct {p0, p1, v10, v11, v2}, Lru/stalker/cop/HelpCall;->drawCard(Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)V

    const/high16 v2, 0x41e00000    # 28.0f

    .line 1161
    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1162
    iget v2, v10, Landroid/graphics/RectF;->left:F

    const/high16 v12, 0x41800000    # 16.0f

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    add-float/2addr v2, v4

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget v5, p0, Lru/stalker/cop/HelpCall;->helperPortrait:I

    const v6, -0x8126a9

    move-object v0, p0

    move-object v1, p1

    move-wide v7, p2

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawFace(Landroid/graphics/Canvas;FFFIIJ)V

    move v7, v4

    .line 1163
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->artGrip:Landroid/graphics/Bitmap;

    iget v1, v10, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v1, v3

    const v3, 0x3fdeb852    # 1.74f

    mul-float v4, v7, v3

    add-float v3, v1, v4

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, v7

    add-float/2addr v4, v1

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    const/16 v6, 0xff

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    .line 1164
    iget v2, v10, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    mul-float v4, v7, v9

    add-float/2addr v2, v4

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    .line 1165
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v4, 0x41280000    # 10.5f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1166
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v3, v11}, Landroid/text/TextPaint;->setColor(I)V

    .line 1167
    iget v3, v10, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const-string v5, "\u041e\u0422\u0420\u042f\u0414 \u0412 \u0421\u0411\u041e\u0420\u0415"

    invoke-virtual {p1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1168
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1169
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const v4, -0x131c38

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1170
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->helperNick:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "\u041f\u043e\u0434\u043c\u043e\u0433\u0430"

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->helperNick:Ljava/lang/String;

    .line 1171
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0432 \u0417\u043e\u043d\u0435"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    iget v5, v10, Landroid/graphics/RectF;->right:F

    const/high16 v6, 0x42300000    # 44.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    sub-float/2addr v5, v2

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v5, v6}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v10, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42700000    # 60.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1172
    invoke-direct {p0, p1, v10}, Lru/stalker/cop/HelpCall;->closeX(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    return-void
.end method

.method private drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 749
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->rr:Landroid/graphics/RectF;

    sub-float v1, p3, p5

    sub-float v2, p4, p5

    add-float/2addr p3, p5

    add-float/2addr p4, p5

    invoke-virtual {v0, v1, v2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 750
    iget-object p3, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 751
    iget-object p3, p0, Lru/stalker/cop/HelpCall;->rr:Landroid/graphics/RectF;

    iget-object p4, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 p5, 0x0

    invoke-virtual {p1, p2, p5, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 752
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private drawAsk(Landroid/graphics/Canvas;J)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 886
    iget-wide v2, v0, Lru/stalker/cop/HelpCall;->stateAt:J

    const-wide/16 v4, 0x104

    invoke-direct {v0, v2, v3, v4, v5}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v2

    .line 887
    iget v3, v0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v4, 0x6

    const/4 v10, 0x1

    if-ne v3, v4, :cond_0

    move v11, v10

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    :goto_0
    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    move v12, v10

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    .line 888
    :goto_1
    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v4

    if-le v3, v4, :cond_2

    move v7, v10

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_3

    const/high16 v3, 0x440c0000    # 560.0f

    goto :goto_3

    :cond_3
    const/high16 v3, 0x43c80000    # 400.0f

    .line 889
    :goto_3
    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    if-eqz v7, :cond_4

    const/high16 v4, 0x43960000    # 300.0f

    goto :goto_4

    :cond_4
    const/high16 v4, 0x43e60000    # 460.0f

    :goto_4
    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-direct {v0, v3, v4}, Lru/stalker/cop/HelpCall;->centerBox(FF)Landroid/graphics/RectF;

    move-result-object v13

    .line 890
    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v4, 0x43820000    # 260.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5

    move v14, v10

    goto :goto_5

    :cond_5
    const/4 v14, 0x0

    .line 891
    :goto_5
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v3, v13}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v3, -0x1acdd5

    .line 892
    invoke-direct {v0, v1, v13, v2, v3}, Lru/stalker/cop/HelpCall;->drawPanel(Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    .line 893
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v3, 0x3d75c28f    # 0.06f

    mul-float/2addr v2, v3

    const v3, 0x3f70a3d7    # 0.94f

    add-float/2addr v2, v3

    .line 895
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v1, v2, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    const/high16 v8, 0x41a00000    # 20.0f

    const/high16 v15, 0x41600000    # 14.0f

    if-eqz v14, :cond_6

    .line 896
    invoke-direct {v0, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    goto :goto_6

    :cond_6
    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    :goto_6
    move/from16 v16, v2

    if-eqz v7, :cond_8

    const/high16 v2, 0x42a80000    # 84.0f

    .line 897
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v3

    if-eqz v14, :cond_7

    const v4, 0x3e851eb8    # 0.26f

    goto :goto_7

    :cond_7
    const v4, 0x3ea3d70a    # 0.32f

    :goto_7
    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    goto :goto_8

    :cond_8
    const/high16 v2, 0x42800000    # 64.0f

    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    :goto_8
    move v4, v2

    if-eqz v7, :cond_9

    .line 898
    iget v2, v13, Landroid/graphics/RectF;->left:F

    add-float v2, v2, v16

    add-float/2addr v2, v4

    goto :goto_9

    :cond_9
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    .line 899
    :goto_9
    iget v3, v13, Landroid/graphics/RectF;->top:F

    add-float v3, v3, v16

    if-eqz v7, :cond_a

    invoke-direct {v0, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    :cond_a
    add-float/2addr v3, v4

    move-wide/from16 v5, p2

    .line 900
    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawRadarArt(Landroid/graphics/Canvas;FFFJ)V

    if-eqz v7, :cond_b

    add-float/2addr v2, v4

    const/high16 v5, 0x41b00000    # 22.0f

    .line 901
    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v2, v5

    goto :goto_a

    :cond_b
    iget v2, v13, Landroid/graphics/RectF;->left:F

    add-float v2, v2, v16

    .line 902
    :goto_a
    iget v5, v13, Landroid/graphics/RectF;->right:F

    sub-float v5, v5, v16

    sub-float v6, v5, v2

    if-eqz v7, :cond_c

    .line 903
    iget v3, v13, Landroid/graphics/RectF;->top:F

    add-float v3, v3, v16

    goto :goto_b

    :cond_c
    add-float/2addr v3, v4

    invoke-direct {v0, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    :goto_b
    move v15, v3

    .line 904
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 905
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v5, -0xa5bc

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    if-eqz v11, :cond_d

    .line 906
    const-string v3, "\u0421\u0418\u0413\u041d\u0410\u041b \u041f\u041e\u0413\u0410\u0421"

    goto :goto_c

    :cond_d
    const-string v3, "\u0421\u0418\u0413\u041d\u0410\u041b \u0422\u0420\u0415\u0412\u041e\u0413\u0418"

    :goto_c
    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v4, v15

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 907
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tTitle:Landroid/text/TextPaint;

    if-eqz v14, :cond_e

    goto :goto_d

    :cond_e
    if-eqz v7, :cond_f

    const/high16 v8, 0x41d00000    # 26.0f

    goto :goto_d

    :cond_f
    const/high16 v8, 0x41c00000    # 24.0f

    :goto_d
    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    if-eqz v11, :cond_11

    .line 908
    iget-boolean v3, v0, Lru/stalker/cop/HelpCall;->cameFailed:Z

    if-eqz v3, :cond_10

    const-string v3, "\u041f\u043e\u0434\u043c\u043e\u0433\u0430 \u043d\u0435 \u0434\u043e\u0448\u043b\u0430"

    goto :goto_e

    :cond_10
    const-string v3, "\u041d\u0438\u043a\u0442\u043e \u043d\u0435 \u0443\u0441\u043f\u0435\u043b"

    goto :goto_e

    :cond_11
    const-string v3, "\u0412\u044b\u0437\u0432\u0430\u0442\u044c \u043f\u043e\u0434\u043c\u043e\u0433\u0443"

    :goto_e
    const/high16 v5, 0x42200000    # 40.0f

    if-eqz v14, :cond_12

    const/high16 v7, 0x42080000    # 34.0f

    goto :goto_f

    :cond_12
    move v7, v5

    :goto_f
    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    add-float/2addr v7, v15

    iget-object v8, v0, Lru/stalker/cop/HelpCall;->tTitle:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 909
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    if-eqz v14, :cond_13

    const/high16 v7, 0x41400000    # 12.0f

    goto :goto_10

    :cond_13
    const/high16 v7, 0x41580000    # 13.5f

    :goto_10
    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 910
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v7, -0x171b28

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setColor(I)V

    if-eqz v11, :cond_14

    .line 911
    iget-boolean v3, v0, Lru/stalker/cop/HelpCall;->cameFailed:Z

    if-eqz v3, :cond_14

    .line 912
    const-string v3, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440 \u043e\u0442\u043a\u043b\u0438\u043a\u043d\u0443\u043b\u0441\u044f, \u043d\u043e \u0442\u0430\u043a \u0438 \u043d\u0435 \u0432\u043e\u0448\u0451\u043b \u0432 \u0432\u0430\u0448\u0443 \u0417\u043e\u043d\u0443. \u041f\u043e\u0434\u0430\u0439\u0442\u0435 \u0441\u0438\u0433\u043d\u0430\u043b \u0435\u0449\u0451 \u0440\u0430\u0437 \u2014 \u043f\u0440\u0438\u0434\u0451\u0442 \u0434\u0440\u0443\u0433\u043e\u0439."

    goto :goto_11

    :cond_14
    if-eqz v11, :cond_15

    .line 914
    const-string v3, "\u0417\u0430 \u043f\u044f\u0442\u044c \u043c\u0438\u043d\u0443\u0442 \u043d\u0438\u043a\u0442\u043e \u043d\u0435 \u043e\u0442\u043a\u043b\u0438\u043a\u043d\u0443\u043b\u0441\u044f. \u041f\u043e\u0434\u0430\u0439\u0442\u0435 \u0441\u0438\u0433\u043d\u0430\u043b \u0435\u0449\u0451 \u0440\u0430\u0437 \u2014 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b \u0437\u0430\u0445\u043e\u0434\u044f\u0442 \u0432 \u0417\u043e\u043d\u0443 \u043f\u043e\u0441\u0442\u043e\u044f\u043d\u043d\u043e."

    goto :goto_11

    .line 915
    :cond_15
    const-string v3, "\u0421\u0438\u0433\u043d\u0430\u043b \u0443\u0432\u0438\u0434\u044f\u0442 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b \u0432 \u0441\u0435\u0442\u0438. \u041f\u0435\u0440\u0432\u044b\u0439, \u043a\u0442\u043e \u043e\u0442\u043a\u043b\u0438\u043a\u043d\u0435\u0442\u0441\u044f, \u043f\u0440\u0438\u0434\u0451\u0442 \u043a \u0432\u0430\u043c \u0432 \u043e\u0442\u0440\u044f\u0434 \u0436\u0438\u0432\u044b\u043c \u0431\u043e\u0439\u0446\u043e\u043c \u2014 \u0432 \u0432\u0430\u0448 \u043c\u0438\u0440 \u0438 \u0441\u044e\u0436\u0435\u0442."

    :goto_11
    if-eqz v14, :cond_16

    .line 916
    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    goto :goto_12

    :cond_16
    const/high16 v8, 0x42400000    # 48.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    :goto_12
    move/from16 v17, v8

    .line 917
    iget v8, v13, Landroid/graphics/RectF;->bottom:F

    sub-float v8, v8, v16

    sub-float v8, v8, v17

    .line 918
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->getFontSpacing()F

    move-result v4

    const v19, 0x3f8a3d71    # 1.08f

    mul-float v4, v4, v19

    if-eqz v14, :cond_17

    const/high16 v5, 0x42080000    # 34.0f

    .line 919
    :cond_17
    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float v5, v8, v5

    const/high16 v18, 0x42300000    # 44.0f

    const/high16 v19, 0x42500000    # 52.0f

    if-eqz v14, :cond_18

    move/from16 v7, v18

    goto :goto_13

    :cond_18
    move/from16 v7, v19

    :goto_13
    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    add-float/2addr v7, v15

    sub-float/2addr v5, v7

    div-float/2addr v5, v4

    float-to-int v4, v5

    const/4 v5, 0x4

    .line 920
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v5, v8

    move v8, v4

    move v4, v2

    move-object v2, v3

    .line 921
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    if-eqz v14, :cond_19

    move/from16 v7, v18

    goto :goto_14

    :cond_19
    move/from16 v7, v19

    :goto_14
    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    add-float/2addr v7, v15

    move/from16 v18, v5

    move v5, v7

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    move/from16 v9, v18

    const v10, -0xa5bc

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFFLandroid/text/Layout$Alignment;I)F

    move-result v2

    move v8, v6

    if-eqz v14, :cond_1a

    const/high16 v1, 0x42480000    # 50.0f

    goto :goto_15

    :cond_1a
    const/high16 v1, 0x42700000    # 60.0f

    .line 923
    :goto_15
    invoke-direct {v0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr v15, v1

    add-float v3, v15, v2

    .line 924
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v1}, Lru/stalker/cop/HelpCall$Host;->level()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/cop/HelpCall;->levelTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 925
    iget v1, v0, Lru/stalker/cop/HelpCall;->online:I

    if-gez v1, :cond_1b

    const-string v1, "\u0418\u0449\u0435\u043c \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u2026"

    goto :goto_16

    :cond_1b
    if-nez v1, :cond_1c

    const-string v1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0432 \u0441\u0435\u0442\u0438 \u0442\u0438\u0445\u043e"

    goto :goto_16

    :cond_1c
    const-string v2, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v5, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    const-string v6, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-static {v1, v6, v2, v5}, Lru/stalker/cop/HelpCall;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0412 \u0441\u0435\u0442\u0438: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 926
    :goto_16
    iget v2, v0, Lru/stalker/cop/HelpCall;->online:I

    if-lez v2, :cond_1d

    const v2, -0x8126a9

    goto :goto_17

    :cond_1d
    const v2, -0x65697c

    :goto_17
    move-wide/from16 v6, p2

    move v5, v2

    move v2, v4

    move-object v4, v1

    move-object/from16 v1, p1

    .line 925
    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/HelpCall;->chip(Landroid/graphics/Canvas;FFLjava/lang/String;IJ)F

    move-result v3

    move v4, v2

    if-eqz v14, :cond_1e

    .line 927
    invoke-direct {v0, v1, v3, v14}, Lru/stalker/cop/HelpCall;->chipRight(Landroid/graphics/Canvas;FLjava/lang/String;)V

    .line 928
    :cond_1e
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1f

    .line 929
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 930
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const/high16 v5, 0x41480000    # 12.5f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 931
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    move v5, v3

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    move v6, v8

    const/4 v8, 0x2

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFFLandroid/text/Layout$Alignment;I)F

    .line 932
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v2, -0x171b28

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    goto :goto_18

    :cond_1f
    move v6, v8

    :goto_18
    const/high16 v1, 0x41200000    # 10.0f

    .line 935
    invoke-direct {v0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    const/high16 v2, 0x43020000    # 130.0f

    .line 936
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v6, v3

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 937
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v5, v13, Landroid/graphics/RectF;->right:F

    sub-float v5, v5, v16

    sub-float/2addr v5, v2

    iget v2, v13, Landroid/graphics/RectF;->right:F

    sub-float v2, v2, v16

    add-float v8, v9, v17

    invoke-virtual {v3, v5, v9, v2, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 938
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v1

    invoke-virtual {v2, v4, v9, v3, v8}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v12, :cond_21

    .line 940
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    invoke-static/range {p2 .. p3}, Lru/stalker/cop/HelpCall;->dots(J)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041e\u0422\u041a\u0420\u042b\u0412\u0410\u0415\u041c \u041e\u0422\u0420\u042f\u0414"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const v6, -0x1acdd5

    const/4 v4, 0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 941
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 942
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_20

    const/4 v5, 0x1

    goto :goto_19

    :cond_20
    const/4 v5, 0x0

    :goto_19
    const/4 v6, 0x0

    const-string v3, "\u041e\u0422\u041c\u0415\u041d\u0410"

    const/4 v4, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    goto :goto_1e

    .line 944
    :cond_21
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    if-eqz v11, :cond_22

    const-string v1, "\u041f\u041e\u0414\u0410\u0422\u042c \u0421\u041d\u041e\u0412\u0410"

    goto :goto_1a

    :cond_22
    const-string v1, "\u041f\u041e\u0414\u0410\u0422\u042c \u0421\u0418\u0413\u041d\u0410\u041b"

    :goto_1a
    move-object v3, v1

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    if-nez v1, :cond_23

    const/4 v5, 0x1

    goto :goto_1b

    :cond_23
    const/4 v5, 0x0

    :goto_1b
    const v6, -0x1acdd5

    const/4 v4, 0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 945
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    if-eqz v11, :cond_24

    const-string v1, "\u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    goto :goto_1c

    :cond_24
    const-string v1, "\u041e\u0422\u041c\u0415\u041d\u0410"

    :goto_1c
    move-object v3, v1

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_25

    move v5, v4

    goto :goto_1d

    :cond_25
    const/4 v5, 0x0

    :goto_1d
    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 947
    :goto_1e
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p6

    const/high16 v4, 0x41100000    # 9.0f

    .line 813
    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 814
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    if-eqz p5, :cond_0

    .line 815
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const v7, 0x3f7851ec    # 0.97f

    invoke-virtual {v1, v7, v7, v5, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    :cond_0
    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x40000000    # 2.0f

    if-eqz p4, :cond_9

    .line 817
    iget-object v7, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 818
    iget-object v7, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/RadialGradient;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    iget v11, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v12

    const v13, 0x3f333333    # 0.7f

    mul-float/2addr v12, v13

    const v13, 0x3eb33333    # 0.35f

    invoke-static {v3, v13}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v13

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 819
    iget-object v7, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v9, v2, Landroid/graphics/RectF;->left:F

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v11

    sub-float/2addr v9, v11

    iget v11, v2, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v12

    sub-float/2addr v11, v12

    iget v12, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    add-float/2addr v12, v10

    iget v10, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v13

    add-float/2addr v10, v13

    invoke-virtual {v7, v9, v11, v12, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 820
    iget-object v7, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v7, -0xd4dcd

    const v9, -0x8126a9

    if-ne v3, v9, :cond_1

    const v10, -0x641092

    :goto_0
    move/from16 v16, v10

    goto :goto_1

    :cond_1
    if-ne v3, v7, :cond_2

    const/16 v10, -0x2c96

    goto :goto_0

    :cond_2
    const v10, -0xa5bc

    goto :goto_0

    :goto_1
    if-ne v3, v9, :cond_3

    const v10, -0xc175d6

    :goto_2
    move/from16 v17, v10

    goto :goto_3

    :cond_3
    if-ne v3, v7, :cond_4

    const v10, -0x4fdee6

    goto :goto_2

    :cond_4
    const v10, -0x71e4ea

    goto :goto_2

    .line 823
    :goto_3
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 824
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget v13, v2, Landroid/graphics/RectF;->top:F

    iget v15, v2, Landroid/graphics/RectF;->bottom:F

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 825
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 826
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 827
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget v13, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    const v17, 0xffffff

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, 0x40ffffff    # 7.9999995f

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 828
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v11, v2, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v12

    add-float/2addr v11, v12

    iget v12, v2, Landroid/graphics/RectF;->top:F

    const/high16 v13, 0x3fc00000    # 1.5f

    invoke-direct {v0, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v13

    add-float/2addr v12, v13

    iget v13, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v14

    sub-float/2addr v13, v14

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 829
    iget-object v10, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v4, v4, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 830
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 831
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    if-eq v3, v9, :cond_5

    if-ne v3, v7, :cond_6

    :cond_5
    const v8, -0xebecf2

    :cond_6
    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 832
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    const/4 v8, 0x0

    if-eq v3, v9, :cond_8

    if-ne v3, v7, :cond_7

    goto :goto_4

    :cond_7
    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    goto :goto_5

    :cond_8
    :goto_4
    move v3, v8

    :goto_5
    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    const/high16 v7, -0x80000000

    invoke-virtual {v4, v3, v8, v5, v7}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    goto :goto_7

    .line 834
    :cond_9
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    if-eqz p5, :cond_a

    const v7, -0xd3d5de

    goto :goto_6

    :cond_a
    const v7, -0xe1e2e9

    :goto_6
    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 835
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 836
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 837
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 838
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v5, -0xb5b8c6

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 839
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x3f000000    # 0.5f

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    add-float/2addr v5, v8

    iget v8, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    add-float/2addr v8, v9

    iget v9, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    sub-float/2addr v9, v10

    iget v10, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    sub-float/2addr v10, v7

    invoke-virtual {v3, v5, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 840
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 841
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 842
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    const v4, -0x131c38

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 843
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 845
    :goto_7
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v5

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 846
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    move-object/from16 v7, p3

    invoke-static {v7, v3, v4, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 847
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    iget-object v7, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->descent()F

    move-result v7

    add-float/2addr v5, v7

    div-float/2addr v5, v6

    sub-float/2addr v2, v5

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 848
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tBtn:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 849
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;J)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 703
    iget v2, v0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v3, 0x4

    const/4 v7, 0x3

    if-eq v2, v7, :cond_1

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v4, 0x1

    :goto_1
    move v8, v4

    .line 704
    iget-boolean v4, v0, Lru/stalker/cop/HelpCall;->pressBtn:Z

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Lru/stalker/cop/HelpCall;->dragging:Z

    if-nez v4, :cond_2

    const v4, 0x3f6b851f    # 0.92f

    goto :goto_2

    :cond_2
    move v4, v9

    .line 705
    :goto_2
    iget v5, v0, Lru/stalker/cop/HelpCall;->br:F

    mul-float/2addr v5, v4

    if-ne v2, v3, :cond_3

    const v2, -0x8126a9

    goto :goto_3

    :cond_3
    const v2, -0xa5bc

    :goto_3
    move v10, v2

    if-eqz v8, :cond_4

    const-wide/16 v2, 0x640

    .line 708
    rem-long v2, p2, v2

    long-to-float v2, v2

    const/high16 v3, 0x44c80000    # 1600.0f

    div-float/2addr v2, v3

    .line 709
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 710
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float v6, v9, v2

    mul-float/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 711
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v4

    invoke-static {v10, v6}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 712
    iget v3, v0, Lru/stalker/cop/HelpCall;->bx:F

    iget v4, v0, Lru/stalker/cop/HelpCall;->by:F

    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v2, v6

    const v6, 0x3f8a3d71    # 1.08f

    add-float/2addr v2, v6

    mul-float/2addr v2, v5

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 713
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 716
    :cond_4
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 717
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/RadialGradient;

    iget v12, v0, Lru/stalker/cop/HelpCall;->bx:F

    iget v3, v0, Lru/stalker/cop/HelpCall;->by:F

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float v13, v3, v6

    const v3, 0x3faccccd    # 1.35f

    mul-float v14, v5, v3

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v15, -0x67000000

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 718
    iget v2, v0, Lru/stalker/cop/HelpCall;->bx:F

    iget v3, v0, Lru/stalker/cop/HelpCall;->by:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v3, v6

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v14, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 719
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 720
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->artBadge:Landroid/graphics/Bitmap;

    iget v3, v0, Lru/stalker/cop/HelpCall;->bx:F

    move v6, v4

    iget v4, v0, Lru/stalker/cop/HelpCall;->by:F

    move v11, v6

    const/16 v6, 0xff

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    move-object v6, v0

    move v12, v5

    if-eqz v8, :cond_7

    .line 722
    iget v0, v6, Lru/stalker/cop/HelpCall;->state:I

    if-ne v0, v7, :cond_5

    invoke-direct {v6}, Lru/stalker/cop/HelpCall;->leftNow()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43960000    # 300.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 723
    :cond_5
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 724
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-direct {v6, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 725
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 726
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 727
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v1, v6, Lru/stalker/cop/HelpCall;->bx:F

    sub-float/2addr v1, v12

    const/high16 v2, 0x40200000    # 2.5f

    invoke-direct {v6, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    sub-float/2addr v1, v3

    iget v3, v6, Lru/stalker/cop/HelpCall;->by:F

    sub-float/2addr v3, v12

    invoke-direct {v6, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, v6, Lru/stalker/cop/HelpCall;->bx:F

    add-float/2addr v4, v12

    invoke-direct {v6, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget v5, v6, Lru/stalker/cop/HelpCall;->by:F

    add-float/2addr v5, v12

    invoke-direct {v6, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    add-float/2addr v5, v2

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 728
    iget-object v1, v6, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    const/high16 v0, 0x43b40000    # 360.0f

    mul-float v3, v9, v0

    const/4 v4, 0x0

    iget-object v5, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x3d4c0000    # -90.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    move-object v1, v0

    .line 729
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 730
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 732
    iget v0, v6, Lru/stalker/cop/HelpCall;->state:I

    if-ne v0, v7, :cond_6

    invoke-direct {v6}, Lru/stalker/cop/HelpCall;->leftNow()I

    move-result v0

    invoke-static {v0}, Lru/stalker/cop/HelpCall;->mmss(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_6
    const-string v0, "\u0418\u0414\u0401\u0422"

    .line 733
    :goto_4
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v3, 0x41180000    # 9.5f

    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 734
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    .line 735
    iget-object v3, v6, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v4, v6, Lru/stalker/cop/HelpCall;->bx:F

    div-float/2addr v2, v11

    sub-float/2addr v4, v2

    iget v5, v6, Lru/stalker/cop/HelpCall;->by:F

    add-float/2addr v5, v12

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {v6, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    add-float/2addr v5, v7

    iget v7, v6, Lru/stalker/cop/HelpCall;->bx:F

    add-float/2addr v7, v2

    iget v2, v6, Lru/stalker/cop/HelpCall;->by:F

    add-float/2addr v2, v12

    const/high16 v8, 0x41880000    # 17.0f

    invoke-direct {v6, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    add-float/2addr v2, v8

    invoke-virtual {v3, v4, v5, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 736
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v3, -0x33f1f2f6    # -3.72378E7f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 737
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x40d00000    # 6.5f

    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    iget-object v5, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 738
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 739
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 740
    iget v2, v6, Lru/stalker/cop/HelpCall;->bx:F

    iget-object v3, v6, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x40600000    # 3.5f

    invoke-direct {v6, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 741
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 742
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v1, -0x65697c

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    :cond_7
    return-void
.end method

.method private drawCalling(Landroid/graphics/Canvas;J)V
    .locals 13

    .line 1019
    iget-wide v2, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    const-wide/16 v4, 0x140

    invoke-direct {p0, v2, v3, v4, v5}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v2

    const/high16 v3, 0x43be0000    # 380.0f

    .line 1020
    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v7, 0x42000000    # 32.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x42d00000    # 104.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1021
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v5, v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float/2addr v10, v2

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v11

    mul-float/2addr v10, v11

    sub-float/2addr v6, v10

    .line 1022
    new-instance v10, Landroid/graphics/RectF;

    add-float/2addr v3, v5

    add-float/2addr v4, v6

    invoke-direct {v10, v5, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1023
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v3, v10}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v3, -0x1acdd5

    .line 1024
    invoke-direct {p0, p1, v10, v3, v2}, Lru/stalker/cop/HelpCall;->drawCard(Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)V

    const/high16 v2, 0x42100000    # 36.0f

    .line 1025
    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1026
    iget v2, v10, Landroid/graphics/RectF;->left:F

    const/high16 v11, 0x41600000    # 14.0f

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    add-float/2addr v2, v4

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    move-object v0, p0

    move-object v1, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawRadarArt(Landroid/graphics/Canvas;FFFJ)V

    .line 1027
    iget v2, v10, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    mul-float/2addr v4, v8

    add-float/2addr v2, v4

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    .line 1028
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v4, 0x41280000    # 10.5f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1029
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v4, -0xa5bc

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1030
    iget v3, v10, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const-string v5, "\u0421\u0418\u0413\u041d\u0410\u041b \u041f\u041e\u0414\u0410\u041d"

    invoke-virtual {p1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1031
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1032
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const v4, -0x131c38

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1033
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->leftNow()I

    move-result v3

    invoke-static {v3}, Lru/stalker/cop/HelpCall;->mmss(I)Ljava/lang/String;

    move-result-object v3

    .line 1034
    iget v4, v10, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42500000    # 52.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1035
    iget-object v4, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 1036
    iget-object v4, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v5, -0x65697c

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1037
    iget-object v4, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v5, 0x41300000    # 11.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1038
    iget v4, p0, Lru/stalker/cop/HelpCall;->online:I

    if-lez v4, :cond_0

    const-string v5, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v6, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    const-string v12, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-static {v4, v12, v5, v6}, Lru/stalker/cop/HelpCall;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v12, "\u0432\u0438\u0434\u044f\u0442 "

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    const-string v4, "\u0436\u0434\u0451\u043c \u043e\u0442\u043a\u043b\u0438\u043a\u0430"

    :goto_0
    add-float/2addr v3, v2

    .line 1039
    invoke-direct {p0, v9}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget v5, v10, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x42480000    # 50.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    .line 1038
    invoke-virtual {p1, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1041
    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    iget v4, v10, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    sub-float/2addr v4, v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float/2addr v4, v6

    div-float/2addr v4, v8

    .line 1042
    iget-object v6, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v7, v10, Landroid/graphics/RectF;->bottom:F

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    sub-float/2addr v7, v9

    sub-float/2addr v7, v3

    add-float/2addr v4, v2

    iget v3, v10, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float/2addr v3, v8

    invoke-virtual {v6, v2, v7, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1043
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v5, v10, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1044
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v3, p0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez v3, :cond_1

    move v5, v8

    goto :goto_1

    :cond_1
    move v5, v7

    :goto_1
    const/4 v6, 0x0

    const-string v3, "\u0421\u0412\u0415\u0420\u041d\u0423\u0422\u042c"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 1045
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v1, p0, Lru/stalker/cop/HelpCall;->pressed:I

    if-ne v1, v8, :cond_2

    move v5, v8

    goto :goto_2

    :cond_2
    move v5, v7

    :goto_2
    const/4 v6, 0x0

    const-string v3, "\u041f\u041e\u0413\u0410\u0421\u0418\u0422\u042c"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    return-void
.end method

.method private drawCame(Landroid/graphics/Canvas;J)V
    .locals 13

    .line 1115
    iget-wide v2, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    const-wide/16 v4, 0x168

    invoke-direct {p0, v2, v3, v4, v5}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v2

    const/high16 v3, 0x43c80000    # 400.0f

    .line 1116
    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1117
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v3

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v2

    const/high16 v10, 0x42200000    # 40.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    mul-float/2addr v8, v10

    sub-float/2addr v7, v8

    .line 1118
    new-instance v10, Landroid/graphics/RectF;

    add-float/2addr v3, v6

    add-float/2addr v4, v7

    invoke-direct {v10, v6, v7, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1119
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v3, v10}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v11, -0x8126a9

    .line 1120
    invoke-direct {p0, p1, v10, v11, v2}, Lru/stalker/cop/HelpCall;->drawCard(Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)V

    .line 1121
    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1122
    iget v2, v10, Landroid/graphics/RectF;->left:F

    const/high16 v12, 0x41800000    # 16.0f

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    add-float/2addr v2, v4

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget v5, p0, Lru/stalker/cop/HelpCall;->helperPortrait:I

    const v6, -0x8126a9

    move-object v0, p0

    move-object v1, p1

    move-wide v7, p2

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawFace(Landroid/graphics/Canvas;FFFIIJ)V

    move v7, v4

    .line 1123
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->artGrip:Landroid/graphics/Bitmap;

    iget v1, v10, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v1, v3

    const v3, 0x3fdeb852    # 1.74f

    mul-float v4, v7, v3

    add-float v3, v1, v4

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, v7

    add-float/2addr v4, v1

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    const/16 v6, 0xff

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    .line 1124
    iget v2, v10, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    mul-float v4, v7, v9

    add-float/2addr v2, v4

    invoke-direct {p0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float v4, v2, v3

    iget v2, v10, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    sub-float v6, v2, v4

    .line 1125
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v3, 0x41280000    # 10.5f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1126
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v2, v11}, Landroid/text/TextPaint;->setColor(I)V

    .line 1127
    invoke-static/range {p2 .. p3}, Lru/stalker/cop/HelpCall;->dots(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u041f\u041e\u0414\u041c\u041e\u0413\u0410 \u0418\u0414\u0401\u0422"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v10, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget-object v5, p0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1128
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1129
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const v3, -0x131c38

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1130
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->helperNick:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v3, v6, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v10, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42500000    # 52.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget-object v5, p0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1131
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const/high16 v3, 0x41480000    # 12.5f

    invoke-direct {p0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1132
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v3, -0x65697c

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1133
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    iget v2, v10, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42700000    # 60.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v5, v2

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/4 v8, 0x2

    const-string v2, "\u041e\u0442\u043a\u043b\u0438\u043a\u043d\u0443\u043b\u0441\u044f \u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442 \u0417\u043e\u043d\u0443 \u2014 \u0434\u0435\u0440\u0436\u0438\u0442\u0435\u0441\u044c, \u043e\u043d \u0441\u043a\u043e\u0440\u043e \u0431\u0443\u0434\u0435\u0442 \u0440\u044f\u0434\u043e\u043c."

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFFLandroid/text/Layout$Alignment;I)F

    .line 1134
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v3, -0x171b28

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1135
    invoke-direct {p0, p1, v10}, Lru/stalker/cop/HelpCall;->closeX(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/high16 v4, 0x41400000    # 12.0f

    .line 1050
    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1051
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v7, p4, v6

    const/high16 v8, -0x1000000

    invoke-static {v8, v7}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1052
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v7, v2, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    add-float/2addr v7, v9

    iget v9, v2, Landroid/graphics/RectF;->top:F

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v11

    add-float/2addr v9, v11

    iget v11, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float/2addr v11, v8

    iget v8, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v12

    add-float/2addr v8, v12

    invoke-virtual {v5, v7, v9, v11, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1053
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v7, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1054
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1055
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget v13, v2, Landroid/graphics/RectF;->top:F

    iget v15, v2, Landroid/graphics/RectF;->bottom:F

    const v17, -0x9f0f1f6

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const v16, -0x9dfe1e9

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1056
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1057
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1058
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/RadialGradient;

    iget v7, v2, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x42480000    # 50.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    add-float v12, v7, v8

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v7

    const v8, 0x3f19999a    # 0.6f

    mul-float v14, v7, v8

    const v7, 0x3e23d70a    # 0.16f

    invoke-static {v3, v7}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v15

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1059
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1060
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1061
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1062
    iget v5, v2, Landroid/graphics/RectF;->left:F

    iget v7, v2, Landroid/graphics/RectF;->top:F

    iget v8, v2, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    add-float/2addr v8, v9

    iget v9, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1063
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1064
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1065
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1066
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1067
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1068
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v5, -0xc5c7d4

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1069
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    add-float/2addr v5, v7

    iget v7, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    add-float/2addr v7, v8

    iget v8, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    sub-float/2addr v8, v9

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float/2addr v2, v6

    invoke-virtual {v3, v5, v7, v8, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1070
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1071
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private drawFace(Landroid/graphics/Canvas;FFFIIJ)V
    .locals 6

    .line 1088
    invoke-direct {p0, p5}, Lru/stalker/cop/HelpCall;->avatar(I)Landroid/graphics/Bitmap;

    move-result-object p5

    .line 1089
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v1, -0xf1f2f6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1090
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v0, 0x40000000    # 2.0f

    if-eqz p5, :cond_0

    .line 1092
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, p5, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 1093
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    mul-float v3, p4, v0

    .line 1094
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 1095
    invoke-virtual {v2, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 1096
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    div-float/2addr v4, v0

    sub-float v4, p2, v4

    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p5

    int-to-float p5, p5

    mul-float/2addr p5, v3

    div-float/2addr p5, v0

    sub-float p5, p3, p5

    invoke-virtual {v2, v4, p5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1097
    invoke-virtual {v1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1098
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p5, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 p5, 0x3fc00000    # 1.5f

    .line 1099
    invoke-direct {p0, p5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p5

    sub-float p5, p4, p5

    iget-object v1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1100
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p5, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1102
    :cond_0
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1103
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    invoke-virtual {p5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1104
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1105
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const-wide/16 v1, 0x5dc

    .line 1106
    rem-long/2addr p7, v1

    long-to-float p5, p7

    const p7, 0x44bb8000    # 1500.0f

    div-float/2addr p5, p7

    .line 1107
    iget-object p7, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-direct {p0, v0}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p8

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, p5

    mul-float/2addr p8, v1

    invoke-virtual {p7, p8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1108
    iget-object p7, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const p8, 0x3f333333    # 0.7f

    mul-float/2addr v1, p8

    invoke-static {p6, v1}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result p6

    invoke-virtual {p7, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p6, 0x3ee66666    # 0.45f

    mul-float/2addr p5, p6

    add-float/2addr p5, v0

    mul-float/2addr p4, p5

    .line 1109
    iget-object p5, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1110
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private drawIncoming(Landroid/graphics/Canvas;J)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1177
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->incoming:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    return-void

    .line 1179
    :cond_0
    const-string v3, "host_nick"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1180
    const-string v4, "host"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1181
    const-string v5, "nick"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1
    move-object v9, v3

    const/4 v10, 0x1

    if-eqz v4, :cond_2

    .line 1182
    const-string v3, "portrait"

    invoke-virtual {v4, v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    move v5, v3

    goto :goto_0

    :cond_2
    move v5, v10

    .line 1183
    :goto_0
    const-string v3, "levelName"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1184
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    const-string v3, "\u0417\u043e\u043d\u0430"

    :cond_4
    move-object v11, v3

    .line 1185
    const-string v3, "_at"

    iget-wide v12, v0, Lru/stalker/cop/HelpCall;->inAt:J

    invoke-virtual {v2, v3, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 1186
    const-string v6, "left"

    const/16 v12, 0x12c

    invoke-virtual {v2, v6, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v12, v3

    long-to-int v3, v12

    sub-int/2addr v2, v3

    const/4 v12, 0x0

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/4 v14, 0x4

    if-nez v13, :cond_6

    .line 1187
    iget v2, v0, Lru/stalker/cop/HelpCall;->inState:I

    if-eq v2, v10, :cond_5

    if-ne v2, v14, :cond_6

    .line 1188
    :cond_5
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/HelpCall;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1191
    :cond_6
    iget v2, v0, Lru/stalker/cop/HelpCall;->inState:I

    const/high16 v16, 0x3f000000    # 0.5f

    const v3, 0x3ee66666    # 0.45f

    const/high16 v12, 0x42080000    # 34.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v20, 0x3f800000    # 1.0f

    const/high16 v15, 0x40000000    # 2.0f

    if-ne v2, v14, :cond_8

    .line 1193
    iget-wide v10, v0, Lru/stalker/cop/HelpCall;->inAt:J

    const-wide/16 v6, 0x12c

    invoke-direct {v0, v10, v11, v6, v7}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v2

    .line 1194
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v6, 0x41380000    # 11.5f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1195
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v6, 0x43160000    # 150.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v9, v5, v6, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v13}, Lru/stalker/cop/HelpCall;->mmss(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u00b7  "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1196
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const-string v9, "\u041f\u041e\u0414\u041c\u041e\u0413\u0410  "

    invoke-virtual {v5, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    add-float/2addr v5, v6

    .line 1197
    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v4, v10

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    add-float/2addr v4, v5

    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    .line 1198
    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v4

    div-float/2addr v5, v15

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float v2, v20, v2

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v11

    mul-float/2addr v2, v11

    sub-float/2addr v6, v2

    .line 1199
    new-instance v11, Landroid/graphics/RectF;

    add-float/2addr v4, v5

    add-float v2, v6, v10

    invoke-direct {v11, v5, v6, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1200
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v2, v11}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1201
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    invoke-virtual {v2, v11}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1202
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/high16 v4, -0x1000000

    invoke-static {v4, v3}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1203
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    move/from16 v5, v20

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    iget v6, v11, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v13

    add-float/2addr v6, v13

    iget v12, v11, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v12, v5

    iget v5, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v14

    add-float/2addr v5, v14

    invoke-virtual {v2, v4, v6, v12, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1204
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    div-float v4, v10, v15

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1205
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1206
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/LinearGradient;

    iget v5, v11, Landroid/graphics/RectF;->top:F

    iget v6, v11, Landroid/graphics/RectF;->bottom:F

    const v27, -0x9f0f1f6

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v24, 0x0

    const v26, -0x9dfe1e9

    move/from16 v23, v5

    move/from16 v25, v6

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v21

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1207
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v4, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1208
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move-wide/from16 v5, p2

    long-to-double v5, v5

    const-wide v12, 0x4070400000000000L    # 260.0

    div-double/2addr v5, v12

    .line 1209
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v2, v5

    mul-float v2, v2, v16

    add-float v2, v2, v16

    .line 1210
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1211
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v6, 0x3f99999a    # 1.2f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1212
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    mul-float/2addr v2, v3

    add-float/2addr v2, v3

    const v3, -0xa5bc

    invoke-static {v3, v2}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1213
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    const v5, 0x3f19999a    # 0.6f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v3, v6

    iget v6, v11, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v12

    add-float/2addr v6, v12

    iget v12, v11, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v13

    sub-float/2addr v12, v13

    iget v13, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v13, v5

    invoke-virtual {v2, v3, v6, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1214
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1215
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1216
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->artBadge:Landroid/graphics/Bitmap;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    add-float/2addr v3, v4

    invoke-direct {v0, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v3, v5

    move v5, v4

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    const/16 v6, 0xff

    const v12, -0x131c38

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    move-object v6, v0

    .line 1217
    iget v0, v11, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    add-float/2addr v0, v10

    .line 1218
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->ascent()F

    move-result v3

    iget-object v4, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v3, v15

    sub-float/2addr v2, v3

    .line 1219
    iget-object v3, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v4, -0xa5bc

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1220
    iget-object v3, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v9, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1221
    iget-object v3, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v3, v12}, Landroid/text/TextPaint;->setColor(I)V

    .line 1222
    iget-object v3, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v3, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v0, v3

    iget-object v3, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v7, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1223
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v2, -0x65697c

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1224
    iget v0, v11, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41880000    # 17.0f

    invoke-direct {v6, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    sub-float/2addr v0, v2

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v6, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    .line 1225
    iget-object v4, v6, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-direct {v6, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float v5, v0, v5

    iget v7, v11, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float/2addr v7, v8

    const/high16 v8, 0x41700000    # 15.0f

    invoke-direct {v6, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    add-float/2addr v8, v0

    iget v9, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v6, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    add-float/2addr v9, v10

    invoke-virtual {v4, v5, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1226
    iget-object v4, v6, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget-object v5, v6, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iput v5, v4, Landroid/graphics/RectF;->right:F

    .line 1227
    iget-object v4, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1228
    iget-object v4, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v5, 0x3fcccccd    # 1.6f

    invoke-direct {v6, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1229
    iget-object v4, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1230
    iget-object v4, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    iget v5, v6, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v7, 0x3

    if-ne v5, v7, :cond_7

    move v15, v12

    goto :goto_1

    :cond_7
    const v15, -0x65697c

    :goto_1
    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v1, v0, v3

    move v4, v2

    sub-float v2, v4, v3

    add-float/2addr v0, v3

    add-float/2addr v4, v3

    .line 1231
    iget-object v5, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move v3, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1232
    iget-object v5, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move v0, v3

    move v3, v1

    move v1, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1233
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1234
    iget-object v0, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :cond_8
    move-wide/from16 v7, p2

    move/from16 v19, v15

    const/high16 v6, 0x40400000    # 3.0f

    const v10, -0x131c38

    const/high16 v17, 0x40c00000    # 6.0f

    const/4 v15, 0x0

    move/from16 v23, v3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_c

    .line 1238
    iget-wide v2, v0, Lru/stalker/cop/HelpCall;->inAt:J

    move/from16 v24, v5

    const-wide/16 v4, 0x17c

    invoke-direct {v0, v2, v3, v4, v5}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v2

    const/high16 v3, 0x43dc0000    # 440.0f

    .line 1239
    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x43020000    # 130.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1240
    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    div-float v5, v5, v19

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    const/high16 v20, 0x3f800000    # 1.0f

    sub-float v17, v20, v2

    const/high16 v14, 0x42700000    # 60.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v14

    mul-float v17, v17, v14

    sub-float v6, v6, v17

    .line 1241
    new-instance v14, Landroid/graphics/RectF;

    add-float/2addr v3, v5

    add-float/2addr v4, v6

    invoke-direct {v14, v5, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1242
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v3, v14}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1244
    iget-wide v3, v0, Lru/stalker/cop/HelpCall;->inAt:J

    sub-long v3, v7, v3

    long-to-float v3, v3

    const v4, 0x45228000    # 2600.0f

    div-float/2addr v3, v4

    const/high16 v20, 0x3f800000    # 1.0f

    sub-float v3, v20, v3

    invoke-static {v15, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    long-to-double v4, v7

    const-wide v28, 0x405b800000000000L    # 110.0

    div-double v4, v4, v28

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v4, v4, v16

    add-float v4, v4, v16

    mul-float/2addr v3, v4

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_9

    const v4, -0x1acdd5

    mul-float v3, v3, v23

    .line 1245
    invoke-direct {v0, v1, v4, v3}, Lru/stalker/cop/HelpCall;->edgeGlow(Landroid/graphics/Canvas;IF)V

    :cond_9
    const v3, -0x1acdd5

    .line 1246
    invoke-direct {v0, v1, v14, v3, v2}, Lru/stalker/cop/HelpCall;->drawCard(Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)V

    const/high16 v2, 0x42000000    # 32.0f

    .line 1247
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    .line 1248
    iget v2, v14, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v2, v5

    add-float/2addr v2, v4

    iget v5, v14, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    add-float/2addr v5, v4

    const v6, -0xa5bc

    move v15, v3

    move v3, v5

    move/from16 v5, v24

    .line 1249
    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawFace(Landroid/graphics/Canvas;FFFIIJ)V

    move v7, v4

    .line 1251
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->artBadge:Landroid/graphics/Bitmap;

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, v7

    add-float/2addr v2, v4

    add-float/2addr v4, v3

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    const/16 v6, 0xff

    move v3, v2

    move-object v2, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    .line 1252
    iget v2, v14, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    mul-float v4, v7, v19

    add-float/2addr v2, v4

    invoke-direct {v0, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    iget v3, v14, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    sub-float/2addr v3, v2

    .line 1253
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v5, 0x41280000    # 10.5f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1254
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v5, -0xa5bc

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1255
    iget v4, v14, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const-string v6, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420 \u041f\u0420\u041e\u0421\u0418\u0422 \u041f\u041e\u0414\u041c\u041e\u0413\u0418"

    invoke-virtual {v1, v6, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1256
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    const/high16 v5, 0x41a80000    # 21.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1257
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 1258
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v9, v4, v3, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v14, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x42480000    # 50.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->tBig:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1259
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v5, -0x65697c

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1260
    iget-object v4, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const/high16 v5, 0x41380000    # 11.5f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1261
    invoke-static {v13}, Lru/stalker/cop/HelpCall;->mmss(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u00b7  \u0441\u0438\u0433\u043d\u0430\u043b \u0435\u0449\u0451 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1262
    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v5, v3, v6}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v14, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x428a0000    # 69.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1263
    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    const/high16 v5, 0x42dc0000    # 110.0f

    .line 1264
    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    iget v6, v14, Landroid/graphics/RectF;->right:F

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float/2addr v6, v8

    sub-float/2addr v6, v2

    const v8, 0x3ec28f5c    # 0.38f

    mul-float/2addr v6, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1265
    iget-object v6, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v8, v14, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    sub-float/2addr v8, v9

    sub-float/2addr v8, v5

    iget v5, v14, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    sub-float/2addr v5, v10

    sub-float/2addr v5, v3

    iget v3, v14, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    sub-float/2addr v3, v7

    iget v7, v14, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v9}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    sub-float/2addr v7, v10

    invoke-virtual {v6, v8, v5, v3, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1266
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v4

    iget-object v4, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v3, v2, v5, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1267
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v3, v0, Lru/stalker/cop/HelpCall;->pressed:I

    if-nez v3, :cond_a

    const/4 v5, 0x1

    goto :goto_2

    :cond_a
    const/4 v5, 0x0

    :goto_2
    const v6, -0x1acdd5

    const-string v3, "\u0418\u0414\u0423 \u041d\u0410 \u041f\u041e\u041c\u041e\u0429\u042c"

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 1268
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_b

    const/4 v5, 0x1

    goto :goto_3

    :cond_b
    const/4 v5, 0x0

    :goto_3
    const/4 v6, 0x0

    const-string v3, "\u041d\u0415 \u0421\u0415\u0419\u0427\u0410\u0421"

    const/4 v4, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    move-object v6, v0

    .line 1270
    iget-wide v0, v6, Lru/stalker/cop/HelpCall;->inAt:J

    sub-long v0, p2, v0

    long-to-float v0, v0

    const v1, 0x46ea6000    # 30000.0f

    div-float/2addr v0, v1

    const/high16 v20, 0x3f800000    # 1.0f

    sub-float v15, v20, v0

    const/4 v0, 0x0

    invoke-static {v0, v15}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1271
    iget-object v1, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v2, 0x3f4ccccd    # 0.8f

    const v3, -0xa5bc

    invoke-static {v3, v2}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1272
    iget v1, v14, Landroid/graphics/RectF;->left:F

    const/high16 v10, 0x41400000    # 12.0f

    invoke-direct {v6, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    iget v2, v14, Landroid/graphics/RectF;->bottom:F

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v6, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    iget v3, v14, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v10}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {v6, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    iget v0, v14, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v6, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float v4, v0, v4

    iget-object v5, v6, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    .line 1273
    invoke-direct {v6, v1, v14}, Lru/stalker/cop/HelpCall;->closeX(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    return-void

    :cond_c
    move-object v6, v0

    const/high16 v10, 0x41400000    # 12.0f

    .line 1277
    iget-wide v2, v6, Lru/stalker/cop/HelpCall;->inAt:J

    const-wide/16 v7, 0x104

    invoke-direct {v6, v2, v3, v7, v8}, Lru/stalker/cop/HelpCall;->appear(JJ)F

    move-result v0

    .line 1278
    invoke-virtual {v6}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v2

    invoke-virtual {v6}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v3

    if-le v2, v3, :cond_d

    const/4 v2, 0x1

    goto :goto_4

    :cond_d
    const/4 v2, 0x0

    :goto_4
    if-eqz v2, :cond_e

    const/high16 v3, 0x44020000    # 520.0f

    goto :goto_5

    :cond_e
    const/high16 v3, 0x43c80000    # 400.0f

    .line 1279
    :goto_5
    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    if-eqz v2, :cond_f

    const/high16 v2, 0x435a0000    # 218.0f

    goto :goto_6

    :cond_f
    const/high16 v2, 0x43a50000    # 330.0f

    :goto_6
    invoke-direct {v6, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    invoke-direct {v6, v3, v2}, Lru/stalker/cop/HelpCall;->centerBox(FF)Landroid/graphics/RectF;

    move-result-object v13

    .line 1280
    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x43480000    # 200.0f

    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_11

    invoke-virtual {v13}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x43dc0000    # 440.0f

    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_10

    goto :goto_7

    :cond_10
    const/4 v14, 0x0

    goto :goto_8

    :cond_11
    :goto_7
    const/4 v14, 0x1

    .line 1281
    :goto_8
    iget-object v2, v6, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v2, v13}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v2, -0x1acdd5

    .line 1282
    invoke-direct {v6, v1, v13, v0, v2}, Lru/stalker/cop/HelpCall;->drawPanel(Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    .line 1283
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v0, v2

    const v2, 0x3f70a3d7    # 0.94f

    add-float/2addr v0, v2

    .line 1285
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    const/high16 v15, 0x41600000    # 14.0f

    if-eqz v14, :cond_12

    .line 1286
    invoke-direct {v6, v15}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v0

    goto :goto_9

    :cond_12
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {v6, v0}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v0

    :goto_9
    move/from16 v18, v0

    if-eqz v14, :cond_13

    const/high16 v0, 0x41e00000    # 28.0f

    goto :goto_a

    :cond_13
    const/high16 v0, 0x42200000    # 40.0f

    .line 1287
    :goto_a
    invoke-direct {v6, v0}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v0

    move v4, v0

    .line 1288
    iget v0, v13, Landroid/graphics/RectF;->left:F

    add-float v0, v0, v18

    add-float v2, v0, v4

    iget v0, v13, Landroid/graphics/RectF;->top:F

    add-float v0, v0, v18

    add-float/2addr v0, v4

    if-eqz v14, :cond_14

    move/from16 v3, v19

    goto :goto_b

    :cond_14
    move/from16 v3, v17

    :goto_b
    invoke-direct {v6, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v3, v0

    const v6, -0xa5bc

    move-object/from16 v0, p0

    move-wide/from16 v7, p2

    .line 1289
    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawFace(Landroid/graphics/Canvas;FFFIIJ)V

    add-float/2addr v2, v4

    if-eqz v14, :cond_15

    move v4, v15

    goto :goto_c

    :cond_15
    const/high16 v4, 0x41900000    # 18.0f

    .line 1290
    :goto_c
    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float v4, v2, v3

    iget v2, v13, Landroid/graphics/RectF;->right:F

    sub-float v2, v2, v18

    sub-float v6, v2, v4

    .line 1291
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    if-eqz v14, :cond_16

    const/high16 v3, 0x41200000    # 10.0f

    goto :goto_d

    :cond_16
    const/high16 v3, 0x41300000    # 11.0f

    :goto_d
    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1292
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    const v3, -0xa5bc

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1293
    iget v2, v0, Lru/stalker/cop/HelpCall;->inState:I

    const/4 v7, 0x3

    if-ne v2, v7, :cond_17

    invoke-static/range {p2 .. p3}, Lru/stalker/cop/HelpCall;->dots(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0412\u0421\u0422\u0423\u041f\u0410\u0415\u041c \u0412 \u041e\u0422\u0420\u042f\u0414"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_e

    :cond_17
    const-string v2, "\u041d\u0410 \u041f\u041e\u041c\u041e\u0429\u042c \u041a"

    :goto_e
    iget v3, v13, Landroid/graphics/RectF;->top:F

    add-float v3, v3, v18

    const/high16 v5, 0x41300000    # 11.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tSmall:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1294
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tTitle:Landroid/text/TextPaint;

    if-eqz v14, :cond_18

    const/high16 v3, 0x41980000    # 19.0f

    goto :goto_f

    :cond_18
    const/high16 v3, 0x41c00000    # 24.0f

    :goto_f
    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1295
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->tTitle:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v9, v2, v6, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v13, Landroid/graphics/RectF;->top:F

    add-float v3, v3, v18

    if-eqz v14, :cond_19

    goto :goto_10

    :cond_19
    const/high16 v12, 0x42280000    # 42.0f

    :goto_10
    invoke-direct {v0, v12}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget-object v5, v0, Lru/stalker/cop/HelpCall;->tTitle:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-eqz v14, :cond_1a

    const/high16 v2, 0x42180000    # 38.0f

    goto :goto_11

    :cond_1a
    const/high16 v2, 0x42380000    # 46.0f

    .line 1296
    :goto_11
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    move v12, v2

    if-eqz v14, :cond_1b

    const/high16 v2, 0x41000000    # 8.0f

    goto :goto_12

    :cond_1b
    const/high16 v2, 0x41200000    # 10.0f

    :goto_12
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v15

    .line 1297
    iget v2, v13, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v2, v18

    sub-float/2addr v2, v12

    .line 1298
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    if-eqz v14, :cond_1c

    move v5, v10

    goto :goto_13

    :cond_1c
    const/high16 v5, 0x41580000    # 13.5f

    :goto_13
    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1299
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v5, -0x171b28

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1300
    iget v3, v0, Lru/stalker/cop/HelpCall;->inState:I

    const/4 v7, 0x3

    if-ne v3, v7, :cond_1d

    .line 1301
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0418\u0433\u0440\u0430 \u0437\u0430\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u0438 \u0441\u0440\u0430\u0437\u0443 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f \u0432 \u0417\u043e\u043d\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u00ab"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb. \u0412\u0430\u0448\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u043e\u0441\u0442\u0430\u043d\u0435\u0442\u0441\u044f \u043d\u0430 \u043c\u0435\u0441\u0442\u0435."

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_14

    :cond_1d
    if-eqz v14, :cond_1e

    .line 1302
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0418\u0433\u0440\u0430 \u0437\u0430\u043a\u0440\u043e\u0435\u0442\u0441\u044f, \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0435\u0433\u043e \u0417\u043e\u043d\u0443 \u2014 "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ". \u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f?"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_14

    .line 1303
    :cond_1e
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0412\u0430\u0448\u0430 \u0438\u0433\u0440\u0430 \u0437\u0430\u043a\u0440\u043e\u0435\u0442\u0441\u044f, \u0438 \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0417\u043e\u043d\u0443 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u00ab"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb \u2014 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ". \u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u043f\u0435\u0440\u0435\u0434 \u0443\u0445\u043e\u0434\u043e\u043c?"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1304
    :goto_14
    iget v5, v13, Landroid/graphics/RectF;->top:F

    add-float v5, v5, v18

    if-eqz v14, :cond_1f

    const/high16 v7, 0x42280000    # 42.0f

    goto :goto_15

    :cond_1f
    const/high16 v7, 0x42500000    # 52.0f

    :goto_15
    invoke-direct {v0, v7}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    add-float/2addr v5, v7

    .line 1305
    iget-object v7, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->getFontSpacing()F

    move-result v7

    const v8, 0x3f8a3d71    # 1.08f

    mul-float/2addr v7, v8

    const/high16 v8, 0x41000000    # 8.0f

    .line 1306
    invoke-direct {v0, v8}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float v8, v2, v8

    sub-float/2addr v8, v5

    div-float/2addr v8, v7

    float-to-int v8, v8

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 1307
    iget-object v9, v0, Lru/stalker/cop/HelpCall;->inError:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_20

    const/4 v7, 0x0

    goto :goto_16

    :cond_20
    mul-float v7, v7, v19

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    add-float/2addr v7, v10

    :goto_16
    move v9, v2

    move-object v2, v3

    .line 1308
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    move v10, v7

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/16 v16, 0x0

    cmpl-float v10, v10, v16

    if-lez v10, :cond_21

    const/4 v10, 0x2

    goto :goto_17

    :cond_21
    const/4 v10, 0x0

    :goto_17
    sub-int/2addr v8, v10

    const/4 v10, 0x4

    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v10, 0x1

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFFLandroid/text/Layout$Alignment;I)F

    move-result v2

    .line 1309
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->inError:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    .line 1310
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v3, -0xa5bc

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    move v1, v2

    .line 1311
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->inError:Ljava/lang/String;

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    add-float/2addr v5, v1

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {v0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr v5, v1

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/4 v8, 0x2

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/HelpCall;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFFLandroid/text/Layout$Alignment;I)F

    .line 1312
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->tBody:Landroid/text/TextPaint;

    const v2, -0x171b28

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1314
    :cond_22
    iget v1, v0, Lru/stalker/cop/HelpCall;->inState:I

    const/4 v7, 0x3

    if-ne v1, v7, :cond_23

    .line 1315
    new-instance v2, Landroid/graphics/RectF;

    iget v1, v13, Landroid/graphics/RectF;->left:F

    add-float v1, v1, v18

    iget v3, v13, Landroid/graphics/RectF;->right:F

    sub-float v3, v3, v18

    add-float v4, v9, v12

    invoke-direct {v2, v1, v9, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1316
    invoke-static/range {p2 .. p3}, Lru/stalker/cop/HelpCall;->dots(J)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0417\u0410\u0413\u0420\u0423\u0416\u0410\u0415\u041c \u0417\u041e\u041d\u0423"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const v6, -0x1acdd5

    const/4 v4, 0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    goto/16 :goto_1e

    .line 1318
    :cond_23
    iget v1, v13, Landroid/graphics/RectF;->right:F

    iget v2, v13, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    mul-float v2, v18, v19

    sub-float/2addr v1, v2

    const/high16 v2, 0x42dc0000    # 110.0f

    .line 1319
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v1, v2

    mul-float v3, v15, v19

    sub-float/2addr v1, v3

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v3

    .line 1321
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v4, v13, Landroid/graphics/RectF;->left:F

    add-float v4, v4, v18

    iget v5, v13, Landroid/graphics/RectF;->left:F

    add-float v5, v5, v18

    add-float/2addr v5, v1

    add-float v6, v9, v12

    invoke-virtual {v3, v4, v9, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1322
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v15

    iget v5, v13, Landroid/graphics/RectF;->right:F

    sub-float v5, v5, v18

    sub-float/2addr v5, v2

    sub-float/2addr v5, v15

    invoke-virtual {v3, v4, v9, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1323
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->bThird:Landroid/graphics/RectF;

    iget v4, v13, Landroid/graphics/RectF;->right:F

    sub-float v4, v4, v18

    sub-float/2addr v4, v2

    iget v2, v13, Landroid/graphics/RectF;->right:F

    sub-float v2, v2, v18

    invoke-virtual {v3, v4, v9, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v2, 0x432a0000    # 170.0f

    .line 1324
    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_24

    const/4 v7, 0x1

    goto :goto_18

    :cond_24
    const/4 v7, 0x0

    .line 1325
    :goto_18
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    if-eqz v7, :cond_25

    const-string v1, "\u0421\u041e\u0425\u0420\u0410\u041d\u0418\u0422\u042c"

    goto :goto_19

    :cond_25
    const-string v1, "\u0421\u041e\u0425\u0420\u0410\u041d\u0418\u0422\u042c \u0418 \u0418\u0414\u0422\u0418"

    :goto_19
    move-object v3, v1

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    if-nez v1, :cond_26

    const/4 v5, 0x1

    goto :goto_1a

    :cond_26
    const/4 v5, 0x0

    :goto_1a
    const v6, -0x1acdd5

    const/4 v4, 0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 1326
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    if-eqz v7, :cond_27

    const-string v1, "\u0421\u0420\u0410\u0417\u0423"

    goto :goto_1b

    :cond_27
    const-string v1, "\u0418\u0414\u0422\u0418 \u0421\u0420\u0410\u0417\u0423"

    :goto_1b
    move-object v3, v1

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v9, 0x1

    if-ne v1, v9, :cond_28

    move v5, v9

    goto :goto_1c

    :cond_28
    const/4 v5, 0x0

    :goto_1c
    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 1327
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->bThird:Landroid/graphics/RectF;

    iget v1, v0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_29

    move v5, v9

    goto :goto_1d

    :cond_29
    const/4 v5, 0x0

    :goto_1d
    const/4 v6, 0x0

    const-string v3, "\u041d\u0410\u0417\u0410\u0414"

    const/4 v4, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawBtn(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZI)V

    .line 1329
    :goto_1e
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPanel(Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v7, p2

    move/from16 v8, p4

    const/high16 v1, 0x41600000    # 14.0f

    .line 765
    invoke-direct {v0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v9

    .line 767
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v2, v2, p3

    const/high16 v10, -0x1000000

    invoke-static {v10, v2}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 768
    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 769
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v11, -0x1

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 770
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/RadialGradient;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f666666    # 0.9f

    mul-float v15, v2, v3

    const v2, 0x3e6147ae    # 0.22f

    mul-float v2, v2, p3

    .line 771
    invoke-static {v8, v2}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v16

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 770
    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 772
    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 773
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 774
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v2, 0x3d75c28f    # 0.06f

    mul-float v2, v2, p3

    const v3, 0x3f70a3d7    # 0.94f

    add-float/2addr v2, v3

    .line 776
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v1, v2, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 778
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v3, 0x3f19999a    # 0.6f

    mul-float v3, v3, p3

    invoke-static {v10, v3}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 779
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v3, v7, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget v5, v7, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v10

    add-float/2addr v5, v10

    iget v10, v7, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float/2addr v10, v4

    iget v4, v7, Landroid/graphics/RectF;->bottom:F

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v13

    add-float/2addr v4, v13

    invoke-virtual {v2, v3, v5, v10, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 780
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v9, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 782
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 783
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    iget v15, v7, Landroid/graphics/RectF;->top:F

    iget v3, v7, Landroid/graphics/RectF;->bottom:F

    const v19, -0x9f0f1f6

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    const v18, -0x9dfe1e9

    move/from16 v17, v3

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 784
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 785
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 787
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v3, 0x8ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 788
    iget v2, v7, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v6}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v2, v3

    move v3, v2

    :goto_0
    iget v2, v7, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    sub-float/2addr v2, v5

    cmpg-float v2, v3, v2

    const/high16 v5, 0x3f800000    # 1.0f

    if-gez v2, :cond_0

    iget v2, v7, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v2, v6

    iget v6, v7, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float v4, v6, v4

    add-float/2addr v5, v3

    iget-object v6, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {v0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    add-float/2addr v3, v2

    goto :goto_0

    .line 790
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 791
    iget v2, v7, Landroid/graphics/RectF;->left:F

    iget v3, v7, Landroid/graphics/RectF;->top:F

    iget v6, v7, Landroid/graphics/RectF;->right:F

    iget v10, v7, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    add-float/2addr v10, v4

    invoke-virtual {v1, v2, v3, v6, v10}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 792
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 793
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    iget v14, v7, Landroid/graphics/RectF;->left:F

    iget v3, v7, Landroid/graphics/RectF;->right:F

    const/4 v4, 0x0

    invoke-static {v8, v4}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v6

    invoke-static {v8, v4}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v4

    filled-new-array {v6, v8, v4}, [I

    move-result-object v18

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    move/from16 v16, v3

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 794
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 795
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 796
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 797
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 798
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 799
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const v3, -0xc5c7d4

    invoke-static {v3, v5}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 800
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget v3, v7, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    iget v5, v7, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    iget v6, v7, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v8

    sub-float/2addr v6, v8

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v4}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float/2addr v7, v4

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 801
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v9, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 802
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 803
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawRadarArt(Landroid/graphics/Canvas;FFFJ)V
    .locals 10

    move-wide v1, p5

    long-to-double v1, v1

    const-wide v3, 0x407a400000000000L    # 420.0

    div-double/2addr v1, v3

    .line 876
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    add-float/2addr v1, v2

    .line 877
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 878
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RadialGradient;

    const v4, 0x3fb9999a    # 1.45f

    mul-float v6, p4, v4

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, v4

    const v4, 0x3e3851ec    # 0.18f

    add-float/2addr v1, v4

    const v4, -0x1acdd5

    invoke-static {v4, v1}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v7

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v4, p2

    move v5, p3

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 879
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v6, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 880
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 881
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->artRadar:Landroid/graphics/Bitmap;

    const/16 v6, 0xff

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/HelpCall;->drawArt(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFFLandroid/text/Layout$Alignment;I)F
    .locals 2

    .line 855
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    float-to-int p6, p6

    invoke-static {v1, p6}, Ljava/lang/Math;->max(II)I

    move-result p6

    const/4 v1, 0x0

    invoke-static {p2, v1, v0, p3, p6}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    invoke-virtual {p2, p7}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    const/4 p3, 0x0

    const p6, 0x3f8a3d71    # 1.08f

    invoke-virtual {p2, p3, p6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    .line 856
    invoke-virtual {p2, p8}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p2

    .line 860
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 861
    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 862
    invoke-virtual {p2, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 863
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 864
    invoke-virtual {p2}, Landroid/text/StaticLayout;->getHeight()I

    move-result p1

    int-to-float p1, p1

    return p1
.end method

.method private edgeGlow(Landroid/graphics/Canvas;IF)V
    .locals 20

    move-object/from16 v0, p0

    .line 1333
    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v2

    const/high16 v3, 0x428c0000    # 70.0f

    .line 1334
    invoke-direct {v0, v3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v7

    .line 1335
    invoke-static/range {p2 .. p3}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v13

    .line 1336
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v12, -0x1

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1337
    iget-object v3, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move v9, v13

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v8, v2

    .line 1338
    iget-object v9, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v18, v8

    .line 1339
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1340
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    int-to-float v9, v1

    sub-float v15, v9, v7

    const/4 v14, 0x0

    move v11, v15

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    move v1, v12

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v17, v9

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/16 v16, 0x0

    .line 1341
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move-object/from16 v14, p1

    move-object/from16 v19, v2

    move v15, v11

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1342
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1343
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v8, v7

    const/4 v7, 0x0

    move v9, v13

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v7, v8

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1344
    iget-object v9, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move/from16 v7, v17

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v7, v8

    .line 1345
    iget-object v2, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1346
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    sub-float v12, v18, v7

    const/4 v14, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    move/from16 v10, v18

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v15, 0x0

    .line 1347
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    move-object/from16 v14, p1

    move-object/from16 v19, v1

    move/from16 v16, v12

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1348
    iget-object v1, v0, Lru/stalker/cop/HelpCall;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 188
    const-string v0, "launcher_cop"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "help_call"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static errorText(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;
    .locals 4

    .line 175
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    if-eqz p0, :cond_7

    iget-object v1, p0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 176
    :cond_0
    iget-object p0, p0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "error"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 177
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v3, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "no profile"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "slow down"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_2
    const-string v1, "key"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_3
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "banned"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 183
    const-string v0, ".*[\u0410-\u042f\u0430-\u044f\u0401\u0451].*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    return-object p0

    :cond_6
    const-string p0, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b \u0437\u0430\u043f\u0440\u043e\u0441 \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435"

    return-object p0

    .line 178
    :pswitch_0
    const-string p0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb \u2014 \u043f\u043e \u043d\u0435\u043c\u0443 \u0432\u0430\u0441 \u0443\u0437\u043d\u0430\u044e\u0442 \u0434\u0440\u0443\u0433\u0438\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b"

    return-object p0

    .line 181
    :pswitch_1
    const-string p0, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043d\u0435\u043c\u043d\u043e\u0433\u043e"

    return-object p0

    .line 179
    :pswitch_2
    const-string p0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u044b\u00bb \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435"

    return-object p0

    :pswitch_3
    return-object v0

    .line 180
    :pswitch_4
    const-string p0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0437\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d"

    return-object p0

    :cond_7
    :goto_1
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x533a80e2 -> :sswitch_4
        0x0 -> :sswitch_3
        0x19e5f -> :sswitch_2
        0x2a934361 -> :sswitch_1
        0x2aeee24a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private hit(FF)I
    .locals 6

    .line 570
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->modal()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x3

    if-nez v0, :cond_1

    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eq v0, v3, :cond_1

    const/4 v4, 0x4

    if-eq v0, v4, :cond_1

    const/4 v5, 0x5

    if-eq v0, v5, :cond_1

    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-eq v0, v1, :cond_1

    if-ne v0, v4, :cond_0

    goto :goto_0

    :cond_0
    return v2

    .line 572
    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v4, 0x0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_2

    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x0

    return p1

    .line 573
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 574
    :cond_3
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bThird:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_4

    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bThird:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p1, 0x2

    return p1

    .line 575
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_5

    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    return v3

    :cond_5
    return v2
.end method

.method private isAnimating()Z
    .locals 7

    .line 216
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->visibleNow()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 217
    :cond_0
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v2, 0x1

    if-nez v0, :cond_3

    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-eqz v0, :cond_1

    goto :goto_0

    .line 218
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->showButton()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x4b0

    cmp-long v0, v3, v5

    if-gez v0, :cond_2

    return v2

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v2
.end method

.method static synthetic lambda$cancelCall$8()V
    .locals 3

    .line 441
    :try_start_0
    const-string v0, "help"

    const-string v1, "action"

    const-string v2, "cancel"

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$skipIncoming$9(Lorg/json/JSONObject;)V
    .locals 4

    .line 452
    const-string v0, "help"

    :try_start_0
    const-string v1, "action"

    const-string v2, "skip"

    const-string v3, "id"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v1, v2, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {v0, p0}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private leftNow()I
    .locals 5

    .line 756
    iget v0, p0, Lru/stalker/cop/HelpCall;->left:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lru/stalker/cop/HelpCall;->leftAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int v1, v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private levelTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 970
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->lastLevel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lru/stalker/cop/HelpCall;->lastLevelTitle:Ljava/lang/String;

    return-object p1

    .line 971
    :cond_1
    iput-object p1, p0, Lru/stalker/cop/HelpCall;->lastLevel:Ljava/lang/String;

    .line 972
    sget-object v0, Lru/stalker/cop/HelpCall;->LEVELS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->lastLevelTitle:Ljava/lang/String;

    return-object p1
.end method

.method private static mmss(I)Ljava/lang/String;
    .locals 2

    .line 760
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-int/lit8 v1, p0, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%d:%02d"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private modal()Z
    .locals 4

    .line 491
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v3, 0x6

    if-eq v0, v3, :cond_1

    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method private onButton()V
    .locals 3

    .line 580
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x6

    if-ne v0, v2, :cond_2

    .line 607
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->setState(I)V

    :cond_2
    return-void

    .line 604
    :cond_3
    :goto_0
    iget-boolean v0, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    .line 605
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    .line 606
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void

    .line 581
    :cond_4
    :goto_1
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    .line 582
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->setState(I)V

    const-wide/16 v0, 0x0

    .line 583
    iput-wide v0, p0, Lru/stalker/cop/HelpCall;->lastCallsPoll:J

    .line 584
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/HelpCall;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onPress(I)V
    .locals 6

    .line 615
    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-ne v0, v3, :cond_1

    if-ne p1, v1, :cond_0

    .line 616
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->skipIncoming()V

    return-void

    .line 617
    :cond_0
    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->setIn(I)V

    return-void

    :cond_1
    const/4 v4, 0x2

    if-ne v0, v2, :cond_4

    if-nez p1, :cond_2

    .line 621
    invoke-direct {p0, v4}, Lru/stalker/cop/HelpCall;->setIn(I)V

    return-void

    :cond_2
    if-eq p1, v2, :cond_3

    if-ne p1, v1, :cond_8

    .line 622
    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->skipIncoming()V

    return-void

    :cond_4
    const/4 v5, 0x0

    if-ne v0, v4, :cond_7

    if-nez p1, :cond_5

    .line 626
    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->answer(Z)V

    return-void

    :cond_5
    if-ne p1, v2, :cond_6

    .line 627
    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->answer(Z)V

    return-void

    .line 628
    :cond_6
    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->setIn(I)V

    return-void

    .line 631
    :cond_7
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eq v0, v2, :cond_11

    if-eq v0, v1, :cond_d

    const/4 v1, 0x5

    if-eq v0, v3, :cond_b

    if-eq v0, v1, :cond_b

    const/4 v1, 0x6

    if-eq v0, v1, :cond_9

    :cond_8
    return-void

    :cond_9
    if-nez p1, :cond_a

    .line 637
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->call()V

    return-void

    .line 638
    :cond_a
    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->setState(I)V

    return-void

    .line 647
    :cond_b
    iput-boolean v5, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    if-ne v0, v1, :cond_c

    .line 648
    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->setState(I)V

    .line 649
    :cond_c
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void

    :cond_d
    if-eqz p1, :cond_f

    if-ne p1, v1, :cond_e

    goto :goto_0

    :cond_e
    if-ne p1, v2, :cond_10

    .line 642
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->cancelCall()V

    goto :goto_1

    .line 641
    :cond_f
    :goto_0
    iput-boolean v5, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    .line 643
    :cond_10
    :goto_1
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void

    :cond_11
    if-nez p1, :cond_12

    .line 633
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->call()V

    return-void

    .line 634
    :cond_12
    invoke-direct {p0, v5}, Lru/stalker/cop/HelpCall;->setState(I)V

    return-void
.end method

.method private static plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1005
    rem-int/lit8 v0, p0, 0x64

    rem-int/lit8 p0, p0, 0xa

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    const/16 v1, 0xe

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    return-object p1

    :cond_1
    const/4 p1, 0x2

    if-lt p0, p1, :cond_2

    const/4 p1, 0x4

    if-gt p0, p1, :cond_2

    return-object p2

    :cond_2
    :goto_0
    return-object p3
.end method

.method private pollCalls()V
    .locals 2

    .line 339
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/HelpCall;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private pollMine()V
    .locals 2

    .line 301
    iget-boolean v0, p0, Lru/stalker/cop/HelpCall;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 302
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->busy:Z

    .line 303
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/HelpCall;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setIn(I)V
    .locals 2

    .line 274
    iput p1, p0, Lru/stalker/cop/HelpCall;->inState:I

    .line 275
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/HelpCall;->inAt:J

    const/4 v0, -0x1

    .line 276
    iput v0, p0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 277
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->inError:Ljava/lang/String;

    .line 278
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void
.end method

.method private setState(I)V
    .locals 2

    .line 266
    iput p1, p0, Lru/stalker/cop/HelpCall;->state:I

    .line 267
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    const/4 v0, -0x1

    .line 268
    iput v0, p0, Lru/stalker/cop/HelpCall;->pressed:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    .line 269
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    .line 270
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void
.end method

.method private showButton()Z
    .locals 4

    .line 290
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->allowed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 291
    :cond_0
    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-eqz v0, :cond_1

    return v1

    .line 292
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->coopMode()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    .line 294
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->guests()I

    move-result v0

    if-lt v0, v2, :cond_3

    return v1

    :cond_3
    return v3

    :cond_4
    :goto_0
    return v1
.end method

.method private skipIncoming()V
    .locals 3

    .line 447
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->incoming:Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 448
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->setIn(I)V

    if-nez v0, :cond_0

    return-void

    .line 450
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda13;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private step()V
    .locals 14

    .line 222
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->visibleNow()Z

    move-result v0

    .line 223
    iget-boolean v1, p0, Lru/stalker/cop/HelpCall;->wasVisible:Z

    if-eq v0, v1, :cond_0

    .line 224
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->wasVisible:Z

    .line 225
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    .line 227
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 228
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v3}, Lru/stalker/cop/HelpCall$Host;->coopMode()I

    move-result v3

    .line 230
    iget v4, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v5, 0x3

    const/4 v6, 0x4

    if-eq v4, v5, :cond_1

    if-ne v4, v6, :cond_2

    :cond_1
    iget-wide v7, p0, Lru/stalker/cop/HelpCall;->lastPoll:J

    sub-long v7, v1, v7

    const-wide/16 v9, 0xfa0

    cmp-long v4, v7, v9

    if-lez v4, :cond_2

    .line 231
    iput-wide v1, p0, Lru/stalker/cop/HelpCall;->lastPoll:J

    .line 232
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->pollMine()V

    .line 235
    :cond_2
    iget-object v4, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v4}, Lru/stalker/cop/HelpCall$Host;->guests()I

    move-result v4

    .line 236
    iget v7, p0, Lru/stalker/cop/HelpCall;->lastGuests:I

    const/4 v8, 0x6

    if-le v4, v7, :cond_4

    iget v7, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eq v7, v5, :cond_3

    if-ne v7, v6, :cond_4

    :cond_3
    const/4 v7, 0x5

    .line 237
    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->setState(I)V

    .line 238
    new-array v7, v8, [J

    fill-array-data v7, :array_0

    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->buzz([J)V

    .line 239
    iget-object v7, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v9, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda1;

    invoke-direct {v9, p0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/HelpCall;)V

    const-wide/16 v10, 0x1b58

    invoke-virtual {v7, v9, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 241
    :cond_4
    iput v4, p0, Lru/stalker/cop/HelpCall;->lastGuests:I

    .line 243
    iget v7, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v9, 0x1

    if-ne v7, v6, :cond_5

    iget-wide v10, p0, Lru/stalker/cop/HelpCall;->stateAt:J

    sub-long v10, v1, v10

    const-wide/32 v12, 0x2bf20

    cmp-long v7, v10, v12

    if-lez v7, :cond_5

    .line 244
    iput-boolean v9, p0, Lru/stalker/cop/HelpCall;->cameFailed:Z

    .line 245
    invoke-direct {p0, v8}, Lru/stalker/cop/HelpCall;->setState(I)V

    const/4 v7, 0x2

    .line 246
    new-array v7, v7, [J

    fill-array-data v7, :array_1

    invoke-direct {p0, v7}, Lru/stalker/cop/HelpCall;->buzz([J)V

    .line 248
    :cond_5
    iget v7, p0, Lru/stalker/cop/HelpCall;->state:I

    if-ne v7, v5, :cond_6

    iget v5, p0, Lru/stalker/cop/HelpCall;->left:I

    if-lez v5, :cond_6

    .line 249
    iget-wide v7, p0, Lru/stalker/cop/HelpCall;->leftAt:J

    sub-long v7, v1, v7

    const-wide/16 v10, 0x3e8

    div-long/2addr v7, v10

    long-to-int v7, v7

    sub-int/2addr v5, v7

    if-gtz v5, :cond_6

    .line 250
    iget-wide v7, p0, Lru/stalker/cop/HelpCall;->lastPoll:J

    sub-long v7, v1, v7

    const-wide/16 v10, 0x5dc

    cmp-long v5, v7, v10

    if-lez v5, :cond_6

    .line 251
    iput-wide v1, p0, Lru/stalker/cop/HelpCall;->lastPoll:J

    .line 252
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->pollMine()V

    :cond_6
    if-eqz v0, :cond_8

    .line 256
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->allowed()Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz v3, :cond_7

    if-ne v3, v9, :cond_8

    if-nez v4, :cond_8

    :cond_7
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    if-nez v0, :cond_8

    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-nez v0, :cond_8

    .line 257
    iget-wide v3, p0, Lru/stalker/cop/HelpCall;->lastCallsPoll:J

    sub-long v3, v1, v3

    const-wide/16 v7, 0x3a98

    cmp-long v0, v3, v7

    if-lez v0, :cond_8

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->quiet(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 258
    iput-wide v1, p0, Lru/stalker/cop/HelpCall;->lastCallsPoll:J

    .line 259
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->pollCalls()V

    .line 262
    :cond_8
    iget v0, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-ne v0, v9, :cond_9

    iget-wide v3, p0, Lru/stalker/cop/HelpCall;->inAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x7530

    cmp-long v0, v1, v3

    if-lez v0, :cond_9

    invoke-direct {p0, v6}, Lru/stalker/cop/HelpCall;->setIn(I)V

    :cond_9
    return-void

    nop

    :array_0
    .array-data 8
        0x0
        0x3c
        0x50
        0x3c
        0x50
        0x8c
    .end array-data

    :array_1
    .array-data 8
        0x0
        0x3c
    .end array-data
.end method


# virtual methods
.method synthetic lambda$answer$10$ru-stalker-cop-HelpCall(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    if-nez p1, :cond_1

    if-nez p2, :cond_0

    .line 479
    const-string p2, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    :cond_0
    iput-object p2, p0, Lru/stalker/cop/HelpCall;->inError:Ljava/lang/String;

    const/4 p1, 0x2

    .line 480
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->setIn(I)V

    return-void

    .line 483
    :cond_1
    iget-object p2, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {p2, p1}, Lru/stalker/cop/HelpCall$Host;->goHelp(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$answer$11$ru-stalker-cop-HelpCall(ZLorg/json/JSONObject;)V
    .locals 5

    .line 463
    const-string v0, "help"

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const-wide/16 v2, 0x708

    .line 466
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 467
    :cond_0
    const-string p1, "action"

    const-string v2, "answer"

    const-string v3, "id"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, v2, v0, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 468
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "room"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_1

    .line 469
    :cond_1
    invoke-static {p1}, Lru/stalker/cop/HelpCall;->errorText(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 473
    :catch_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    :goto_0
    move-object v4, v1

    move-object v1, p1

    move-object p1, v4

    .line 477
    :goto_1
    iget-object p2, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, v1}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/HelpCall;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_1
    return-void
.end method

.method synthetic lambda$call$5$ru-stalker-cop-HelpCall(Lorg/json/JSONObject;)V
    .locals 1

    .line 394
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0, p1}, Lru/stalker/cop/HelpCall$Host;->openSquad(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$call$6$ru-stalker-cop-HelpCall(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 424
    :cond_0
    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->helpId:I

    .line 425
    const-string p1, "online"

    iget v1, p0, Lru/stalker/cop/HelpCall;->online:I

    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->online:I

    .line 426
    const-string p1, "left"

    const/16 v1, 0x12c

    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->left:I

    .line 427
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cop/HelpCall;->leftAt:J

    .line 428
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cop/HelpCall;->lastPoll:J

    .line 429
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {p1}, Lru/stalker/cop/HelpCall$Host;->guests()I

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->lastGuests:I

    .line 430
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    const/4 p1, 0x3

    .line 431
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->setState(I)V

    const/4 p1, 0x4

    .line 432
    new-array p1, p1, [J

    fill-array-data p1, :array_0

    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->buzz([J)V

    return-void

    :cond_1
    :goto_0
    if-nez p1, :cond_2

    .line 420
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u0434\u0430\u0442\u044c \u0441\u0438\u0433\u043d\u0430\u043b"

    :cond_2
    iput-object p1, p0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    .line 421
    invoke-direct {p0, v0}, Lru/stalker/cop/HelpCall;->setState(I)V

    return-void

    :array_0
    .array-data 8
        0x0
        0x1e
        0x32
        0x1e
    .end array-data
.end method

.method synthetic lambda$call$7$ru-stalker-cop-HelpCall(Ljava/lang/String;Ljava/lang/String;)V
    .locals 14

    .line 0
    const/4 v0, 0x0

    .line 383
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->room:Lorg/json/JSONObject;

    .line 384
    iget-object v2, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v2}, Lru/stalker/cop/HelpCall$Host;->coopMode()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v2}, Lru/stalker/cop/HelpCall$Host;->roomId()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    .line 386
    :goto_0
    const-string v3, "id"

    if-nez v1, :cond_1

    if-eqz v2, :cond_1

    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    :cond_1
    const/4 v2, 0x0

    if-nez v1, :cond_5

    .line 388
    const-string v1, "coop"

    const-string v4, "action"

    const-string v5, "create"

    const-string v6, "open"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const-string v8, "mode"

    const-string v10, "proto"

    const/4 v9, 0x2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "level"

    if-nez p2, :cond_2

    .line 389
    sget-object v9, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    move-object v13, v9

    goto :goto_1

    :cond_2
    move-object/from16 v13, p2

    :goto_1
    move-object v9, p1

    filled-new-array/range {v4 .. v13}, [Ljava/lang/Object;

    move-result-object p1

    .line 388
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v1, p1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 390
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "room"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v0

    :goto_2
    if-nez v1, :cond_4

    .line 391
    invoke-static {p1}, Lru/stalker/cop/HelpCall;->errorText(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 394
    :cond_4
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v4, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0, v1}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/HelpCall;Lorg/json/JSONObject;)V

    invoke-virtual {p1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 395
    iput-object v1, p0, Lru/stalker/cop/HelpCall;->room:Lorg/json/JSONObject;

    :cond_5
    move-object p1, v0

    :goto_3
    if-nez p1, :cond_a

    const-wide/16 v4, 0x9c4

    .line 400
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    move-object v4, v0

    :goto_4
    const/4 v5, 0x6

    if-ge v2, v5, :cond_8

    .line 403
    const-string v4, "help"

    const-string v5, "action"

    const-string v6, "call"

    const-string v7, "room"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "level"

    if-nez p2, :cond_6

    .line 404
    sget-object v10, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_5

    :cond_6
    move-object/from16 v10, p2

    :goto_5
    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object v5

    .line 403
    invoke-static {v5}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v4, v5}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 405
    invoke-virtual {v4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_6

    :cond_7
    const-wide/16 v5, 0x5dc

    .line 406
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    :goto_6
    if-eqz v4, :cond_9

    .line 408
    invoke-virtual {v4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, v4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "mine"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_7

    .line 409
    :cond_9
    invoke-static {v4}, Lru/stalker/cop/HelpCall;->errorText(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_7

    .line 414
    :catch_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    .line 418
    :cond_a
    :goto_7
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/HelpCall;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_1
    return-void
.end method

.method synthetic lambda$drawIncoming$15$ru-stalker-cop-HelpCall()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1188
    invoke-direct {p0, v0}, Lru/stalker/cop/HelpCall;->setIn(I)V

    return-void
.end method

.method synthetic lambda$onButton$12$ru-stalker-cop-HelpCall(Ljava/lang/String;)V
    .locals 2

    .line 590
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iput-object p1, p0, Lru/stalker/cop/HelpCall;->error:Ljava/lang/String;

    .line 591
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void
.end method

.method synthetic lambda$onButton$13$ru-stalker-cop-HelpCall(I)V
    .locals 0

    .line 597
    iput p1, p0, Lru/stalker/cop/HelpCall;->online:I

    .line 598
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return-void
.end method

.method synthetic lambda$onButton$14$ru-stalker-cop-HelpCall()V
    .locals 5

    .line 586
    const-string v0, "online"

    .line 0
    const-string v1, "help?me="

    .line 586
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&g=cop"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 587
    invoke-virtual {v1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-nez v2, :cond_0

    iget v2, v1, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 v3, 0x1ad

    if-eq v2, v3, :cond_0

    .line 588
    invoke-static {v1}, Lru/stalker/cop/HelpCall;->errorText(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v2

    .line 589
    iget-object v3, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v4, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v2}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/HelpCall;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    if-eqz v1, :cond_1

    .line 594
    invoke-virtual {v1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 595
    iget-object v1, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    .line 596
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/HelpCall;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method synthetic lambda$pollCalls$3$ru-stalker-cop-HelpCall(ILorg/json/JSONArray;)V
    .locals 4

    .line 0
    if-ltz p1, :cond_0

    .line 352
    iput p1, p0, Lru/stalker/cop/HelpCall;->online:I

    :cond_0
    if-eqz p2, :cond_5

    .line 353
    iget p1, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-nez p1, :cond_5

    iget p1, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eqz p1, :cond_1

    goto :goto_2

    .line 355
    :cond_1
    iget-wide v0, p0, Lru/stalker/cop/HelpCall;->lastIncomingAt:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/cop/HelpCall;->lastIncomingAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    cmp-long p1, v0, v2

    if-gez p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    .line 356
    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_5

    .line 357
    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 358
    iget-object v1, p0, Lru/stalker/cop/HelpCall;->seen:Ljava/util/Set;

    const-string v2, "id"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 359
    :cond_3
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->seen:Ljava/util/Set;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 360
    iput-object v0, p0, Lru/stalker/cop/HelpCall;->incoming:Lorg/json/JSONObject;

    .line 362
    :try_start_0
    const-string p1, "_at"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 364
    :catch_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cop/HelpCall;->lastIncomingAt:J

    const/4 p1, 0x4

    .line 365
    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->setIn(I)V

    const/4 p1, 0x2

    .line 366
    new-array p1, p1, [J

    fill-array-data p1, :array_0

    invoke-direct {p0, p1}, Lru/stalker/cop/HelpCall;->buzz([J)V

    goto :goto_2

    :cond_4
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void

    :array_0
    .array-data 8
        0x0
        0x3c
    .end array-data
.end method

.method synthetic lambda$pollCalls$4$ru-stalker-cop-HelpCall()V
    .locals 5

    .line 0
    const-string v0, "help?me="

    const/4 v1, 0x0

    const/4 v2, -0x1

    .line 343
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=cop"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 344
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 345
    iget-object v3, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "calls"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 346
    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "online"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v0

    .line 351
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, v2, v1}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/HelpCall;ILorg/json/JSONArray;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$pollMine$1$ru-stalker-cop-HelpCall(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 314
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->busy:Z

    if-eqz p1, :cond_0

    .line 315
    const-string v0, "online"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lru/stalker/cop/HelpCall;->online:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->online:I

    :cond_0
    if-eqz p2, :cond_2

    .line 316
    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    iget v0, p0, Lru/stalker/cop/HelpCall;->helpId:I

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 317
    :cond_1
    invoke-direct {p0, p2}, Lru/stalker/cop/HelpCall;->applyMine(Lorg/json/JSONObject;)V

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$pollMine$2$ru-stalker-cop-HelpCall()V
    .locals 4

    .line 0
    const-string v0, "help?me="

    const/4 v1, 0x0

    .line 306
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=cop"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 308
    iget-object v2, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 309
    :try_start_1
    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "mine"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v0

    goto :goto_0

    :catch_0
    :cond_0
    move-object v2, v1

    .line 313
    :catch_1
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v2, v1}, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/HelpCall;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$step$0$ru-stalker-cop-HelpCall()V
    .locals 2

    .line 239
    iget v0, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lru/stalker/cop/HelpCall;->setState(I)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 667
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bPrimary:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 668
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bSecond:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 669
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bThird:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 670
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->bClose:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 671
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 672
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->visibleNow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 673
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 675
    iget-boolean v2, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget v2, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v4, 0x3

    if-eq v2, v4, :cond_2

    const/4 v4, 0x4

    if-eq v2, v4, :cond_2

    :cond_1
    iget v2, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v4, 0x5

    if-ne v2, v4, :cond_3

    :cond_2
    move v2, v3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 676
    :goto_0
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->showButton()Z

    move-result v4

    if-eqz v4, :cond_4

    iget v4, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eq v4, v3, :cond_4

    const/4 v3, 0x2

    if-eq v4, v3, :cond_4

    const/4 v3, 0x6

    if-eq v4, v3, :cond_4

    if-nez v2, :cond_4

    invoke-direct {p0, p1, v0, v1}, Lru/stalker/cop/HelpCall;->drawButton(Landroid/graphics/Canvas;J)V

    .line 677
    :cond_4
    iget v2, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-eqz v2, :cond_5

    .line 678
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/cop/HelpCall;->drawIncoming(Landroid/graphics/Canvas;J)V

    return-void

    .line 681
    :cond_5
    iget v2, p0, Lru/stalker/cop/HelpCall;->state:I

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 694
    :pswitch_0
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/cop/HelpCall;->drawArrived(Landroid/graphics/Canvas;J)V

    return-void

    .line 691
    :pswitch_1
    iget-boolean v2, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    if-eqz v2, :cond_6

    invoke-direct {p0, p1, v0, v1}, Lru/stalker/cop/HelpCall;->drawCame(Landroid/graphics/Canvas;J)V

    return-void

    .line 688
    :pswitch_2
    iget-boolean v2, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    if-eqz v2, :cond_6

    invoke-direct {p0, p1, v0, v1}, Lru/stalker/cop/HelpCall;->drawCalling(Landroid/graphics/Canvas;J)V

    return-void

    .line 685
    :pswitch_3
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/cop/HelpCall;->drawAsk(Landroid/graphics/Canvas;J)V

    :cond_6
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method protected onSizeChanged(IIII)V
    .locals 4

    .line 659
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 660
    iget-object p3, p0, Lru/stalker/cop/HelpCall;->prefs:Landroid/content/SharedPreferences;

    const-string p4, "help_call_x"

    const/high16 v0, -0x40800000    # -1.0f

    invoke-interface {p3, p4, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p3

    iget-object p4, p0, Lru/stalker/cop/HelpCall;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "help_call_y"

    invoke-interface {p4, v1, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p4

    const/4 v0, 0x0

    cmpl-float v1, p3, v0

    const/high16 v2, 0x40800000    # 4.0f

    int-to-float p1, p1

    if-lez v1, :cond_0

    mul-float/2addr p3, p1

    .line 662
    iget v1, p0, Lru/stalker/cop/HelpCall;->br:F

    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v1, v3

    iget v3, p0, Lru/stalker/cop/HelpCall;->br:F

    sub-float/2addr p1, v3

    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    sub-float/2addr p1, v3

    invoke-static {p3, v1, p1}, Lru/stalker/cop/HelpCall;->clamp(FFF)F

    move-result p1

    goto :goto_0

    :cond_0
    const p3, 0x3f47ae14    # 0.78f

    mul-float/2addr p1, p3

    :goto_0
    iput p1, p0, Lru/stalker/cop/HelpCall;->bx:F

    cmpl-float p1, p4, v0

    if-lez p1, :cond_1

    int-to-float p1, p2

    mul-float/2addr p4, p1

    .line 663
    iget p2, p0, Lru/stalker/cop/HelpCall;->br:F

    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p3

    add-float/2addr p2, p3

    iget p3, p0, Lru/stalker/cop/HelpCall;->br:F

    sub-float/2addr p1, p3

    const/high16 p3, 0x41900000    # 18.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p3

    sub-float/2addr p1, p3

    invoke-static {p4, p2, p1}, Lru/stalker/cop/HelpCall;->clamp(FFF)F

    move-result p1

    goto :goto_1

    :cond_1
    iget p1, p0, Lru/stalker/cop/HelpCall;->br:F

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result p3

    add-float/2addr p1, p3

    int-to-float p2, p2

    const p3, 0x3d99999a    # 0.075f

    mul-float/2addr p2, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :goto_1
    iput p1, p0, Lru/stalker/cop/HelpCall;->by:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 495
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->host:Lru/stalker/cop/HelpCall$Host;

    invoke-interface {v0}, Lru/stalker/cop/HelpCall$Host;->visibleNow()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 496
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 497
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 498
    iget v3, p0, Lru/stalker/cop/HelpCall;->state:I

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x1

    if-eq v3, v5, :cond_2

    if-eq v3, v4, :cond_2

    const/4 v7, 0x5

    if-eq v3, v7, :cond_2

    iget v3, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-eq v3, v6, :cond_2

    if-ne v3, v4, :cond_1

    goto :goto_0

    :cond_1
    move v3, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v3, v6

    :goto_1
    const/4 v7, 0x2

    if-nez p1, :cond_c

    .line 500
    invoke-direct {p0, v0, v2}, Lru/stalker/cop/HelpCall;->hit(FF)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->pressed:I

    if-ltz p1, :cond_3

    .line 502
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return v6

    .line 505
    :cond_3
    iget-boolean p1, p0, Lru/stalker/cop/HelpCall;->expanded:Z

    if-eqz p1, :cond_5

    iget p1, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eq p1, v5, :cond_4

    if-ne p1, v4, :cond_5

    :cond_4
    move p1, v6

    goto :goto_2

    :cond_5
    move p1, v1

    .line 506
    :goto_2
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->showButton()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->modal()Z

    move-result v4

    if-nez v4, :cond_6

    if-nez p1, :cond_6

    iget p1, p0, Lru/stalker/cop/HelpCall;->bx:F

    sub-float p1, v0, p1

    float-to-double v4, p1

    iget p1, p0, Lru/stalker/cop/HelpCall;->by:F

    sub-float p1, v2, p1

    float-to-double v8, p1

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    iget p1, p0, Lru/stalker/cop/HelpCall;->br:F

    const v8, 0x3faccccd    # 1.35f

    mul-float/2addr p1, v8

    float-to-double v8, p1

    cmpg-double p1, v4, v8

    if-gez p1, :cond_6

    .line 507
    iput-boolean v6, p0, Lru/stalker/cop/HelpCall;->pressBtn:Z

    .line 508
    iput-boolean v1, p0, Lru/stalker/cop/HelpCall;->dragging:Z

    .line 509
    iput v0, p0, Lru/stalker/cop/HelpCall;->downX:F

    .line 510
    iput v2, p0, Lru/stalker/cop/HelpCall;->downY:F

    .line 511
    iget p1, p0, Lru/stalker/cop/HelpCall;->bx:F

    iput p1, p0, Lru/stalker/cop/HelpCall;->startBX:F

    .line 512
    iget p1, p0, Lru/stalker/cop/HelpCall;->by:F

    iput p1, p0, Lru/stalker/cop/HelpCall;->startBY:F

    .line 513
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/HelpCall;->downAt:J

    .line 514
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    return v6

    .line 517
    :cond_6
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->modal()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 519
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_9

    .line 520
    iget p1, p0, Lru/stalker/cop/HelpCall;->state:I

    if-eq p1, v6, :cond_8

    const/4 v0, 0x6

    if-ne p1, v0, :cond_7

    goto :goto_3

    .line 521
    :cond_7
    iget p1, p0, Lru/stalker/cop/HelpCall;->inState:I

    if-ne p1, v7, :cond_9

    invoke-direct {p0, v6}, Lru/stalker/cop/HelpCall;->setIn(I)V

    goto :goto_4

    .line 520
    :cond_8
    :goto_3
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->setState(I)V

    :cond_9
    :goto_4
    return v6

    :cond_a
    if-eqz v3, :cond_b

    .line 525
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->panel:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_b

    return v6

    :cond_b
    return v1

    .line 527
    :cond_c
    iget-boolean v3, p0, Lru/stalker/cop/HelpCall;->pressBtn:Z

    if-eqz v3, :cond_14

    if-ne p1, v7, :cond_f

    .line 529
    iget-boolean p1, p0, Lru/stalker/cop/HelpCall;->dragging:Z

    if-nez p1, :cond_e

    iget p1, p0, Lru/stalker/cop/HelpCall;->downX:F

    sub-float p1, v0, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    cmpl-float p1, p1, v3

    if-gtz p1, :cond_d

    iget p1, p0, Lru/stalker/cop/HelpCall;->downY:F

    sub-float p1, v2, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_e

    .line 530
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v7, p0, Lru/stalker/cop/HelpCall;->downAt:J

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x8c

    cmp-long p1, v3, v7

    if-lez p1, :cond_e

    iput-boolean v6, p0, Lru/stalker/cop/HelpCall;->dragging:Z

    .line 531
    :cond_e
    iget-boolean p1, p0, Lru/stalker/cop/HelpCall;->dragging:Z

    if-eqz p1, :cond_13

    .line 532
    iget p1, p0, Lru/stalker/cop/HelpCall;->startBX:F

    add-float/2addr p1, v0

    iget v0, p0, Lru/stalker/cop/HelpCall;->downX:F

    sub-float/2addr p1, v0

    iget v0, p0, Lru/stalker/cop/HelpCall;->br:F

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v3

    add-float/2addr v0, v3

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lru/stalker/cop/HelpCall;->br:F

    sub-float/2addr v3, v4

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {p1, v0, v3}, Lru/stalker/cop/HelpCall;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->bx:F

    .line 533
    iget p1, p0, Lru/stalker/cop/HelpCall;->startBY:F

    add-float/2addr p1, v2

    iget v0, p0, Lru/stalker/cop/HelpCall;->downY:F

    sub-float/2addr p1, v0

    iget v0, p0, Lru/stalker/cop/HelpCall;->br:F

    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lru/stalker/cop/HelpCall;->br:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/HelpCall;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {p1, v0, v1}, Lru/stalker/cop/HelpCall;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lru/stalker/cop/HelpCall;->by:F

    .line 534
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    goto :goto_6

    :cond_f
    if-eq p1, v6, :cond_10

    if-ne p1, v5, :cond_13

    .line 537
    :cond_10
    iput-boolean v1, p0, Lru/stalker/cop/HelpCall;->pressBtn:Z

    .line 538
    iget-boolean v0, p0, Lru/stalker/cop/HelpCall;->dragging:Z

    if-eqz v0, :cond_11

    .line 539
    iget-object p1, p0, Lru/stalker/cop/HelpCall;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lru/stalker/cop/HelpCall;->bx:F

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    const-string v2, "help_call_x"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lru/stalker/cop/HelpCall;->by:F

    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    const-string v2, "help_call_y"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_5

    :cond_11
    if-ne p1, v6, :cond_12

    .line 541
    invoke-virtual {p0, v6}, Lru/stalker/cop/HelpCall;->performHapticFeedback(I)Z

    .line 542
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->onButton()V

    .line 544
    :cond_12
    :goto_5
    iput-boolean v1, p0, Lru/stalker/cop/HelpCall;->dragging:Z

    .line 545
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    :cond_13
    :goto_6
    return v6

    .line 549
    :cond_14
    iget v1, p0, Lru/stalker/cop/HelpCall;->pressed:I

    if-ltz v1, :cond_18

    const/4 v3, -0x1

    if-ne p1, v6, :cond_16

    .line 552
    iput v3, p0, Lru/stalker/cop/HelpCall;->pressed:I

    .line 553
    invoke-direct {p0, v0, v2}, Lru/stalker/cop/HelpCall;->hit(FF)I

    move-result p1

    if-ne p1, v1, :cond_15

    .line 554
    invoke-virtual {p0, v6}, Lru/stalker/cop/HelpCall;->performHapticFeedback(I)Z

    .line 555
    invoke-direct {p0, v1}, Lru/stalker/cop/HelpCall;->onPress(I)V

    .line 557
    :cond_15
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    goto :goto_7

    :cond_16
    if-ne p1, v5, :cond_17

    .line 559
    iput v3, p0, Lru/stalker/cop/HelpCall;->pressed:I

    .line 560
    invoke-virtual {p0}, Lru/stalker/cop/HelpCall;->invalidate()V

    :cond_17
    :goto_7
    return v6

    .line 564
    :cond_18
    invoke-direct {p0}, Lru/stalker/cop/HelpCall;->modal()Z

    move-result p1

    return p1
.end method

.method start()V
    .locals 2

    .line 192
    iget-boolean v0, p0, Lru/stalker/cop/HelpCall;->started:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->started:Z

    .line 194
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/HelpCall;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method stop()V
    .locals 2

    const/4 v0, 0x0

    .line 198
    iput-boolean v0, p0, Lru/stalker/cop/HelpCall;->started:Z

    .line 199
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->h:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 200
    iget-object v0, p0, Lru/stalker/cop/HelpCall;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method
