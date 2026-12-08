package ru.stalker.anomaly;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathEffect;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.text.InputFilter;
import android.util.AtomicFile;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.libsdl.app.SDLActivity;
import org.libtorrent4j.SessionHandle;
import ru.stalker.anomaly.Lang;

/* loaded from: classes.dex */
final class TouchControls extends View {
    private static final int ACC = -2052048;
    private static final int AS_EDGE = -2696226;
    private static final int AS_FILL = -15986926;
    private static final int AS_RED_FILL = -12579576;
    private static final int AS_RED_I = -42428;
    private static final int AS_TXT = -1117710;
    private static final int A_DOWN = 0;
    private static final int A_MOVE = 2;
    private static final int A_SCROLL = 8;
    private static final int A_UP = 1;
    private static final int BLEED_MIN = 40;
    private static final int CREAM = -1514280;
    static final int EDGE_SPRINT_LEN_DEF = 145;
    private static final String FOOD_ITEMS = "bread,kolbasa,conserva";
    private static final String FUNCS_LIST = "quickthrow,dosimeter,silencer,unload,mask,hud,qslot1,qslot2,qslot3,qslot4";
    static final String F_CARD = "f_shturm_card";
    static final String F_CURTAIN = "f_prizrak_curtain";
    static final String F_FADE = "f_prizrak_fade";
    static final String F_GYRO = "f_strelok_gyro";
    static final String F_RANGE = "f_strelok_range";
    static final String F_RELEASE = "f_strelok_release";
    static final String F_RETURN = "f_shturm_return";
    static final String F_TARGET = "f_shturm_target";
    static final String F_TILT = "f_prizrak_tilt";
    static final String F_WALK = "f_strelok_walk";
    private static final String GEAR_LIST = "pda,map,nv,qsave,qload";
    private static final int GH_HOT = -1550258;
    private static final int GH_ICE = -7348782;
    private static final int GH_LINE = -1642768;
    private static final int HEALTH_DANGER = 350;
    private static final int HEALTH_LOW = 600;
    private static final float IDLE_ALPHA = 0.45f;
    private static final long IDLE_FADE_MS = 500;
    private static final long IDLE_MS = 4000;
    private static final int INK = -16052978;
    private static final String ITEMS_LIST = "it_medkit,it_medkit_army,it_medkit_sci,bandage,it_antirad,it_vodka,it_energy,it_bread,it_kolbasa,it_conserva";
    private static final int LMB = 1;
    private static final float MAX_SZ = 2.5f;
    private static final float MIN_SZ = 0.5f;
    private static final int MK_CREAM = -1186090;
    private static final int MK_GLASS = -16119288;
    static final String PREF_ACTION_ALWAYS = "action_always";
    static final String PREF_EDGE_SPRINT = "edge_sprint";
    static final String PREF_EDGE_SPRINT_LEN = "edge_sprint_len";
    static final String PREF_RUN_LOCK_ICON = "run_lock_icon";
    static final String PREF_SCHEME = "ctrl_scheme";
    private static final String PREF_SNAP = "ctl_snap";
    static final String PREF_VIBRO = "vibro";
    private static final String QSLOTS_LIST = "qslot1,qslot2,qslot3,qslot4";
    private static final int RAD_MIN = 250;
    private static final float RING_INNER = 0.6f;
    private static final int RMB = 2;
    private static final float RUN_LOCK_DIST = 2.4f;
    private static final long RUN_LOCK_HOLD_MS = 400;
    private static final float RUN_LOCK_MAX = 2.9f;
    private static final String SAW_FUEL_SECT = "ammo_chainsaw_fuel";
    private static final long SAW_HOLD_MS = 350;
    static final int SCHEME_ASSAULT = 2;
    static final int SCHEME_CLASSIC = 0;
    static final int SCHEME_GHOST = 3;
    static final int SCHEME_MARKSMAN = 4;
    static final int SCHEME_TACTICAL = 1;
    private static final String SQUAD_LIST = "companions,cmp_move,cmp_combat,cmp_stealth,cmp_loot";
    private static final int T_AIM = 4;
    private static final int T_ASSIST = 11;
    private static final int T_CARD = 16;
    private static final int T_CONTEXT = 13;
    private static final int T_FIRE = 3;
    private static final int T_FUEL = 19;
    private static final int T_GYRO = 10;
    private static final int T_HOLD = 0;
    private static final int T_ITEM = 7;
    private static final int T_JOY = 6;
    private static final int T_MENU = 5;
    private static final int T_PANEL = 8;
    private static final int T_QUICK = 17;
    private static final int T_RUN = 9;
    private static final int T_STANCE = 18;
    private static final int T_TAP = 2;
    private static final int T_TOGGLE = 1;
    private static final int T_VIEW = 15;
    private static final int T_WHEEL = 12;
    private static final int T_ZOOM = 14;
    private static final String WEAPONS_LIST = "knife,pistol,rifle,grenade,binoc,bolt,detector,firemode,safemode,quickthrow";
    private static final long WHEEL_HOLD_MS = 200;
    private final float FIRE_LOOK_SLOP;
    private boolean actionAlways;
    private boolean adsByFire;
    private Btn aim;
    private long aimDownT;
    private float aimDownX;
    private boolean aimHold;
    private boolean aimLeaned;
    private boolean aimLook;
    private boolean aimLookActive;
    private float aimLookX;
    private float aimLookY;
    private SharedPreferences aimPrefs;
    private long aimRetry;
    private boolean aimWasOn;
    private float aimZoomY;
    private boolean aimZoomed;
    private final float alpha;
    private boolean analogWalk;
    private final RectF arcRect;
    private boolean assistSent;
    private boolean autoRun;
    private final RectF backRect;
    private ControlsEditBar bar;
    private final Paint bmp;
    private final List<Btn> buttons;
    private boolean carrying;
    private boolean clickPending;
    private final Typeface condensed;
    private Btn ctxBtn;
    private boolean ctxLongFired;
    private final Runnable ctxLongRun;
    private float curtainDownY;
    private boolean curtainOpen;
    private int curtainPointer;
    private int curtainSel;
    private boolean cutscene;
    private final Runnable deferredClick;
    private final Runnable deferredRelease;
    private float dragDX;
    private float dragDY;
    private int dragPointer;
    private boolean edgeSprint;
    private float edgeSprintLen;
    private boolean edgeSprintOn;
    private Bitmap editBackdrop;
    private AlertDialog editDialog;
    private boolean editing;
    private Btn esc;
    private int extras;
    private boolean fCard;
    private boolean fCurtain;
    private boolean fFade;
    private boolean fGyro;
    private boolean fRange;
    private boolean fRelease;
    private boolean fReturn;
    private boolean fTarget;
    private boolean fTilt;
    private boolean fWalk;
    private final Runnable fadeAnim;
    private final Paint fill;
    private Btn fire;
    private float fireLastX;
    private float fireLastY;
    private boolean fireLook;
    private boolean fireLookActive;
    private float fireStartX;
    private float fireStartY;
    private final long firstLoadAt;
    private boolean firstLoadDone;
    private int firstLoadStage;
    private Btn flyBtn;
    private Drawable flyGlyph;
    private Bitmap flyIcon;
    private boolean flying;
    private Btn fuelBtn;
    private float guideX;
    private float guideY;
    private boolean gyroInvY;
    private long gyroLastNs;
    private final SensorEventListener gyroListener;
    private int gyroMode;
    private long gyroMuteUntil;
    private boolean gyroOn;
    private boolean gyroRegistered;
    private float gyroSens;
    private Sensor gyroSensor;
    private final Handler h;
    private boolean holdRefire;
    private String hudAction;
    private long hudActionT;
    private int hudAmmo;
    private int hudAnomaly;
    private int hudBleed;
    private int hudFire;
    private int hudHealth;
    private boolean hudKnown;
    private boolean hudKnownHp;
    private int hudMag;
    private int hudPower;
    private String hudQslots;
    private int hudRad;
    private int hudSatiety;
    private int hudSlot;
    private int hudTargetDist;
    private int hudTargetRel;
    private final RectF iconRect;
    private final Runnable idleAnim;
    private final HashMap<String, Drawable> itemGlyphs;
    private final Btn joy;
    private float joyBaseX;
    private float joyBaseY;
    private Drawable joyGlyph;
    private int joyPointer;
    private float joyR;
    private boolean joyStatic;
    private float joyX;
    private float joyY;
    private boolean kA;
    private boolean kD;
    private boolean kS;
    private boolean kW;
    private long lastActivity;
    private long lastPressAt;
    private String lastSlots;
    private long lastTapUp;
    private float lastTapX;
    private float lastTapY;
    private int leanKey;
    private boolean leanToggle;
    private boolean listsSent;
    private final boolean live;
    private boolean loading;
    private float lookLastX;
    private float lookLastY;
    private int lookPointer;
    private float lookRemX;
    private float lookRemY;
    private final float lookSens;
    private boolean lowCrouch;
    private Btn lowCrouchBtn;
    private final Runnable lowCrouchRun;
    private boolean lowCrouchShift;
    private boolean menuLongFired;
    private final Runnable menuLongPress;
    private int mouseState;
    private final Path octP;
    private Runnable onEditEnd;
    private Runnable onMenuTap;
    private Runnable onOpenPanel;
    private Runnable onSchemeChange;
    private long padCheck;
    private boolean padConnected;
    private boolean padForce;
    private boolean padHide;
    private boolean padJoyHide;
    private boolean pausedByEdit;
    private float pinchD0;
    private int pinchPointer;
    private float pinchSz0;
    private final Runnable poll;
    private Btn popup;
    private final Runnable popupAnim;
    private final Runnable popupClose;
    private int popupFlash;
    private int popupHover;
    private final List<Btn> popupItems;
    private int popupPointer;
    private boolean popupSlid;
    private final List<float[]> popupSlots;
    private long popupT0;
    private final boolean preview;
    private Btn quickBtn;
    private boolean quickHeld;
    private int quickPrev;
    private final Runnable quickRun;
    private int quickStage;
    private long quickT;
    private long quickT2;
    private int refireAmmo;
    private long refirePressT;
    private final Runnable refireRun;
    private long refireShotT;
    private boolean relFire;
    private boolean relFireAds;
    private final Runnable relFireAdsRun;
    private Bitmap ringBmp;
    private final Paint ringPaint;
    private boolean runLockHot;
    private boolean runLockIconOn;
    private final Runnable runLockRun;
    private boolean saw;
    private boolean sawArtLoaded;
    private int sawCans;
    private Drawable sawGlRefuel;
    private Drawable sawGlSaw;
    private Drawable sawGlSlash;
    private Drawable sawGlThrust;
    private Bitmap sawIcRefuel;
    private Bitmap sawIcSaw;
    private Bitmap sawIcSlash;
    private Bitmap sawIcThrust;
    private Bitmap sawPlate;
    private int sawSlotMask;
    private final float scale;
    private final int sch;
    private float scrollAcc;
    private Btn sel;
    private SensorManager sensors;
    private boolean sheet;
    private final RectF sheetAlways;
    private final List<Btn> sheetBtns;
    private final RectF sheetDone;
    private float sheetDownScroll;
    private float sheetDownY;
    private boolean sheetDrawing;
    private final RectF sheetEdge;
    private float sheetMax;
    private boolean sheetMoved;
    private boolean sheetOnly;
    private final Path sheetPath;
    private int sheetPointer;
    private final List<RectF> sheetRects;
    private float sheetScroll;
    private float sheetTop;
    private Boolean snapOn;
    private Btn sprintBtn;
    private long sprintRetry;
    private int sprintState;
    private float stanceDownY;
    private boolean stanceUsed;
    private final Paint stroke;
    private final boolean tac;
    private boolean thirdPerson;
    private boolean threeFingerHint;
    private float tiltBase;
    private int tiltKey;
    private final SensorEventListener tiltListener;
    private boolean tiltRegistered;
    private Sensor tiltSensor;
    private final Paint txt;
    private final Btn uiBack;
    private long uiDownTime;
    private float uiDownX;
    private float uiDownY;
    private final Btn uiKeys;
    private float uiLastX;
    private float uiLastY;
    private boolean uiLong;
    private final Runnable uiLongPress;
    private boolean uiMainMenu;
    private boolean uiMode;
    private boolean uiMoved;
    private int uiPointer;
    private final Runnable uiPress;
    private boolean uiPressed;
    private boolean uiRelative;
    private boolean uiScrolling;
    private int uiSecond;
    private final ArrayDeque<String> undo;
    private float unit;
    private Vibrator vibrator;
    private boolean vibro;
    private Btn viewBtn;
    private boolean weaponAltSight;
    private int weaponGL;
    private Btn wheel;
    private final Runnable wheelAnim;
    private float wheelCx;
    private float wheelCy;
    private float wheelDownX;
    private float wheelDownY;
    private final Runnable wheelHoldRun;
    private final List<Btn> wheelItems;
    private boolean wheelPad;
    private Btn wheelPending;
    private int wheelPointer;
    private float wheelR;
    private float wheelR0;
    private int wheelSel;
    private boolean wheelSticky;
    private long wheelT0;
    private int zoomCaps;
    private float zoomKnob;
    static final String[] SCHEME_NAMES = {"Классика", "Тактика", "Штурм", "Призрак", "Стрелок"};
    static final String[] SCHEME_NOTES = {"Все кнопки с картинками — на экране", "Колёса и «Действие» от движка", "Ближний бой, четыре пальца", "Чистый экран, кнопки приходят сами", "Дальний бой, выстрел на отпускание"};
    private static final int AS_RED = -1949393;
    private static final int MK_AMB = -875199;
    static final int[] SCHEME_COLORS = {-6643546, -1251366, AS_RED, -8399928, MK_AMB};
    private static final String[] SCHEME_FILES = {"controls", "controls_tac", "controls_shturm", "controls_prizrak", "controls_strelok"};
    private static final int[] MOD_KEY_CHOICES = buildModKeyChoices();
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface MONO = Typeface.create(Typeface.MONOSPACE, 0);
    private static final String[] CURTAIN_IN = {"inventory", "pda", "map", "torch", "nv", "qsave"};
    private static final String[] CURTAIN_OUT = {"detector", "dosimeter", "mask", "squad", "qslots", "hud"};
    private static final String[] FIRST_LOAD_STAGES = {"Запуск игры", "Чтение архивов игры", "Подготовка графики", "Подключение звука", "Загрузка ресурсов", "Переход в меню"};
    private static final String[] SHEET_TITLES = {"БОЙ", "ДВИЖЕНИЕ", "ЛЕЧЕНИЕ И ЕДА", "СНАРЯЖЕНИЕ"};
    private static final String[] SHEET_IDS = {",fire,aim,reload,cs_fuel,inspect,grenade,firemode,wpn_func,wpn_next,weapons,knife,pistol,rifle,bolt,binoc,drop,lean_l,lean_r,assist,gyro,", ",jump,crouch,sprint,walk,fly,", ",items,medkit,bandage,heal,food,belt,"};

    private static float easeOutBack(float f) {
        float f2 = f - 1.0f;
        return (2.70158f * f2 * f2 * f2) + 1.0f + (1.70158f * f2 * f2);
    }

    private static float easeOutCubic(float f) {
        float f2 = 1.0f - f;
        return 1.0f - ((f2 * f2) * f2);
    }

    private boolean isToggleType(int i) {
        return i == 1 || i == 4 || i == T_RUN || i == T_GYRO || i == T_ASSIST || i == T_STANCE;
    }

    private boolean uiKeysShown() {
        return false;
    }

    static int scheme(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
        int i = 0;
        if (!sharedPreferences.contains(PREF_SCHEME) && layoutFile(context, 0, false).getBaseFile().exists() && !layoutFile(context, 1, false).getBaseFile().exists()) {
            i = 1;
        }
        int i2 = sharedPreferences.getInt(PREF_SCHEME, i ^ 1);
        if (i2 < 0 || i2 > 4) {
            return 1;
        }
        return i2;
    }

    static boolean feature(Context context, String str) {
        return context.getSharedPreferences("launcher_anomaly", 4).getBoolean(str, true);
    }

    static void setScheme(Context context, int i) {
        context.getSharedPreferences("launcher_anomaly", 4).edit().putInt(PREF_SCHEME, i).commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Btn {
        String[] contents;
        String copyOf;
        float cx;
        float cy;
        String[] defContents;
        int defKey;
        String defLabel;
        final boolean defVisible;
        String emptyText;
        final float fr;
        final boolean fromBottom;
        final boolean fromRight;
        final float fx;
        final float fy;
        Drawable glyph;
        Drawable glyph0;
        Bitmap icon;
        Bitmap icon0;
        final String id;
        String items;
        int key;
        String label;
        String label0;
        boolean moved;
        boolean on;
        boolean pill;
        float pillW;
        int qslot;
        float r;
        boolean sawLook;
        String shortName;
        boolean showLabel;
        int slot;
        boolean slotKnown;
        String title;
        final int type;
        boolean visible;
        float x;
        float y;
        float sz = 1.0f;
        float fxw = -1.0f;
        int pointer = -1;
        int count = -1;
        float op = 1.0f;
        String slotName = "";
        String slotAmmo = "";

        Btn(String str, String str2, int i, int i2, boolean z, float f, boolean z2, float f2, float f3, boolean z3) {
            this.id = str;
            this.label = str2;
            this.key = i;
            this.type = i2;
            this.fromRight = z;
            this.fx = f;
            this.fromBottom = z2;
            this.fy = f2;
            this.fr = f3;
            this.visible = z3;
            this.defVisible = z3;
        }

        boolean hit(float f, float f2) {
            float f3 = f - this.x;
            float f4 = f2 - this.y;
            if ((this.type == TouchControls.T_CONTEXT || this.pill) && this.pillW > this.r) {
                return Math.abs(f3) <= this.pillW + (this.r * 0.2f) && Math.abs(f4) <= this.r * 1.1f;
            }
            float f5 = (f3 * f3) + (f4 * f4);
            float f6 = this.r;
            return f5 <= (f6 * 1.15f) * (f6 * 1.15f);
        }
    }

    boolean isUiMode() {
        return this.uiMode;
    }

    TouchControls(Context context, float f, float f2, float f3, boolean z) {
        this(context, f, f2, f3, z, -1, false);
    }

    TouchControls(Context context, float f, float f2, float f3, boolean z, int i, boolean z2) {
        super(context);
        String stringExtra;
        Btn byId;
        ArrayList arrayList = new ArrayList();
        this.buttons = arrayList;
        this.joy = new Btn("joy", "ДВИЖЕНИЕ", 0, T_JOY, false, 0.3f, true, 0.3f, 0.14f, true);
        this.uiBack = new Btn("back", "НАЗАД", 111, 2, true, 0.1f, false, 0.1f, 0.068f, true);
        this.uiMode = true;
        this.loading = false;
        this.joyPointer = -1;
        this.lookPointer = -1;
        this.uiPointer = -1;
        this.uiSecond = -1;
        this.fill = new Paint(1);
        Paint paint = new Paint(1);
        this.stroke = paint;
        Paint paint2 = new Paint(1);
        this.txt = paint2;
        this.h = new Handler(Looper.getMainLooper());
        this.sawCans = -1;
        this.zoomCaps = -1;
        this.edgeSprintOn = true;
        this.runLockIconOn = true;
        this.edgeSprintLen = 1.45f;
        this.gyroListener = new SensorEventListener() { // from class: ru.stalker.anomaly.TouchControls.1
            @Override // android.hardware.SensorEventListener
            public void onAccuracyChanged(Sensor sensor, int i2) {
            }

            @Override // android.hardware.SensorEventListener
            public void onSensorChanged(SensorEvent sensorEvent) {
                long j = sensorEvent.timestamp;
                float f4 = TouchControls.this.gyroLastNs == 0 ? 0.0f : (j - TouchControls.this.gyroLastNs) * 1.0E-9f;
                TouchControls.this.gyroLastNs = j;
                if (f4 <= 0.0f || f4 > 0.1f || TouchControls.this.editing || TouchControls.this.uiMode || !TouchControls.this.gyroOn || SystemClock.uptimeMillis() < TouchControls.this.gyroMuteUntil) {
                    return;
                }
                if (TouchControls.this.gyroMode != 1 || TouchControls.this.aiming() || TouchControls.this.engineZoomed()) {
                    float f5 = (TouchControls.this.getDisplay() != null ? TouchControls.this.getDisplay().getRotation() : 1) == 3 ? 1.0f : -1.0f;
                    float f6 = sensorEvent.values[0] * f5;
                    float f7 = (-sensorEvent.values[1]) * f5;
                    if (TouchControls.this.gyroInvY) {
                        f7 = -f7;
                    }
                    float f8 = TouchControls.this.gyroSens * 417.0f * f4;
                    TouchControls.this.mouseMove(f6 * f8, f7 * f8);
                }
            }
        };
        this.tiltBase = Float.NaN;
        this.tiltListener = new SensorEventListener() { // from class: ru.stalker.anomaly.TouchControls.2
            @Override // android.hardware.SensorEventListener
            public void onAccuracyChanged(Sensor sensor, int i2) {
            }

            @Override // android.hardware.SensorEventListener
            public void onSensorChanged(SensorEvent sensorEvent) {
                int i2 = 0;
                if (TouchControls.this.editing || TouchControls.this.uiMode || TouchControls.this.padMode() || TouchControls.this.curtainOpen) {
                    if (TouchControls.this.tiltKey != 0) {
                        TouchControls.keyUp(TouchControls.this.tiltKey);
                        TouchControls.this.tiltKey = 0;
                        TouchControls.this.invalidate();
                        return;
                    }
                    return;
                }
                int rotation = TouchControls.this.getDisplay() != null ? TouchControls.this.getDisplay().getRotation() : 1;
                float[] fArr = sensorEvent.values;
                float f4 = rotation == 3 ? fArr[1] : -fArr[1];
                float[] fArr2 = sensorEvent.values;
                double d = f4;
                double d2 = rotation == 3 ? -fArr2[0] : fArr2[0];
                if (Math.hypot(d, d2) < 3.0d) {
                    return;
                }
                float f5 = (float) (-Math.toDegrees(Math.atan2(d, d2)));
                if (Float.isNaN(TouchControls.this.tiltBase)) {
                    TouchControls.this.tiltBase = f5;
                }
                float f6 = f5 - TouchControls.this.tiltBase;
                if (Math.abs(f6) < 6.0f) {
                    TouchControls.this.tiltBase += 0.02f * f6;
                }
                int i3 = TouchControls.this.tiltKey;
                if (f6 > 14.0f) {
                    i2 = 33;
                } else if (f6 < -14.0f) {
                    i2 = 45;
                } else if (Math.abs(f6) >= 8.0f) {
                    i2 = i3;
                }
                if (i2 != TouchControls.this.tiltKey) {
                    if (TouchControls.this.tiltKey != 0) {
                        TouchControls.keyUp(TouchControls.this.tiltKey);
                    }
                    if (i2 != 0) {
                        TouchControls.keyDown(i2);
                        TouchControls.this.performHapticFeedback(4);
                    }
                    TouchControls.this.tiltKey = i2;
                    TouchControls.this.invalidate();
                }
            }
        };
        this.quickRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.3
            @Override // java.lang.Runnable
            public void run() {
                Btn btn = TouchControls.this.quickBtn;
                if (btn == null) {
                    TouchControls.this.quickStage = 0;
                    return;
                }
                long uptimeMillis = SystemClock.uptimeMillis();
                int i2 = TouchControls.this.quickStage;
                if (i2 != 1) {
                    if (i2 != 2) {
                        if (i2 == 3) {
                            if (uptimeMillis - TouchControls.this.quickT >= (btn.qslot == 4 ? 1100 : btn.qslot == TouchControls.T_JOY ? 900 : 650)) {
                                if (TouchControls.this.fReturn && TouchControls.this.quickPrev >= 1 && TouchControls.this.quickPrev <= 3 && TouchControls.this.quickPrev != btn.qslot) {
                                    TouchControls touchControls = TouchControls.this;
                                    touchControls.tapKey(touchControls.quickPrev + TouchControls.T_ITEM);
                                }
                                TouchControls.this.quickStage = 0;
                                TouchControls.this.quickBtn = null;
                                return;
                            }
                        }
                    } else if (!TouchControls.this.quickHeld) {
                        if (uptimeMillis - TouchControls.this.quickT > (btn.qslot == 1 ? 90 : 140)) {
                            TouchControls.this.mouseUp(1);
                            TouchControls.this.quickStage = 3;
                            TouchControls.this.quickT = uptimeMillis;
                        }
                    }
                } else if (TouchControls.this.hudSlot == btn.qslot) {
                    if (TouchControls.this.quickT2 == 0) {
                        TouchControls.this.quickT2 = uptimeMillis;
                    }
                    if (uptimeMillis - TouchControls.this.quickT2 >= (btn.qslot == 1 ? 260 : 380)) {
                        TouchControls.this.mouseDown(1);
                        TouchControls.this.quickStage = 2;
                        TouchControls.this.quickT = uptimeMillis;
                    }
                } else if (uptimeMillis - TouchControls.this.quickT > 1600) {
                    TouchControls.this.quickStage = 0;
                    TouchControls.this.quickBtn = null;
                    return;
                }
                TouchControls.this.h.postDelayed(this, 40L);
            }
        };
        this.zoomKnob = MIN_SZ;
        this.relFireAdsRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1757lambda$new$2$rustalkeranomalyTouchControls();
            }
        };
        this.popupPointer = -1;
        this.popupHover = -1;
        this.popupFlash = -1;
        this.popupItems = new ArrayList();
        this.popupSlots = new ArrayList();
        this.popupAnim = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.4
            @Override // java.lang.Runnable
            public void run() {
                TouchControls.this.invalidate();
                if (TouchControls.this.popup == null || SystemClock.uptimeMillis() - TouchControls.this.popupT0 >= 450) {
                    return;
                }
                TouchControls.this.h.postDelayed(this, 16L);
            }
        };
        this.popupClose = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.closePopup();
            }
        };
        this.wheelPointer = -1;
        this.wheelSel = -1;
        this.wheelItems = new ArrayList();
        this.wheelHoldRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1760lambda$new$3$rustalkeranomalyTouchControls();
            }
        };
        this.wheelAnim = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.5
            @Override // java.lang.Runnable
            public void run() {
                TouchControls.this.invalidate();
                if (TouchControls.this.wheel == null || SystemClock.uptimeMillis() - TouchControls.this.wheelT0 >= TouchControls.WHEEL_HOLD_MS) {
                    return;
                }
                TouchControls.this.h.postDelayed(this, 16L);
            }
        };
        this.arcRect = new RectF();
        this.ringPaint = new Paint(3);
        this.condensed = Typeface.create("sans-serif-condensed", 1);
        this.octP = new Path();
        this.itemGlyphs = new HashMap<>();
        this.curtainPointer = -1;
        this.curtainSel = -1;
        this.lastActivity = SystemClock.uptimeMillis();
        this.idleAnim = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.6
            @Override // java.lang.Runnable
            public void run() {
                TouchControls.this.invalidate();
                long uptimeMillis = SystemClock.uptimeMillis() - TouchControls.this.lastActivity;
                long j = (TouchControls.this.sch == 3 && TouchControls.this.fFade) ? 3000L : TouchControls.IDLE_MS;
                if (uptimeMillis < j) {
                    TouchControls.this.h.postDelayed(this, j - uptimeMillis);
                } else if (uptimeMillis < j + TouchControls.IDLE_FADE_MS) {
                    TouchControls.this.h.postDelayed(this, 16L);
                }
            }
        };
        this.undo = new ArrayDeque<>();
        this.guideX = -1.0f;
        this.guideY = -1.0f;
        this.poll = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.8
            /* JADX WARN: Removed duplicated region for block: B:113:0x00bf A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Removed duplicated region for block: B:12:0x0034  */
            /* JADX WARN: Removed duplicated region for block: B:21:0x0052  */
            /* JADX WARN: Removed duplicated region for block: B:24:0x005d  */
            /* JADX WARN: Removed duplicated region for block: B:27:0x0079  */
            /* JADX WARN: Removed duplicated region for block: B:30:0x0086  */
            /* JADX WARN: Removed duplicated region for block: B:32:0x008d  */
            /* JADX WARN: Removed duplicated region for block: B:43:0x00ad  */
            /* JADX WARN: Removed duplicated region for block: B:47:0x0101  */
            /* JADX WARN: Removed duplicated region for block: B:51:0x0111  */
            /* JADX WARN: Removed duplicated region for block: B:54:0x011d  */
            /* JADX WARN: Removed duplicated region for block: B:60:0x01e3  */
            /* JADX WARN: Removed duplicated region for block: B:74:0x012c A[EXC_TOP_SPLITTER, SYNTHETIC] */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public void run() {
                /*
                    Method dump skipped, instructions count: 544
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.AnonymousClass8.run():void");
            }
        };
        this.hudAction = "";
        this.hudAmmo = -1;
        this.hudMag = 0;
        this.hudSlot = 0;
        this.hudHealth = 1000;
        this.hudBleed = 0;
        this.hudRad = 0;
        this.hudTargetDist = -1;
        this.hudAnomaly = -1;
        this.hudSatiety = -1;
        this.hudPower = 1000;
        this.hudQslots = "";
        this.fadeAnim = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.9
            @Override // java.lang.Runnable
            public void run() {
                TouchControls.this.invalidate();
                if (SystemClock.uptimeMillis() - TouchControls.this.hudActionT < 220) {
                    TouchControls.this.h.postDelayed(this, 16L);
                }
            }
        };
        this.ctxLongRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1751lambda$new$11$rustalkeranomalyTouchControls();
            }
        };
        this.deferredRelease = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1752lambda$new$14$rustalkeranomalyTouchControls();
            }
        };
        this.deferredClick = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1753lambda$new$15$rustalkeranomalyTouchControls();
            }
        };
        this.uiPress = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1754lambda$new$16$rustalkeranomalyTouchControls();
            }
        };
        this.uiLongPress = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1756lambda$new$18$rustalkeranomalyTouchControls();
            }
        };
        this.uiKeys = new Btn("uikeys", "КЛАВИША", 0, 2, true, 0.1f, false, 0.1f, 0.05f, true);
        this.firstLoadAt = SystemClock.uptimeMillis();
        this.FIRE_LOOK_SLOP = getResources().getDisplayMetrics().density * 14.0f;
        this.menuLongPress = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1758lambda$new$23$rustalkeranomalyTouchControls();
            }
        };
        this.refireAmmo = -1;
        this.refireRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls.10
            @Override // java.lang.Runnable
            public void run() {
                if (TouchControls.this.holdRefire && !TouchControls.this.uiMode && TouchControls.this.fireHeld()) {
                    long uptimeMillis = SystemClock.uptimeMillis();
                    if (TouchControls.this.hudAmmo != TouchControls.this.refireAmmo) {
                        TouchControls touchControls = TouchControls.this;
                        touchControls.refireAmmo = touchControls.hudAmmo;
                        TouchControls.this.refireShotT = uptimeMillis;
                    }
                    if (!TouchControls.this.saw && TouchControls.this.hudAmmo > 0 && TouchControls.this.weaponGL <= 0 && ((TouchControls.this.hudSlot == 2 || TouchControls.this.hudSlot == 3) && uptimeMillis - TouchControls.this.refireShotT > 260 && uptimeMillis - TouchControls.this.refirePressT > 260)) {
                        TouchControls.this.mouseUp(1);
                        TouchControls.this.mouseDown(1);
                        TouchControls.this.refirePressT = uptimeMillis;
                    }
                    TouchControls.this.h.postDelayed(this, 60L);
                }
            }
        };
        this.lowCrouchRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1759lambda$new$25$rustalkeranomalyTouchControls();
            }
        };
        this.fireLook = true;
        this.runLockRun = new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1761lambda$new$30$rustalkeranomalyTouchControls();
            }
        };
        this.dragPointer = -1;
        this.pinchPointer = -1;
        this.sheetPointer = -1;
        this.sheetBtns = new ArrayList();
        this.sheetRects = new ArrayList();
        this.sheetDone = new RectF();
        this.sheetAlways = new RectF();
        this.sheetEdge = new RectF();
        this.sheetPath = new Path();
        this.backRect = new RectF();
        this.iconRect = new RectF();
        this.bmp = new Paint(3);
        this.preview = z2;
        this.live = z;
        this.lookSens = f;
        this.scale = f2;
        this.alpha = Math.max(0.1f, Math.min(1.0f, f3));
        paint.setStyle(Paint.Style.STROKE);
        paint2.setTextAlign(Paint.Align.CENTER);
        paint2.setTypeface(Typeface.DEFAULT_BOLD);
        setHapticFeedbackEnabled(true);
        int scheme = i >= 0 ? i : scheme(context);
        this.sch = scheme;
        boolean z3 = scheme != 0;
        this.tac = z3;
        if (scheme == 2) {
            buildAssault();
        } else if (scheme == 3) {
            buildGhost();
        } else if (scheme == 4) {
            buildMarksman();
        } else if (z3) {
            buildTactical();
        } else {
            buildClassic();
        }
        extraBtn("inspect", "ОСМОТР", 2).title = "Осмотр оружия — сталкер осматривает оружие в руках";
        Btn btn = new Btn("fly", "ПОЛЁТ", 0, 2, false, 0.0f, false, 0.1f, 0.045f, true);
        this.flyBtn = btn;
        btn.fxw = MIN_SZ;
        this.flyBtn.title = "Полёт — свободная камера над локацией (только смотреть, герой остаётся на месте)";
        arrayList.add(this.flyBtn);
        addSaw();
        loadFeatures(context);
        String[] strArr = {"knife", "pistol", "rifle", "grenade", "binoc", "bolt"};
        for (int i2 = 0; i2 < T_JOY; i2++) {
            Btn byId2 = byId(strArr[i2]);
            if (byId2 != null) {
                byId2.slot = i2 + 1;
            }
        }
        Btn byId3 = byId("weapons");
        loadIcons();
        if (byId3 != null && byId3.icon == null && (byId = byId("wpn_next")) != null) {
            byId3.icon = byId.icon;
        }
        applyAimSettings();
        this.padHide = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("pad_hide", true);
        this.padJoyHide = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("pad_hide_joy", false);
        this.padForce = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("pad_force", false);
        this.joyStatic = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("joy_static", false);
        boolean z4 = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("third_person", false);
        this.thirdPerson = z4;
        Btn btn2 = this.viewBtn;
        if (btn2 != null) {
            btn2.on = z4;
        }
        this.actionAlways = context.getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_ACTION_ALWAYS, false);
        this.edgeSprintOn = context.getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_EDGE_SPRINT, true);
        this.runLockIconOn = context.getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_RUN_LOCK_ICON, true);
        this.edgeSprintLen = edgeSprintLen(context.getSharedPreferences("launcher_anomaly", 4));
        this.holdRefire = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("hold_refire", true);
        this.leanToggle = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("lean_toggle", false);
        this.aimHold = context.getSharedPreferences("launcher_anomaly", 4).getBoolean("aim_hold", false);
        if (z && (context instanceof Activity) && (stringExtra = ((Activity) context).getIntent().getStringExtra("crash_file")) != null) {
            KeyBinds.init(new File(new File(stringExtra).getParentFile().getParentFile(), "user.ltx"));
        }
        boolean z5 = context.getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_VIBRO, false);
        this.vibro = z5;
        if (z5) {
            this.vibrator = (Vibrator) context.getSystemService("vibrator");
        }
        if (!z) {
            this.uiMode = false;
            this.editing = !z2;
        }
        loadLayout();
        if (z2) {
            previewDemo();
        }
        if (z) {
            this.h.post(this.poll);
        }
        if (z && this.tac) {
            noteActivity();
        }
    }

    private void buildClassic() {
        this.fire = add("fire", "ОГОНЬ", 0, 3, true, 0.2f, true, 0.3f, 0.125f);
        this.aim = add("aim", "ПРИЦЕЛ", 0, 4, true, 0.44f, true, 0.46f, 0.085f);
        add("jump", "ПРЫЖОК", 62, 0, true, 0.1f, true, 0.56f, 0.075f);
        add("crouch", "ПРИСЕСТЬ", 113, 1, true, 0.1f, true, 0.11f, 0.07f);
        add("reload", "ПЕРЕЗАР.", 46, 2, true, 0.42f, true, 0.12f, 0.065f);
        add("use", "ВЗЯТЬ", 34, 2, true, 0.32f, true, 0.66f, 0.065f);
        add("wpn_next", "ПАТРОНЫ", 53, 2, true, 0.56f, true, 0.7f, 0.06f).title = "Смена типа патронов";
        add("grenade", "ГРАНАТА", T_ASSIST, 2, true, 0.66f, true, 0.14f, 0.055f);
        add("bolt", "БОЛТ", T_CONTEXT, 2, true, 0.66f, true, 0.3f, 0.05f);
        add("safemode", "ОПУСТИТЬ", 30, 2, true, 0.54f, true, 0.3f, 0.05f).title = "Опустить или поднять оружие";
        this.sprintBtn = add("sprint", "БЕГ", 52, T_RUN, false, 0.12f, true, 0.62f, 0.065f);
        add("walk", "ТИХО", 59, 1, false, 0.3f, true, 0.7f, 0.055f);
        this.esc = add("menu", "МЕНЮ", 111, T_MENU, false, 0.07f, false, 0.07f, 0.05f);
        Btn add = add("view", "ВИД", 0, T_VIEW, false, 0.59f, false, 0.07f, 0.05f);
        this.viewBtn = add;
        add.title = "Вид от первого или третьего лица";
        zoomButtons(0.62f, 0.4f);
        add("inventory", "РЮКЗАК", 37, 2, false, 0.2f, false, 0.07f, 0.05f);
        add("pda", "КПК", 44, 2, false, 0.33f, false, 0.07f, 0.05f);
        add("torch", "ФОНАРЬ", BLEED_MIN, 0, false, 0.46f, false, 0.07f, 0.05f);
        add("nv", "ПНВ", 42, 2, false, 0.59f, false, 0.07f, 0.05f);
        item(add("medkit", "АПТЕЧКА", 0, T_ITEM, false, 0.72f, false, 0.07f, 0.05f), "medkit,medkit_army,medkit_scientic", "Аптечка (любая)");
        item(add("bandage", "БИНТ", 0, T_ITEM, false, 0.85f, false, 0.07f, 0.05f), "bandage", "Бинт");
        popupBtn(add("heal", "ЛЕЧЕНИЕ", 0, 8, false, 0.12f, false, 0.25f, 0.06f), "Лечение — меню аптечек", "Нечем лечиться", "it_medkit,it_medkit_army,it_medkit_sci,bandage,it_antirad");
        popupBtn(add("food", "ЕДА", 0, 8, false, 0.48f, false, 0.25f, 0.06f), "Еда — меню еды и питья", "Нечего есть", "it_bread,it_kolbasa,it_conserva,it_energy,it_vodka");
        popupBtn(add("weapons", "ОРУЖИЕ", 0, 8, true, 0.74f, true, MIN_SZ, 0.065f), "Оружие — меню слотов", "Слоты пусты", "knife,pistol,rifle,grenade,binoc,bolt,detector");
        add("qsave", "СОХР.", 135, 2, true, 0.07f, false, 0.07f, 0.05f);
        add("lean_l", "Q", 45, 0, true, 0.2f, false, 0.07f, 0.05f);
        add("lean_r", "E", 33, 0, true, 0.33f, false, 0.07f, 0.05f);
        add("detector", "ДЕТЕКТОР", 43, 2, true, 0.46f, false, 0.07f, 0.05f);
        extra("knife", "НОЖ", 8);
        extra("pistol", "ПИСТОЛЕТ", T_RUN);
        extra("rifle", "АВТОМАТ", T_GYRO);
        extra("binoc", "БИНОКЛЬ", T_WHEEL);
        extra("map", "КАРТА", 152);
        extra("quickthrow", "БРОСОК", 150);
        extra("companions", "НАПАРНИКИ", 151);
        extra("dosimeter", "ДОЗИМЕТР", T_VIEW);
        extra("silencer", "ГЛУШИТЕЛЬ", 153);
        extra("unload", "РАЗРЯДИТЬ", 49);
        hidden("freelook", "ОГЛЯДЕТЬСЯ", 138, 0).title = "Осмотреться, не поворачивая тело (держать)";
        modKeys();
        anomalyKeys(true);
        popupBtn(add("funcs", "ФУНКЦИИ", 0, 8, true, 0.59f, false, 0.07f, 0.05f), "Функции «Аномалии»", "", "quickthrow,dosimeter,silencer,unload,mask,hud");
        popupBtn(add("squad", "ОТРЯД", 0, 8, true, 0.72f, false, 0.07f, 0.05f), "Отряд — команды напарникам", "", SQUAD_LIST);
        popupBtn(add("qslots", "СЛОТЫ", 0, 8, true, 0.85f, false, 0.07f, 0.05f), "Быстрые слоты (настраиваются в рюкзаке)", "", QSLOTS_LIST);
        extra("wpn_func", "ПОДСТВОЛ", 50);
        extra("firemode", "РЕЖИМ", T_ITEM);
        extra("drop", "ВЫБРОС.", 35);
        extra("qload", "ЗАГР.", 139);
        extraBtn("gyro", "ГИРО", T_GYRO).title = "Гироскоп — вкл/выкл";
        extraBtn("assist", "ПОМОЩЬ", T_ASSIST).title = "Помощь в наведении — вкл/выкл";
        item(extraBtn("it_medkit", "АПТЕЧКА", T_ITEM), "medkit", "Аптечка");
        item(extraBtn("it_medkit_army", "АРМЕЙСК.", T_ITEM), "medkit_army", "Армейская аптечка");
        item(extraBtn("it_medkit_sci", "НАУЧН.", T_ITEM), "medkit_scientic", "Научная аптечка");
        item(extraBtn("it_antirad", "АНТИРАД", T_ITEM), "antirad", "Антирад");
        item(extraBtn("it_vodka", "ВОДКА", T_ITEM), "vodka", "Водка «Казаки»");
        item(extraBtn("it_energy", "ЭНЕРГЕТ.", T_ITEM), "energy_drink", "Энергетик");
        item(extraBtn("it_bread", "ХЛЕБ", T_ITEM), "bread", "Хлеб");
        item(extraBtn("it_kolbasa", "КОЛБАСА", T_ITEM), "kolbasa", "Колбаса");
        item(extraBtn("it_conserva", "КОНСЕРВЫ", T_ITEM), "conserva", "Консервы");
        popupBtn(extraBtn("belt", "ПОЯС", 8), "Пояс — все предметы", "Рюкзак пуст", "it_medkit,it_medkit_army,it_medkit_sci,bandage,it_antirad,it_bread,it_kolbasa,it_conserva,it_energy,it_vodka");
    }

    private void buildTactical() {
        this.fire = add("fire", "ОГОНЬ", 0, 3, true, 0.21f, true, 0.29f, 0.118f);
        Btn add = add("aim", "ПРИЦЕЛ", 0, 4, true, IDLE_ALPHA, true, MIN_SZ, 0.078f);
        this.aim = add;
        add.title = "Прицел (провести в сторону — выглянуть)";
        add("jump", "ПРЫЖОК", 62, 0, true, 0.095f, true, MIN_SZ, 0.066f);
        add("crouch", "ПРИСЕД", 113, 1, true, 0.085f, true, 0.12f, 0.066f).title = "Присесть (удержание — низко)";
        add("reload", "ПЕРЕЗАРЯДКА", 46, 2, true, 0.44f, true, 0.125f, 0.058f);
        popupBtn(add("weapons", "ОРУЖИЕ", 53, T_WHEEL, true, 0.34f, true, 0.74f, 0.062f), "Оружие (касание — следующее, провести — выбор)", "Слоты пусты", WEAPONS_LIST);
        add("use", "ДЕЙСТВИЕ", 34, T_CONTEXT, true, 0.78f, true, 0.4f, 0.056f).title = "Действие (появляется само)";
        popupBtn(add("items", "ПРЕДМЕТЫ", 0, T_WHEEL, false, 0.115f, true, 0.66f, 0.062f), "Предметы — лечение и еда", "Рюкзак пуст", ITEMS_LIST);
        this.esc = add("menu", "МЕНЮ", 111, T_MENU, false, 0.075f, false, 0.075f, 0.048f);
        Btn add2 = add("view", "ВИД", 0, T_VIEW, false, 0.555f, false, 0.075f, 0.048f);
        this.viewBtn = add2;
        add2.title = "Вид от первого или третьего лица";
        zoomButtons(0.62f, 0.46f);
        popupBtn(add("inventory", "РЮКЗАК", 37, T_WHEEL, false, 0.195f, false, 0.075f, 0.048f), "Рюкзак (касание — инвентарь, провести — КПК, карта…)", "", "pda,map,nv,qsave,qload,companions,dosimeter");
        add("torch", "ФОНАРЬ", BLEED_MIN, 0, false, 0.315f, false, 0.075f, 0.048f);
        add("detector", "ДЕТЕКТОР", 43, 2, false, 0.435f, false, 0.075f, 0.048f);
        add("pda", "КПК", 44, 2, false, 0.675f, false, 0.075f, 0.048f);
        popupBtn(add("funcs", "ФУНКЦИИ", 0, T_WHEEL, true, 0.075f, false, 0.075f, 0.048f), "Функции «Аномалии»", "", FUNCS_LIST);
        popupBtn(add("squad", "ОТРЯД", 0, T_WHEEL, true, 0.195f, false, 0.075f, 0.048f), "Отряд — команды напарникам", "", SQUAD_LIST);
        addTacHidden();
    }

    private Btn topBtn(String str, String str2, int i, int i2, int i3, int i4) {
        Btn add = add(str, str2, i, i2, false, 0.0f, false, 0.0667f, 0.037f);
        add.fxw = ((i3 - ((i4 - 1) / 2.0f)) * 0.0417f) + MIN_SZ;
        return add;
    }

    private void topRow() {
        this.esc = topBtn("menu", "МЕНЮ", 111, T_MENU, 0, T_RUN);
        popupBtn(topBtn("inventory", "РЮКЗАК", 37, T_WHEEL, 1, T_RUN), "Рюкзак (касание — инвентарь, провести — КПК, карта…)", "", GEAR_LIST);
        topBtn("pda", "КПК", 44, 2, 2, T_RUN);
        topBtn("torch", "ФОНАРЬ", BLEED_MIN, 0, 3, T_RUN);
        topBtn("nv", "ПНВ", 42, 2, 4, T_RUN).title = "Ночное видение";
        topBtn("detector", "ДЕТЕКТОР", 43, 2, T_MENU, T_RUN);
        topBtn("dosimeter", "ДОЗИМЕТР", T_VIEW, 2, T_JOY, T_RUN);
        topBtn("mask", "ПРОТЕРЕТЬ", 48, 2, T_ITEM, T_RUN).title = "Протереть стекло противогаза";
        popupBtn(topBtn("squad", "ОТРЯД", 0, T_WHEEL, 8, T_RUN), "Отряд — команды напарникам", "", SQUAD_LIST);
    }

    private Btn qslotBtn(int i, boolean z, float f, boolean z2, float f2, float f3) {
        Btn add = add("qslot" + i, "СЛОТ " + i, i + 130, 2, z, f, z2, f2, f3);
        add.title = "Быстрый слот " + i + " (что в нём — выбирается в рюкзаке)";
        add.pill = true;
        return add;
    }

    private Btn chip(String str, String str2, int i, boolean z, float f, boolean z2, float f2, float f3) {
        Btn add = add(str, str2, i, 2, z, f, z2, f2, f3);
        add.pill = true;
        return add;
    }

    private Btn card(String str, String str2, int i, float f, float f2) {
        Btn add = add(str, str2, 0, T_CARD, true, f, false, f2, 0.0426f);
        add.slot = i;
        add.pill = true;
        return add;
    }

    private Btn quick(String str, String str2, int i, int i2, boolean z, float f, boolean z2, float f2) {
        Btn add = add(str, str2, i2, T_QUICK, z, f, z2, f2, 0.059f);
        add.qslot = i;
        return add;
    }

    private void buildAssault() {
        this.fire = add("fire", "ОГОНЬ", 0, 3, true, 0.226f, true, 0.274f, 0.118f);
        add("fire_l", "ОГОНЬ", 0, 3, false, 0.1185f, false, 0.1185f, 0.078f).title = "Огонь — под левым указательным";
        add("crouch", "ПРИСЕД", 113, 1, false, 0.289f, false, 0.1185f, 0.059f).title = "Присесть (удержание — низко)";
        Btn add = add("aim", "ПРИЦЕЛ", 0, 4, true, 0.1185f, false, 0.1185f, 0.078f);
        this.aim = add;
        add.title = "Прицел — под правым указательным (провести в сторону — выглянуть)";
        add("jump", "ПРЫЖОК", 62, 0, true, 0.289f, false, 0.1185f, 0.059f);
        card("card_main", "ОСНОВНОЙ", 3, 0.2f, 0.369f).title = "Основной ствол: касание — достать, ещё раз — перезарядка";
        card("card_side", "ЗАПАСНОЙ", 2, 0.2f, 0.459f).title = "Запасной ствол: касание — достать, ещё раз — перезарядка";
        chip("silencer", "ГЛУШИТЕЛЬ", 153, true, 0.326f, false, 0.531f, 0.037f).title = "Снять или надеть глушитель";
        chip("unload", "РАЗРЯДИТЬ", 49, true, 0.241f, false, 0.531f, 0.037f).title = "Разрядить всё оружие";
        quick("q_grenade", "ГРАНАТА", 4, 150, true, MIN_SZ, true, 0.352f).title = "Граната: быстрый бросок «Аномалии», ствол остаётся в руках";
        quick("q_knife", "НОЖ", 1, 8, true, 0.507f, true, 0.148f).title = "Нож: удар одним касанием, ствол вернётся в руки";
        add("safemode", "ОПУСТИТЬ", 30, 2, true, 0.641f, true, 0.252f, 0.052f).title = "Опустить или поднять оружие";
        add("use", "ДЕЙСТВИЕ", 34, T_CONTEXT, true, 0.774f, true, 0.402f, 0.05f).title = "Действие (появляется само)";
        for (int i = 1; i <= 4; i++) {
            qslotBtn(i, false, ((i - 1) * 0.1074f) + 0.0907f, false, 0.357f, 0.046f);
        }
        popupBtn(hidden("items", "ПРЕДМЕТЫ", 0, T_WHEEL), "Предметы — лечение и еда", "Рюкзак пуст", ITEMS_LIST);
        topRow();
        popupBtn(hidden("weapons", "ОРУЖИЕ", 53, T_WHEEL), "Оружие (касание — следующее, провести — выбор)", "Слоты пусты", WEAPONS_LIST);
        zoomButtons(0.62f, 0.46f);
        addTacHidden();
    }

    private void buildGhost() {
        this.fire = add("fire", "ОГОНЬ", 0, 3, true, 0.222f, true, 0.267f, 0.107f);
        Btn add = add("aim", "ПРИЦЕЛ", 0, 4, true, 0.428f, true, 0.461f, 0.065f);
        this.aim = add;
        add.title = "Прицел (провести вверх-вниз — кратность)";
        add("stance", "СТОЙКА", 113, T_STANCE, true, 0.0944f, true, 0.546f, 0.057f).title = "Стойка: касание — присесть, вверх — прыжок, вниз — низко";
        add("reload", "ПЕРЕЗАРЯДКА", 46, 2, true, 0.4296f, true, 0.159f, 0.056f).title = "Перезарядка (приходит, когда магазин неполный)";
        popupBtn(add("items", "ПРЕДМЕТЫ", 0, T_WHEEL, false, 0.189f, false, 0.422f, 0.059f), "Лечение (приходит, когда ранен)", "Рюкзак пуст", ITEMS_LIST);
        quick("q_bolt", "БОЛТ", T_JOY, T_CONTEXT, false, 0.615f, false, 0.422f).title = "Болт (приходит у аномалии)";
        item(add("ctx_food", "ЕДА", 0, T_ITEM, false, 0.189f, false, 0.211f, 0.052f), FOOD_ITEMS, "Еда (приходит, когда голоден)");
        item(add("ctx_energy", "ЭНЕРГЕТИК", 0, T_ITEM, false, 0.189f, false, 0.211f, 0.052f), "energy_drink", "Энергетик (приходит, когда выдохся)");
        add("use", "ДЕЙСТВИЕ", 34, T_CONTEXT, true, 0.815f, true, 0.407f, 0.05f).title = "Действие (появляется само)";
        popupBtn(add("weapons", "ОРУЖИЕ", 53, T_WHEEL, true, 0.64f, true, 0.055f, 0.035f), "Оружие (подпись внизу: касание — следующее, провести — выбор)", "Слоты пусты", WEAPONS_LIST).pill = true;
        this.esc = add("menu", "МЕНЮ", 111, T_MENU, true, 0.074f, false, 0.0667f, 0.033f);
        hidden("inventory", "РЮКЗАК", 37, 2);
        hidden("torch", "ФОНАРЬ", BLEED_MIN, 0);
        hidden("detector", "ДЕТЕКТОР", 43, 2);
        zoomButtons(0.62f, 0.46f);
        addTacHidden();
    }

    private void buildMarksman() {
        this.fire = add("fire", "ОГОНЬ", 0, 3, true, 0.226f, true, 0.274f, 0.111f);
        Btn add = add("aim", "ПРИЦЕЛ", 0, 4, true, 0.448f, true, 0.422f, 0.07f);
        this.aim = add;
        add.title = "Прицел (провести вверх-вниз по шкале — кратность, в сторону — выглянуть)";
        add("binoc", "БИНОКЛЬ", T_WHEEL, 2, true, 0.259f, true, 0.57f, 0.048f);
        add("jump", "ПРЫЖОК", 62, 0, true, 0.0926f, false, 0.296f, 0.05f);
        add("crouch", "ПРИСЕД", 113, 1, true, 0.0926f, false, 0.426f, 0.05f).title = "Присесть (удержание — низко)";
        add("reload", "ПЕРЕЗАРЯДКА", 46, 2, true, MIN_SZ, true, 0.185f, 0.05f);
        add("safemode", "ОПУСТИТЬ", 30, 2, true, 0.622f, true, 0.178f, 0.044f).title = "Опустить или поднять оружие";
        add("firemode", "РЕЖИМ", T_ITEM, 2, true, 0.317f, true, 0.469f, 0.035f).title = "Режим огня";
        add("silencer", "ГЛУШИТЕЛЬ", 153, 2, true, 0.235f, true, 0.469f, 0.035f).title = "Снять или надеть глушитель";
        add("unload", "РАЗРЯДИТЬ", 49, 2, true, 0.154f, true, 0.469f, 0.035f).title = "Разрядить всё оружие";
        popupBtn(add("qslots", "СЛОТЫ", 0, T_WHEEL, false, 0.1185f, false, 0.378f, 0.052f), "Быстрые слоты (настраиваются в рюкзаке)", "", QSLOTS_LIST);
        popupBtn(add("items", "ПРЕДМЕТЫ", 0, T_WHEEL, false, 0.1185f, false, 0.504f, 0.052f), "Предметы — лечение и еда", "Рюкзак пуст", ITEMS_LIST);
        add("use", "ДЕЙСТВИЕ", 34, T_CONTEXT, true, 0.815f, true, 0.339f, 0.05f).title = "Действие (появляется само)";
        Btn add2 = add("freelook", "ОГЛЯДЕТЬСЯ", 138, 0, true, 1.02f, true, 0.055f, 0.032f);
        add2.title = "Осмотреться, не поворачивая ствол (держать)";
        add2.pill = true;
        popupBtn(add("weapons", "ОРУЖИЕ", 53, T_WHEEL, true, 0.64f, true, 0.055f, 0.035f), "Оружие (подпись внизу: касание — следующее, провести — выбор)", "Слоты пусты", WEAPONS_LIST).pill = true;
        topRow();
        addTacHidden();
    }

    private void addTacHidden() {
        this.sprintBtn = hidden("sprint", "БЕГ", 52, T_RUN);
        hidden("wpn_next", "ПАТРОНЫ", 53, 2).title = "Смена типа патронов";
        hidden("walk", "ТИХО", 59, 1).title = "Тихий шаг (или лёгкое отклонение джойстика)";
        hidden("knife", "НОЖ", 8, 2);
        hidden("pistol", "ПИСТОЛЕТ", T_RUN, 2);
        hidden("rifle", "АВТОМАТ", T_GYRO, 2);
        hidden("grenade", "ГРАНАТА", T_ASSIST, 2);
        hidden("binoc", "БИНОКЛЬ", T_WHEEL, 2);
        hidden("bolt", "БОЛТ", T_CONTEXT, 2);
        hidden("wpn_func", "ПОДСТВОЛ", 50, 2);
        hidden("firemode", "РЕЖИМ", T_ITEM, 2).title = "Режим огня";
        hidden("pda", "КПК", 44, 2);
        hidden("map", "КАРТА", 152, 2);
        hidden("safemode", "ОПУСТИТЬ", 30, 2).title = "Опустить или поднять оружие";
        hidden("quickthrow", "БРОСОК", 150, 2).title = "Быстрый бросок гранаты";
        hidden("companions", "НАПАРНИКИ", 151, 2).title = "Команды напарникам";
        hidden("dosimeter", "ДОЗИМЕТР", T_VIEW, 2);
        hidden("silencer", "ГЛУШИТЕЛЬ", 153, 2).title = "Снять или надеть глушитель";
        hidden("unload", "РАЗРЯДИТЬ", 49, 2).title = "Разрядить всё оружие";
        hidden("nv", "ПНВ", 42, 2).title = "Ночное видение";
        hidden("qsave", "СОХРАНИТЬ", 135, 2).title = "Быстрое сохранение";
        hidden("qload", "ЗАГРУЗИТЬ", 139, 2).title = "Быстрая загрузка";
        hidden("drag", "ТАЩИТЬ", 34, 2).title = "Тащить тело (навести на тело; ещё раз — отпустить)";
        hidden("fire_ads", "ПРИЦЕЛ+ОГОНЬ", 0, 3).title = "Прицел и огонь одним касанием: держите — стреляет в прицел, отпустили — прицел опускается";
        modKeys();
        hidden("drop", "ВЫБРОСИТЬ", 35, 2).title = "Выбросить оружие";
        hidden("lean_l", "ВЛЕВО", 45, 0).title = "Выглянуть влево";
        hidden("lean_r", "ВПРАВО", 33, 0).title = "Выглянуть вправо";
        hidden("freelook", "ОГЛЯДЕТЬСЯ", 138, 0).title = "Осмотреться, не поворачивая тело (держать)";
        anomalyKeys(false);
        popupBtn(hidden("funcs", "ФУНКЦИИ", 0, T_WHEEL), "Функции «Аномалии»", "", FUNCS_LIST);
        popupBtn(hidden("squad", "ОТРЯД", 0, T_WHEEL), "Отряд — команды напарникам", "", SQUAD_LIST);
        popupBtn(hidden("qslots", "СЛОТЫ", 0, T_WHEEL), "Быстрые слоты (настраиваются в рюкзаке)", "", QSLOTS_LIST);
        extraBtn("gyro", "ГИРО", T_GYRO).title = "Гироскоп — вкл/выкл";
        extraBtn("assist", "ПОМОЩЬ", T_ASSIST).title = "Помощь в наведении — вкл/выкл";
        item(extraBtn("medkit", "АПТЕЧКА", T_ITEM), "medkit,medkit_army,medkit_scientic", "Аптечка (любая)");
        item(extraBtn("it_medkit", "АПТЕЧКА", T_ITEM), "medkit", "Аптечка");
        item(extraBtn("it_medkit_army", "АРМЕЙСКАЯ", T_ITEM), "medkit_army", "Армейская аптечка");
        item(extraBtn("it_medkit_sci", "НАУЧНАЯ", T_ITEM), "medkit_scientic", "Научная аптечка");
        item(extraBtn("bandage", "БИНТ", T_ITEM), "bandage", "Бинт");
        item(extraBtn("it_antirad", "АНТИРАД", T_ITEM), "antirad", "Антирад");
        item(extraBtn("it_vodka", "ВОДКА", T_ITEM), "vodka", "Водка «Казаки»");
        item(extraBtn("it_energy", "ЭНЕРГЕТИК", T_ITEM), "energy_drink", "Энергетик");
        item(extraBtn("it_bread", "ХЛЕБ", T_ITEM), "bread", "Хлеб");
        item(extraBtn("it_kolbasa", "КОЛБАСА", T_ITEM), "kolbasa", "Колбаса");
        item(extraBtn("it_conserva", "КОНСЕРВЫ", T_ITEM), "conserva", "Консервы");
    }

    private void loadFeatures(Context context) {
        this.fTarget = feature(context, F_TARGET);
        this.fReturn = feature(context, F_RETURN);
        this.fCard = feature(context, F_CARD);
        this.fTilt = feature(context, F_TILT);
        this.fFade = feature(context, F_FADE);
        this.fCurtain = feature(context, F_CURTAIN);
        this.fRelease = feature(context, F_RELEASE);
        this.fRange = feature(context, F_RANGE);
        this.fWalk = feature(context, F_WALK);
        this.fGyro = feature(context, F_GYRO);
    }

    void reloadSettings() {
        loadFeatures(getContext());
        SharedPreferences sharedPreferences = getContext().getSharedPreferences("launcher_anomaly", 4);
        this.joyStatic = sharedPreferences.getBoolean("joy_static", false);
        this.actionAlways = sharedPreferences.getBoolean(PREF_ACTION_ALWAYS, false);
        this.edgeSprintOn = sharedPreferences.getBoolean(PREF_EDGE_SPRINT, true);
        this.runLockIconOn = sharedPreferences.getBoolean(PREF_RUN_LOCK_ICON, true);
        this.edgeSprintLen = edgeSprintLen(sharedPreferences);
        this.holdRefire = sharedPreferences.getBoolean("hold_refire", true);
        this.leanToggle = sharedPreferences.getBoolean("lean_toggle", false);
        this.aimHold = sharedPreferences.getBoolean("aim_hold", false);
        boolean z = sharedPreferences.getBoolean(PREF_VIBRO, false);
        this.vibro = z;
        if (z && this.vibrator == null) {
            this.vibrator = (Vibrator) getContext().getSystemService("vibrator");
        }
        applyAimSettings();
        updateTiltSensor();
        invalidate();
    }

    private Btn hidden(String str, String str2, int i, int i2) {
        Btn byId = byId(str);
        if (byId != null) {
            return byId;
        }
        Btn extraBtn = extraBtn(str, str2, i2);
        Btn btn = new Btn(str, str2, i, i2, false, 0.0f, false, 0.58f, 0.045f, false);
        btn.fxw = extraBtn.fxw;
        this.buttons.set(r14.size() - 1, btn);
        return btn;
    }

    private void addSaw() {
        int i = this.sch;
        Btn add = add("cs_fuel", "ТОПЛИВО", 46, T_FUEL, true, 0.226f, true, 0.09f, i == 0 ? 0.031f : i == 3 ? 0.022f : i == 4 ? 0.025f : 0.027f);
        this.fuelBtn = add;
        add.title = "Шкала топлива бензопилы (видна, пока пила в руках; касание — заправка)";
        this.fuelBtn.pill = true;
    }

    private float fuelAspect() {
        int i = this.sch;
        if (i == 0) {
            return 4.8f;
        }
        return i == 3 ? 4.6f : 4.2f;
    }

    private static boolean sawName(String str) {
        if (str == null || str.isEmpty()) {
            return false;
        }
        String lowerCase = str.toLowerCase(new Locale("ru"));
        return lowerCase.contains("бензопил") || lowerCase.contains("chainsaw");
    }

    private boolean slotIsSaw(int i) {
        if (i <= 0 || i >= 31) {
            return false;
        }
        return ((1 << i) & this.sawSlotMask) != 0;
    }

    private Bitmap resBitmap(String str) {
        int identifier = getResources().getIdentifier("anomaly__" + str, "drawable", "ru.stalker.soc");
        if (identifier == 0) {
            return null;
        }
        try {
            return BitmapFactory.decodeResource(getResources(), identifier);
        } catch (Throwable unused) {
            return null;
        }
    }

    private void loadSawArt() {
        if (this.sawArtLoaded) {
            return;
        }
        this.sawArtLoaded = true;
        if (this.tac) {
            this.sawGlSlash = glyph("tac_cs_slash");
            this.sawGlThrust = glyph("tac_cs_thrust");
            this.sawGlRefuel = glyph("tac_cs_refuel");
            this.sawGlSaw = glyph("tac_cs_saw");
            return;
        }
        this.sawIcSlash = resBitmap("btn_cs_slash");
        this.sawIcThrust = resBitmap("btn_cs_thrust");
        this.sawIcRefuel = resBitmap("btn_cs_refuel");
        this.sawIcSaw = resBitmap("btn_cs_saw");
        this.sawPlate = resBitmap("cs_fuel_plate");
        this.sawGlRefuel = glyph("tac_cs_refuel");
    }

    private void applySawLook() {
        Drawable drawable;
        Bitmap bitmap;
        String str;
        if (this.saw || this.sawSlotMask != 0) {
            loadSawArt();
        }
        for (Btn btn : this.buttons) {
            String baseId = baseId(btn);
            if (this.saw && btn.type == 3) {
                drawable = this.sawGlSlash;
                bitmap = this.sawIcSlash;
                str = "РАЗРЕЗ";
            } else if (this.saw && btn.type == 4) {
                drawable = this.sawGlThrust;
                bitmap = this.sawIcThrust;
                str = "ВЫПАД";
            } else if (this.saw && "reload".equals(baseId)) {
                drawable = this.sawGlRefuel;
                bitmap = this.sawIcRefuel;
                str = "ЗАПРАВКА";
            } else if (btn.slot < 2 || btn.slot > 3 || !slotIsSaw(btn.slot)) {
                drawable = null;
                bitmap = null;
                str = null;
            } else {
                drawable = this.sawGlSaw;
                bitmap = this.sawIcSaw;
                str = null;
            }
            if (drawable != null || bitmap != null) {
                if (!btn.sawLook) {
                    btn.glyph0 = btn.glyph;
                    btn.icon0 = btn.icon;
                    btn.label0 = btn.label;
                    btn.sawLook = true;
                }
                if (drawable != null) {
                    btn.glyph = drawable;
                }
                if (bitmap != null) {
                    btn.icon = bitmap;
                }
                if (str != null) {
                    btn.label = str;
                }
            } else if (btn.sawLook) {
                btn.glyph = btn.glyph0;
                btn.icon = btn.icon0;
                btn.label = btn.label0;
                btn.sawLook = false;
            }
        }
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean updateSaw() {
        int i;
        boolean z = this.live && !this.editing && (i = this.hudSlot) > 0 && slotIsSaw(i) && this.hudMag > 0;
        if (z == this.saw) {
            return false;
        }
        this.saw = z;
        boolean z2 = false;
        for (Btn btn : this.buttons) {
            if (btn.type == 4 && btn.on) {
                btn.on = false;
                z2 = true;
            }
        }
        if (z2) {
            mouseUp(2);
        }
        applySawLook();
        if (this.saw) {
            performHapticFeedback(4);
            SharedPreferences sharedPreferences = getContext().getSharedPreferences("launcher_anomaly", 4);
            if (!sharedPreferences.getBoolean("saw_hint", false)) {
                sharedPreferences.edit().putBoolean("saw_hint", true).apply();
                Lang.toast(getContext(), "Бензопила: огонь — разрез сверху, прицел — выпад (касание — пилит, пока не коснётесь снова; держать — пилит, пока держите). Шкала — топливо, касание по ней — заправка.", 1).show();
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int fuelPct() {
        int i;
        if (this.editing || this.preview || !this.saw) {
            return 64;
        }
        if (this.hudMag <= 0 || (i = this.hudAmmo) < 0) {
            return 0;
        }
        return Math.round((Math.min(i, r0) * 100.0f) / this.hudMag);
    }

    private boolean reloadUseless(Btn btn) {
        if (!this.editing && "reload".equals(baseId(btn))) {
            int i = this.hudMag;
            if (i > 0 && this.hudAmmo >= i) {
                return true;
            }
            if (this.saw && this.sawCans == 0) {
                return true;
            }
        }
        return false;
    }

    private void autoPlaceFuel(Btn btn) {
        TouchControls touchControls = this;
        int width = touchControls.getWidth();
        int height = touchControls.getHeight();
        Btn btn2 = touchControls.fire;
        if (btn2 == null || width == 0) {
            return;
        }
        float f = btn2.r * 1.3f;
        float f2 = touchControls.unit * 0.012f;
        float f3 = btn.pillW;
        float f4 = btn.r;
        float[] fArr = {touchControls.fire.x, touchControls.fire.y + f + f2 + f4};
        float[] fArr2 = {touchControls.fire.x, ((touchControls.fire.y - f) - f2) - f4};
        float[] fArr3 = {((touchControls.fire.x - f) - f2) - f3, touchControls.fire.y};
        float[] fArr4 = {touchControls.fire.x + f + f2 + f3, touchControls.fire.y};
        float f5 = width;
        float f6 = f5 / 2.0f;
        float f7 = touchControls.unit;
        float[][] fArr5 = {fArr, fArr2, fArr3, fArr4, new float[]{f6, 0.075f * f7}, new float[]{f6, 0.17f * f7}, new float[]{f6, f7 * 0.26f}};
        int i = 0;
        while (i < T_ITEM) {
            float[] fArr6 = fArr5[i];
            float max = Math.max(f3, Math.min(f5 - f3, fArr6[0]));
            float max2 = Math.max(f4, Math.min(height - f4, fArr6[1]));
            if (touchControls.fuelFree(btn, max, max2, f3, f4)) {
                btn.x = max;
                btn.y = max2;
                return;
            } else {
                i++;
                touchControls = this;
            }
        }
        btn.x = Math.max(f3, Math.min(f5 - f3, fArr5[4][0]));
        btn.y = fArr5[4][1];
    }

    private boolean fuelFree(Btn btn, float f, float f2, float f3, float f4) {
        float f5 = this.unit * 0.008f;
        for (Btn btn2 : this.buttons) {
            if (btn2 != btn && btn2.visible && btn2.type != T_ZOOM && btn2.type != T_CONTEXT) {
                float f6 = btn2.r + f5;
                if (btn2.pill) {
                    if (Math.abs(btn2.x - f) < Math.max(btn2.pillW, btn2.r) + f5 + f3 && Math.abs(btn2.y - f2) < f6 + f4) {
                        return false;
                    }
                } else {
                    if (Math.hypot(btn2.x - Math.max(f - f3, Math.min(f + f3, btn2.x)), btn2.y - Math.max(f2 - f4, Math.min(f2 + f4, btn2.y))) < f6) {
                        return false;
                    }
                }
            }
        }
        return true;
    }

    private void drawFuel(Canvas canvas, Btn btn, int i) {
        float f;
        TouchControls touchControls = this;
        Btn btn2 = btn;
        int round = Math.round(i * (touchControls.editing ? Math.max(IDLE_ALPHA, btn2.op) : btn2.op));
        float f2 = touchControls.sheetDrawing ? btn2.r * 0.42f : btn2.r;
        float fuelAspect = touchControls.fuelAspect() * f2;
        if (!touchControls.sheetDrawing) {
            btn2.pillW = fuelAspect;
        }
        int fuelPct = touchControls.fuelPct();
        int i2 = (touchControls.editing || touchControls.preview) ? 2 : touchControls.sawCans;
        boolean z = btn2.pointer != -1;
        boolean z2 = !touchControls.editing && fuelPct <= 20;
        boolean z3 = z2 && (SystemClock.uptimeMillis() / 420) % 2 == 0;
        float f3 = fuelPct / 100.0f;
        float f4 = btn2.x - fuelAspect;
        float f5 = btn2.y - f2;
        float f6 = btn2.x + fuelAspect;
        float f7 = btn2.y + f2;
        int i3 = touchControls.sch;
        if (i3 != 0) {
            if (i3 == 2) {
                f = f7;
                touchControls.drawFuelAssault(canvas, btn2, round, f4, f5, f6, f, f3, fuelPct, i2, z2, z3, z);
            } else if (i3 == 3) {
                f = f7;
                touchControls.drawFuelGhost(canvas, btn2, round, f4, f5, f6, f, f3, fuelPct, i2, z2, z3, z);
            } else if (i3 == 4) {
                f = f7;
                touchControls.drawFuelMarksman(canvas, btn2, round, f4, f5, f6, f, f3, fuelPct, i2, z2, z3, z);
            } else {
                f = f7;
                touchControls.drawFuelTac(canvas, btn2, round, f4, f5, f6, f, f3, fuelPct, i2, z2, z3, z);
            }
            touchControls = this;
            btn2 = btn;
        } else {
            f = f7;
            touchControls.drawFuelClassic(canvas, btn2, round, f4, f5, f6, f, f3, fuelPct, i2, z2, z3, z);
        }
        if (touchControls.sheetDrawing || !touchControls.editing) {
            return;
        }
        touchControls.txt.setColor(CREAM);
        touchControls.txt.setAlpha(Math.min(255, round + 80));
        touchControls.txt.setTextSize(Math.max(touchControls.unit * 0.017f, f2 * RING_INNER));
        canvas.drawText(Lang.t(btn2.label), btn2.x, (touchControls.txt.getTextSize() * 1.25f) + f, touchControls.txt);
    }

    private void drawFuelClassic(Canvas canvas, Btn btn, int i, float f, float f2, float f3, float f4, float f5, int i2, int i3, boolean z, boolean z2, boolean z3) {
        float f6;
        float f7;
        float f8 = f3 - f;
        float f9 = f4 - f2;
        if (this.sawPlate != null) {
            this.bmp.setAlpha(Math.min(255, z3 ? 255 : i + 60));
            this.iconRect.set(f, f2, f3, f4);
            canvas.drawBitmap(this.sawPlate, (Rect) null, this.iconRect, this.bmp);
        } else {
            this.fill.setColor(-14670824);
            this.fill.setAlpha(i);
            float f10 = f9 * 0.2f;
            canvas.drawRoundRect(f, f2, f3, f4, f10, f10, this.fill);
        }
        float f11 = f8 * 0.05f;
        float f12 = f + f11;
        float f13 = f3 - f11;
        float f14 = 0.31f * f9;
        float f15 = f2 + f14;
        float f16 = f4 - f14;
        float f17 = f13 - f12;
        float f18 = f12 + (f17 * f5);
        if (f18 > f12 + 1.0f) {
            this.fill.setShader(new LinearGradient(0.0f, f15, 0.0f, f16, z ? -2072518 : -999360, z ? -7722476 : -6661616, Shader.TileMode.CLAMP));
            this.fill.setAlpha(z2 ? 110 : Math.min(255, i + 70));
            float f19 = f16 - f15;
            float f20 = f19 * 0.3f;
            f7 = 0.2f;
            canvas.drawRoundRect(f12, f15, f18, f16, f20, f20, this.fill);
            f6 = f12;
            this.fill.setShader(null);
            this.stroke.setStrokeWidth(Math.max(1.0f, 0.025f * f9));
            this.stroke.setColor(-15068150);
            this.stroke.setAlpha(120);
            for (int i4 = 1; i4 < T_GYRO; i4++) {
                float f21 = f6 + ((i4 * f17) / 10.0f);
                if (f21 < f18) {
                    float f22 = 0.18f * f19;
                    canvas.drawLine(f21, f15 + f22, f21, f16 - f22, this.stroke);
                }
            }
        } else {
            f6 = f12;
            f7 = 0.2f;
        }
        this.txt.setTextSize((f16 - f15) * 0.95f);
        this.txt.setColor(-725800);
        this.txt.setAlpha(Math.min(255, i + 100));
        Paint paint = this.txt;
        paint.setShadowLayer(paint.getTextSize() * 0.25f, 0.0f, 0.0f, -16777216);
        canvas.drawText(Lang.t(i2 + "%"), (f6 + f13) / 2.0f, ((f15 + f16) / 2.0f) + (this.txt.getTextSize() * 0.36f), this.txt);
        this.txt.clearShadowLayer();
        if (i3 >= 0) {
            float f23 = f9 * 0.36f;
            float f24 = f3 - (f23 * f7);
            float f25 = f2 + (0.25f * f23);
            this.fill.setColor(i3 == 0 ? -10855856 : ACC);
            this.fill.setAlpha(Math.min(255, i + 80));
            canvas.drawCircle(f24, f25, f23, this.fill);
            this.txt.setColor(-15395313);
            this.txt.setAlpha(255);
            this.txt.setTextSize(f23 * 1.2f);
            canvas.drawText(Lang.t(i3 > 99 ? "99" : String.valueOf(i3)), f24, f25 + (this.txt.getTextSize() * 0.36f), this.txt);
        }
        if (z3) {
            this.stroke.setColor(ACC);
            this.stroke.setAlpha(255);
            this.stroke.setStrokeWidth(this.unit * 0.006f);
            float f26 = f9 * f7;
            canvas.drawRoundRect(f, f2, f3, f4, f26, f26, this.stroke);
            this.stroke.setStrokeWidth(this.unit * 0.004f);
        }
    }

    private void drawFuelTac(Canvas canvas, Btn btn, int i, float f, float f2, float f3, float f4, float f5, int i2, int i3, boolean z, boolean z2, boolean z3) {
        Canvas canvas2;
        float f6 = (f4 - f2) / 2.0f;
        float max = Math.max(this.unit * 0.003f, 0.08f * f6);
        this.fill.setColor(z3 ? 3813138 : INK);
        this.fill.setAlpha(z3 ? Math.min(255, i + 50) : Math.round(i * RING_INNER));
        canvas.drawRoundRect(f, f2, f3, f4, f6, f6, this.fill);
        this.stroke.setStrokeWidth(max);
        Paint paint = this.stroke;
        int i4 = ACC;
        paint.setColor(z3 ? ACC : CREAM);
        this.stroke.setAlpha(z3 ? 255 : Math.round(i * 0.78f));
        float f7 = max / 2.0f;
        canvas.drawRoundRect(f + f7, f2 + f7, f3 - f7, f4 - f7, f6, f6, this.stroke);
        float f8 = f + (f6 * 1.05f);
        float f9 = f6 * 0.62f;
        drawGlyph(canvas, this.sawGlRefuel, f8, btn.y, f9, f9, i3 == 0 ? -7697798 : CREAM, Math.min(255, i + 60));
        if (i3 >= 0) {
            this.txt.setTextSize(f9);
            this.txt.setColor(i3 == 0 ? -7697798 : ACC);
            this.txt.setAlpha(Math.min(255, i + 90));
            float f10 = f6 * 0.72f;
            canvas.drawText(Lang.t(String.valueOf(Math.min(99, i3))), f8 + f10, btn.y + f10, this.txt);
        }
        float f11 = f + (f6 * 2.2f);
        float f12 = f3 - (f6 * 2.6f);
        float f13 = f6 * 0.34f;
        this.fill.setColor(CREAM);
        this.fill.setAlpha(Math.round(i * 0.22f));
        canvas.drawRoundRect(f11, btn.y - f13, f12, btn.y + f13, f13, f13, this.fill);
        if (f5 > 0.0f) {
            Paint paint2 = this.fill;
            if (z) {
                i4 = -2072518;
            }
            paint2.setColor(i4);
            this.fill.setAlpha(z2 ? 90 : Math.min(255, i + 70));
            canvas.drawRoundRect(f11, btn.y - f13, f11 + Math.max(f13 * 2.0f, (f12 - f11) * f5), btn.y + f13, f13, f13, this.fill);
            canvas2 = canvas;
        } else {
            canvas2 = canvas;
        }
        this.txt.setTextSize(f6 * 0.9f);
        this.txt.setColor(z ? -2072518 : CREAM);
        this.txt.setAlpha(Math.min(255, i + 90));
        Paint.Align textAlign = this.txt.getTextAlign();
        this.txt.setTextAlign(Paint.Align.RIGHT);
        canvas2.drawText(Lang.t(i2 + "%"), f3 - (f6 * 0.55f), btn.y + (this.txt.getTextSize() * 0.36f), this.txt);
        this.txt.setTextAlign(textAlign);
    }

    private void drawFuelAssault(Canvas canvas, Btn btn, int i, float f, float f2, float f3, float f4, float f5, int i2, int i3, boolean z, boolean z2, boolean z3) {
        TouchControls touchControls;
        Canvas canvas2;
        float f6 = (f4 - f2) / 2.0f;
        float f7 = f6 * 0.55f;
        float max = Math.max(1.5f, 0.08f * f6);
        cutPath(f, f2, f3, f4, f7);
        this.fill.setColor(z3 ? AS_RED : AS_EDGE);
        float f8 = i;
        this.fill.setAlpha(Math.round((z3 ? 0.95f : 0.55f) * f8));
        canvas.drawPath(this.octP, this.fill);
        cutPath(f + max, f2 + max, f3 - max, f4 - max, f7 - (max * MIN_SZ));
        this.fill.setColor(z3 ? -14012877 : AS_FILL);
        this.fill.setAlpha(Math.round(0.66f * f8));
        canvas.drawPath(this.octP, this.fill);
        float f9 = f + (1.1f * f6);
        Drawable drawable = this.sawGlRefuel;
        float f10 = btn.y;
        float f11 = f6 * RING_INNER;
        int i4 = AS_TXT;
        drawGlyph(canvas, drawable, f9, f10, f11, f11, i3 == 0 ? -7696234 : AS_TXT, Math.min(255, i + 60));
        if (i3 >= 0) {
            touchControls = this;
            canvas2 = canvas;
            touchControls.smallText(canvas2, String.valueOf(Math.min(99, i3)), f9 + (0.62f * f6), btn.y + (0.7f * f6), f11, i3 == 0 ? -7696234 : AS_RED_I, i + 90, COND, Paint.Align.LEFT);
        } else {
            touchControls = this;
            canvas2 = canvas;
        }
        float f12 = f + (2.25f * f6);
        float f13 = 0.42f * f6;
        float f14 = ((f3 - (MAX_SZ * f6)) - f12) / 10.0f;
        float f15 = IDLE_ALPHA * f13;
        int round = Math.round(10.0f * f5);
        if (f5 > 0.0f && round == 0) {
            round = 1;
        }
        int i5 = 0;
        while (i5 < T_GYRO) {
            float f16 = (i5 * f14) + f12;
            float f17 = f16 + (0.74f * f14);
            touchControls.octP.reset();
            float f18 = f12;
            touchControls.octP.moveTo(f16 + f15, btn.y - f13);
            touchControls.octP.lineTo(f17 + f15, btn.y - f13);
            touchControls.octP.lineTo(f17 - f15, btn.y + f13);
            touchControls.octP.lineTo(f16 - f15, btn.y + f13);
            touchControls.octP.close();
            boolean z4 = i5 < round;
            touchControls.fill.setColor(z4 ? z ? AS_RED_I : AS_RED : AS_TXT);
            touchControls.fill.setAlpha(z4 ? z2 ? 80 : Math.min(255, i + 70) : Math.round(0.18f * f8));
            canvas2.drawPath(touchControls.octP, touchControls.fill);
            i5++;
            f12 = f18;
        }
        String str = i2 + "%";
        float f19 = f3 - f11;
        float f20 = btn.y + (0.36f * f6);
        float f21 = f6 * 1.0f;
        if (z) {
            i4 = AS_RED_I;
        }
        touchControls.smallText(canvas2, str, f19, f20, f21, i4, i + 90, COND, Paint.Align.RIGHT);
    }

    private void drawFuelGhost(Canvas canvas, Btn btn, int i, float f, float f2, float f3, float f4, float f5, int i2, int i3, boolean z, boolean z2, boolean z3) {
        float f6 = (f4 - f2) / 2.0f;
        float max = Math.max(2.0f, 0.1f * f6);
        float f7 = btn.y;
        float f8 = f6 * MIN_SZ;
        float f9 = f7 + f8;
        int i4 = z ? GH_HOT : GH_ICE;
        this.fill.setColor(INK);
        float f10 = i;
        this.fill.setAlpha(Math.round((z3 ? 0.4f : 0.16f) * f10));
        canvas.drawRoundRect(f, f2, f3, f4, f6, f6, this.fill);
        Paint.Cap strokeCap = this.stroke.getStrokeCap();
        this.stroke.setStrokeCap(Paint.Cap.ROUND);
        this.stroke.setStrokeWidth(max);
        this.stroke.setColor(GH_LINE);
        this.stroke.setAlpha(Math.round(0.32f * f10));
        float f11 = f + f8;
        float f12 = f3 - f8;
        canvas.drawLine(f11, f9, f12, f9, this.stroke);
        for (int i5 = 0; i5 <= 4; i5++) {
            float f13 = f11 + ((((f3 - f) - f6) * i5) / 4.0f);
            float f14 = 1.6f * max;
            canvas.drawLine(f13, f9 - f14, f13, f9 + f14, this.stroke);
        }
        if (f5 > 0.0f) {
            this.stroke.setStrokeWidth(max * 1.7f);
            this.stroke.setColor(i4);
            this.stroke.setAlpha(z2 ? 90 : Math.min(255, i + 60));
            canvas.drawLine(f11, f9, f11 + (((f3 - f) - f6) * f5), f9, this.stroke);
        }
        this.stroke.setStrokeCap(strokeCap);
        float max2 = Math.max(this.unit * 0.016f, 0.72f * f6);
        float f15 = btn.y - (f6 * 0.25f);
        String str = i3 >= 0 ? "ТОПЛИВО · " + Math.min(99, i3) + " КАН." : "ТОПЛИВО";
        int round = Math.round(f10 * 0.8f) + 30;
        Typeface typeface = MONO;
        int i6 = i4;
        smallText(canvas, str, f11, f15, 0.85f * max2, GH_LINE, round, typeface, Paint.Align.LEFT);
        smallText(canvas, i2 + "%", f12, f15, max2, i6, z2 ? 140 : 255, typeface, Paint.Align.RIGHT);
    }

    private void drawFuelMarksman(Canvas canvas, Btn btn, int i, float f, float f2, float f3, float f4, float f5, int i2, int i3, boolean z, boolean z2, boolean z3) {
        TouchControls touchControls;
        float f6;
        int i4;
        int min;
        float f7 = (f4 - f2) / 2.0f;
        this.fill.setColor(MK_GLASS);
        float f8 = i;
        this.fill.setAlpha(Math.round((z3 ? 0.8f : 0.62f) * f8));
        canvas.drawRoundRect(f, f2, f3, f4, f7, f7, this.fill);
        float f9 = 0.06f * f7;
        this.stroke.setStrokeWidth(Math.max(1.2f, f9));
        this.stroke.setColor(z3 ? MK_AMB : MK_CREAM);
        this.stroke.setAlpha(Math.round((z3 ? 0.8f : 0.38f) * f8));
        canvas.drawRoundRect(f, f2, f3, f4, f7, f7, this.stroke);
        float f10 = f + (f7 * 1.0f);
        float f11 = 0.56f * f7;
        drawGlyph(canvas, this.sawGlRefuel, f10, btn.y - (0.08f * f7), f11, f11, MK_CREAM, Math.min(255, i + 50));
        if (i3 >= 0) {
            touchControls = this;
            touchControls.smallText(canvas, String.valueOf(Math.min(99, i3)), f10 + (RING_INNER * f7), btn.y + (0.72f * f7), f7 * 0.55f, i3 == 0 ? -7699856 : MK_AMB, i + 80, MONO, Paint.Align.LEFT);
        } else {
            touchControls = this;
        }
        float f12 = f + (2.1f * f7);
        float f13 = f3 - (2.7f * f7);
        float f14 = f7 * 0.42f;
        float f15 = btn.y + f14;
        touchControls.stroke.setStrokeWidth(Math.max(1.0f, f9));
        touchControls.stroke.setColor(MK_CREAM);
        touchControls.stroke.setAlpha(Math.round(MIN_SZ * f8));
        for (int i5 = 0; i5 <= 20; i5++) {
            float f16 = f12 + (((f13 - f12) * i5) / 20.0f);
            canvas.drawLine(f16, f15, f16, f15 - (i5 % T_MENU == 0 ? f14 : 0.2f * f7), touchControls.stroke);
        }
        int i6 = z ? -2072518 : MK_AMB;
        if (f5 > 0.0f) {
            touchControls.fill.setColor(i6);
            Paint paint = touchControls.fill;
            if (z2) {
                min = 90;
                i4 = 255;
            } else {
                i4 = 255;
                min = Math.min(255, i + 60);
            }
            paint.setAlpha(min);
            f6 = f12;
            canvas.drawRect(f6, btn.y - f14, f12 + ((f13 - f12) * f5), btn.y - (0.24f * f7), touchControls.fill);
        } else {
            f6 = f12;
            i4 = 255;
        }
        float f17 = f6 + ((f13 - f6) * f5);
        float f18 = 0.26f * f7;
        float f19 = btn.y - (0.33f * f7);
        touchControls.octP.reset();
        touchControls.octP.moveTo(f17, f19 - f18);
        touchControls.octP.lineTo(f17 + f18, f19);
        touchControls.octP.lineTo(f17, f19 + f18);
        touchControls.octP.lineTo(f17 - f18, f19);
        touchControls.octP.close();
        touchControls.fill.setColor(i6);
        touchControls.fill.setAlpha(z2 ? 120 : i4);
        canvas.drawPath(touchControls.octP, touchControls.fill);
        touchControls.smallText(canvas, i2 + "%", f3 - (f7 * 0.55f), btn.y + (0.34f * f7), f7 * 0.95f, z ? -2072518 : MK_CREAM, i + 90, MONO, Paint.Align.RIGHT);
    }

    private void drawFuelRing(Canvas canvas, Btn btn, int i) {
        if (this.saw && !this.editing && btn.type == 3) {
            int fuelPct = fuelPct();
            float f = btn.r * 1.07f;
            float max = Math.max(2.0f, btn.r * 0.07f);
            this.arcRect.set(btn.x - f, btn.y - f, btn.x + f, btn.y + f);
            Paint.Cap strokeCap = this.stroke.getStrokeCap();
            this.stroke.setStrokeCap(Paint.Cap.ROUND);
            this.stroke.setStrokeWidth(max);
            this.stroke.setColor(-15395313);
            this.stroke.setAlpha(Math.round(i * MIN_SZ));
            canvas.drawCircle(btn.x, btn.y, f, this.stroke);
            this.stroke.setColor(fuelPct <= 20 ? -2072518 : ACC);
            this.stroke.setAlpha(Math.min(255, i + 80));
            if (fuelPct > 0) {
                canvas.drawArc(this.arcRect, -90.0f, fuelPct * 3.6f, false, this.stroke);
            }
            this.stroke.setStrokeCap(strokeCap);
            this.stroke.setStrokeWidth(this.unit * 0.004f);
        }
    }

    private void zoomButtons(float f, float f2) {
        add("zoom_in", "БЛИЖЕ", 1, T_ZOOM, true, 0.58f, true, f, 0.045f).title = "Ближе (бинокль, прицел с переменной кратностью)";
        add("zoom_out", "ДАЛЬШЕ", -1, T_ZOOM, true, 0.58f, true, f2, 0.045f).title = "Дальше (бинокль, прицел с переменной кратностью)";
    }

    private void flyToggle() {
        if (this.editing) {
            return;
        }
        if (!this.flying) {
            releaseAll();
        }
        try {
            GameActivity.nativeFly(!this.flying ? 1 : 0);
        } catch (Throwable unused) {
            toast("Полёт появится после обновления игры");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncFly() {
        Btn btn;
        try {
            int nativeFly = GameActivity.nativeFly(-1);
            if ((nativeFly & 2) != 0) {
                toast("Полёт сейчас недоступен: только в одиночной игре, без открытых окон и роликов");
            }
            if ((nativeFly & 4) != 0) {
                toast("Героя атакуют — полёт прерван");
            }
            if ((nativeFly & 8) != 0) {
                toast("Осмотр: возьмите оружие в руки");
            }
            if ((nativeFly & T_CARD) != 0) {
                toast("Осмотр — когда оружие не занято: без прицела, перезарядки и смены оружия");
            }
            boolean z = (nativeFly & 1) != 0;
            if (z == this.flying) {
                return;
            }
            this.flying = z;
            if (z && (btn = this.flyBtn) != null) {
                this.flyIcon = btn.icon;
                this.flyGlyph = this.flyBtn.glyph;
            }
            for (Btn btn2 : this.buttons) {
                if ("fly".equals(baseId(btn2))) {
                    btn2.label = z ? "НАЗАД" : "ПОЛЁТ";
                    btn2.icon = z ? null : this.flyIcon;
                    btn2.glyph = z ? null : this.flyGlyph;
                }
            }
            invalidate();
        } catch (Throwable unused) {
        }
    }

    private void placeFly() {
        Btn btn = this.flyBtn;
        if (btn == null || btn.moved || getWidth() == 0) {
            return;
        }
        int width = getWidth();
        int height = getHeight();
        float f = this.flyBtn.r;
        float f2 = 2.3f * f;
        float f3 = 1.3f * f;
        while (true) {
            float f4 = MIN_SZ;
            if (f3 >= height * MIN_SZ) {
                return;
            }
            int i = 0;
            while (i < 41) {
                float f5 = width;
                float f6 = f5 * f4;
                int i2 = i % 2 == 0 ? 1 : -1;
                i++;
                float f7 = f6 + (i2 * (i / 2) * f2);
                if (f7 >= f && f7 <= f5 - f) {
                    boolean z = Math.hypot((double) (f7 - this.joy.x), (double) (f3 - this.joy.y)) > ((double) (this.joy.r + f));
                    for (Btn btn2 : this.buttons) {
                        if (!z) {
                            break;
                        }
                        if (btn2 != this.flyBtn && btn2.visible) {
                            float f8 = 1.1f * f;
                            if (Math.abs(f7 - btn2.x) < Math.max(btn2.r, btn2.pillW) + f8 && Math.abs(f3 - btn2.y) < btn2.r + f8) {
                                z = false;
                            }
                        }
                    }
                    if (z) {
                        this.flyBtn.x = f7;
                        this.flyBtn.y = f3;
                        return;
                    }
                }
                f4 = MIN_SZ;
            }
            f3 += f2;
        }
    }

    private boolean live(Btn btn) {
        int i;
        if (this.flying && !this.editing) {
            return "fly".equals(baseId(btn)) || "jump".equals(baseId(btn));
        }
        if (btn.type == T_FUEL) {
            return this.editing || this.saw;
        }
        if (ghostShown(btn)) {
            return this.editing || btn.type != T_ZOOM || ((i = this.zoomCaps) >= 0 && (i & T_CARD) != 0);
        }
        return false;
    }

    private Btn add(String str, String str2, int i, int i2, boolean z, float f, boolean z2, float f2, float f3) {
        Btn btn = new Btn(str, str2, i, i2, z, f, z2, f2, f3, true);
        this.buttons.add(btn);
        return btn;
    }

    private Btn extra(String str, String str2, int i) {
        Btn extraBtn = extraBtn(str, str2, 2);
        Btn btn = new Btn(str, str2, i, 2, false, 0.0f, false, 0.58f, 0.045f, false);
        btn.fxw = extraBtn.fxw;
        this.buttons.set(r14.size() - 1, btn);
        return btn;
    }

    private void modKeys() {
        int[] iArr = {124, 122, 92, 93, 123, 112, 136, 137};
        int i = 0;
        while (i < 8) {
            int i2 = i + 1;
            Btn hidden = hidden("modkey_" + i2, "КЛАВИША " + i2, iArr[i], 0);
            hidden.defKey = hidden.key;
            hidden.defLabel = hidden.label;
            modTitle(hidden);
            i = i2;
        }
    }

    private static boolean isModKey(Btn btn) {
        return btn != null && baseId(btn).startsWith("modkey_");
    }

    private static void modTitle(Btn btn) {
        btn.title = "Своя кнопка для модов: клавиша " + keyName(btn.key) + (btn.copyOf != null ? " (копия)" : "") + " — назначьте на неё действие мода в настройках управления игры или в MCM";
    }

    private static int[] buildModKeyChoices() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = {124, 122, 92, 93, 123, 112, 67, 61, 66, 62, 115, 57, 58, 114, 60, T_FUEL, 20, 21, 22, 69, 70, 71, 72, 73, 74, 75, 55, 56, 76, 154, 155, 156, 157, 160, 158};
        for (int i = 0; i < 35; i++) {
            arrayList.add(Integer.valueOf(iArr[i]));
        }
        for (int i2 = 131; i2 <= 142; i2++) {
            arrayList.add(Integer.valueOf(i2));
        }
        for (int i3 = 29; i3 <= 54; i3++) {
            arrayList.add(Integer.valueOf(i3));
        }
        for (int i4 = T_ITEM; i4 <= T_CARD; i4++) {
            arrayList.add(Integer.valueOf(i4));
        }
        for (int i5 = 144; i5 <= 153; i5++) {
            arrayList.add(Integer.valueOf(i5));
        }
        int size = arrayList.size();
        int[] iArr2 = new int[size];
        for (int i6 = 0; i6 < size; i6++) {
            iArr2[i6] = ((Integer) arrayList.get(i6)).intValue();
        }
        return iArr2;
    }

    static String keyName(int i) {
        if (i == 67) {
            return "Backspace";
        }
        if (i == 68) {
            return "~";
        }
        if (i == 92) {
            return "Page Up";
        }
        if (i == 93) {
            return "Page Down";
        }
        if (i == 112) {
            return "Delete";
        }
        switch (i) {
            case T_FUEL /* 19 */:
                return "Стрелка вверх";
            case 20:
                return "Стрелка вниз";
            case 21:
                return "Стрелка влево";
            case 22:
                return "Стрелка вправо";
            default:
                switch (i) {
                    case 122:
                        return "Home";
                    case 123:
                        return "End";
                    case 124:
                        return "Insert";
                    default:
                        String keyCodeToString = KeyEvent.keyCodeToString(i);
                        if (keyCodeToString.startsWith("KEYCODE_")) {
                            keyCodeToString = keyCodeToString.substring(8);
                        }
                        String replace = keyCodeToString.replace("NUMPAD_", "Num ").replace("_LEFT", " левый").replace("_RIGHT", " правый").replace('_', ' ');
                        if (replace.length() <= 1) {
                            return replace;
                        }
                        return replace.charAt(0) + replace.substring(1).toLowerCase(Locale.ROOT);
                }
        }
    }

    private void chooseModKey(final Btn btn) {
        int length = MOD_KEY_CHOICES.length;
        String[] strArr = new String[length];
        int i = -1;
        for (int i2 = 0; i2 < length; i2++) {
            int[] iArr = MOD_KEY_CHOICES;
            strArr[i2] = keyName(iArr[i2]) + (KeyBinds.isGameKey(iArr[i2]) ? " (занята игрой)" : "");
            if (iArr[i2] == btn.key) {
                i = i2;
            }
        }
        this.editDialog = new Lang.Builder(getContext(), android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Какую клавишу нажимает кнопка").setSingleChoiceItems(strArr, i, new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                TouchControls.this.m1747lambda$chooseModKey$0$rustalkeranomalyTouchControls(btn, dialogInterface, i3);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$chooseModKey$0$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1747lambda$chooseModKey$0$rustalkeranomalyTouchControls(Btn btn, DialogInterface dialogInterface, int i) {
        pushUndo();
        btn.key = MOD_KEY_CHOICES[i];
        modTitle(btn);
        dialogInterface.dismiss();
        ControlsEditBar controlsEditBar = this.bar;
        if (controlsEditBar != null) {
            controlsEditBar.update();
        }
        invalidate();
    }

    private void anomalyKeys(boolean z) {
        Btn hidden;
        String[][] strArr = {new String[]{"mask", "ПРОТЕРЕТЬ", "Протереть стекло противогаза"}, new String[]{"qslot1", "СЛОТ 1", "Быстрый слот 1 (что в нём — выбирается в рюкзаке)"}, new String[]{"qslot2", "СЛОТ 2", "Быстрый слот 2 (что в нём — выбирается в рюкзаке)"}, new String[]{"qslot3", "СЛОТ 3", "Быстрый слот 3 (что в нём — выбирается в рюкзаке)"}, new String[]{"qslot4", "СЛОТ 4", "Быстрый слот 4 (что в нём — выбирается в рюкзаке)"}, new String[]{"hud", "ИНТЕРФЕЙС", "Скрыть или показать интерфейс"}, new String[]{"cmp_move", "ЖДАТЬ", "Напарники: ждать здесь или идти за мной"}, new String[]{"cmp_combat", "БОЙ", "Напарники: вступать в бой или не стрелять"}, new String[]{"cmp_stealth", "СКРЫТНО", "Напарники: тихий режим"}, new String[]{"cmp_loot", "ДОБЫЧА", "Напарники: собирать добычу или нет"}};
        int[] iArr = {48, 131, 132, 133, 134, 144, 146, EDGE_SPRINT_LEN_DEF, 148, 149};
        for (int i = 0; i < T_GYRO; i++) {
            if (z) {
                String[] strArr2 = strArr[i];
                hidden = extra(strArr2[0], strArr2[1], iArr[i]);
            } else {
                String[] strArr3 = strArr[i];
                hidden = hidden(strArr3[0], strArr3[1], iArr[i], 2);
            }
            hidden.title = strArr[i][2];
        }
    }

    private Btn extraBtn(String str, String str2, int i) {
        Btn byId = byId(str);
        if (byId != null) {
            return byId;
        }
        Btn btn = new Btn(str, str2, 0, i, false, 0.0f, false, 0.58f, 0.045f, false);
        int i2 = this.extras;
        this.extras = i2 + 1;
        btn.fxw = Math.min(0.92f, (i2 * 0.045f) + 0.28f);
        this.buttons.add(btn);
        return btn;
    }

    private Btn item(Btn btn, String str, String str2) {
        btn.items = str;
        btn.title = str2;
        return btn;
    }

    private Btn makeCopy(Btn btn, String str) {
        Btn btn2 = new Btn(str, btn.label, btn.key, btn.type, btn.fromRight, btn.fx, btn.fromBottom, btn.fy, btn.fr, false);
        btn2.fxw = btn.fxw;
        btn2.copyOf = btn.id;
        btn2.items = btn.items;
        btn2.title = (btn.title != null ? btn.title : btn.label) + " (копия)";
        btn2.defKey = btn.defKey;
        btn2.defLabel = btn.defLabel;
        if (isModKey(btn2)) {
            modTitle(btn2);
        }
        btn2.icon = btn.icon;
        btn2.glyph = btn.glyph;
        btn2.emptyText = btn.emptyText;
        btn2.contents = btn.contents;
        btn2.defContents = btn.defContents;
        btn2.op = btn.op;
        btn2.showLabel = btn.showLabel;
        btn2.sz = btn.sz;
        this.buttons.add(btn2);
        return btn2;
    }

    private void removeCopies() {
        for (int size = this.buttons.size() - 1; size >= 0; size--) {
            if (this.buttons.get(size).copyOf != null) {
                this.buttons.remove(size);
            }
        }
    }

    private void syncSiblings(Btn btn) {
        String str = btn.copyOf != null ? btn.copyOf : btn.id;
        for (Btn btn2 : this.buttons) {
            if (btn2 != btn && (btn2.id.equals(str) || str.equals(btn2.copyOf))) {
                btn2.on = btn.on;
            }
        }
    }

    private Btn popupBtn(Btn btn, String str, String str2, String str3) {
        btn.title = str;
        btn.emptyText = str2;
        String[] split = str3.split(",");
        btn.defContents = split;
        btn.contents = split;
        return btn;
    }

    private void loadIcons() {
        ArrayList<Btn> arrayList = new ArrayList(this.buttons);
        arrayList.add(this.uiBack);
        if (this.tac) {
            for (Btn btn : arrayList) {
                btn.glyph = glyph("tac_" + btn.id);
            }
            this.joyGlyph = glyph("tac_sprint");
            int identifier = getResources().getIdentifier("anomaly__tac_wheel_ring", "drawable", "ru.stalker.soc");
            if (identifier != 0) {
                try {
                    this.ringBmp = BitmapFactory.decodeResource(getResources(), identifier);
                    return;
                } catch (Throwable unused) {
                    return;
                }
            }
            return;
        }
        for (Btn btn2 : arrayList) {
            int identifier2 = getResources().getIdentifier("anomaly__btn_" + btn2.id, "drawable", "ru.stalker.soc");
            if (identifier2 != 0) {
                try {
                    btn2.icon = BitmapFactory.decodeResource(getResources(), identifier2);
                } catch (Throwable unused2) {
                }
            }
        }
    }

    private Drawable glyph(String str) {
        int identifier = getResources().getIdentifier("anomaly__" + str, "drawable", "ru.stalker.soc");
        if (identifier == 0) {
            return null;
        }
        try {
            return getResources().getDrawable(identifier, null).mutate();
        } catch (Throwable unused) {
            return null;
        }
    }

    private void buzz(int i, int i2) {
        if (this.vibrator == null) {
            return;
        }
        long max = Math.max(i, 30);
        this.gyroMuteUntil = SystemClock.uptimeMillis() + max + 40;
        try {
            this.vibrator.vibrate(VibrationEffect.createOneShot(max, Math.max(1, Math.min(255, i2))));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendItemLists() {
        StringBuilder sb = new StringBuilder();
        for (Btn btn : this.buttons) {
            if (btn.items != null) {
                if (sb.length() > 0) {
                    sb.append('|');
                }
                sb.append(btn.items);
            }
        }
        if (sb.length() > 0) {
            sb.append('|');
        }
        sb.append(SAW_FUEL_SECT);
        try {
            GameActivity.nativeSetItemLists(sb.toString());
            this.listsSent = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean updateCounts() {
        int i;
        int i2 = 0;
        try {
            int[] nativeItemCounts = GameActivity.nativeItemCounts();
            Iterator<Btn> it = this.buttons.iterator();
            boolean z = false;
            while (true) {
                i = -1;
                if (!it.hasNext()) {
                    break;
                }
                Btn next = it.next();
                if (next.items != null) {
                    if (nativeItemCounts != null && i2 < nativeItemCounts.length) {
                        i = nativeItemCounts[i2];
                    }
                    if (i != next.count) {
                        next.count = i;
                        z = true;
                    }
                    i2++;
                }
            }
            if (nativeItemCounts != null && i2 < nativeItemCounts.length) {
                i = nativeItemCounts[i2];
            }
            if (i != this.sawCans) {
                this.sawCans = i;
                if (this.saw) {
                    return true;
                }
            }
            return z;
        } catch (Throwable unused) {
            return false;
        }
    }

    private void nextWeaponSlot() {
        String str = this.lastSlots;
        String[] split = str != null ? str.split("\n", -1) : new String[0];
        int i = 1;
        while (true) {
            int i2 = T_RUN;
            if (i <= 3) {
                int max = ((Math.max(this.hudSlot, 0) + i) - 1) % 3;
                int i3 = max + 1;
                String str2 = max < split.length ? split[max] : "";
                int indexOf = str2.indexOf(T_RUN);
                if (indexOf >= 0) {
                    str2 = str2.substring(0, indexOf);
                }
                if (!str2.trim().isEmpty() && i3 != this.hudSlot) {
                    tapKey(max + 8);
                    return;
                }
                i++;
            } else {
                if (this.hudSlot != 3) {
                    i2 = T_GYRO;
                }
                tapKey(i2);
                return;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean updateSlots() {
        try {
            String nativeSlotInfo = GameActivity.nativeSlotInfo();
            if (nativeSlotInfo != null && !nativeSlotInfo.equals(this.lastSlots)) {
                this.lastSlots = nativeSlotInfo;
                String[] split = nativeSlotInfo.split("\n", -1);
                for (Btn btn : this.buttons) {
                    if (btn.slot > 0) {
                        String str = btn.slot - 1 < split.length ? split[btn.slot - 1] : "";
                        int indexOf = str.indexOf(T_RUN);
                        btn.slotName = indexOf >= 0 ? str.substring(0, indexOf) : str;
                        btn.slotAmmo = indexOf >= 0 ? str.substring(indexOf + 1) : "";
                        btn.slotKnown = !nativeSlotInfo.isEmpty();
                    }
                }
                int i = 0;
                for (int i2 = 0; i2 < split.length && i2 < 30; i2++) {
                    int indexOf2 = split[i2].indexOf(T_RUN);
                    if (sawName(indexOf2 >= 0 ? split[i2].substring(0, indexOf2) : split[i2])) {
                        i |= 1 << (i2 + 1);
                    }
                }
                if (i != this.sawSlotMask) {
                    this.sawSlotMask = i;
                    if (!this.editing) {
                        applySawLook();
                    }
                }
                if (this.popup != null) {
                    layoutPopup();
                }
                if (this.wheel != null) {
                    layoutWheel();
                }
                return true;
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    static boolean gamepadConnected() {
        boolean z = false;
        boolean z2 = false;
        for (int i : InputDevice.getDeviceIds()) {
            InputDevice device = InputDevice.getDevice(i);
            if (device != null && !device.isVirtual()) {
                int sources = device.getSources();
                if ((Build.VERSION.SDK_INT < 29 || device.isExternal()) && (sources & 16777232) == 16777232 && (sources & 1025) == 1025) {
                    return true;
                }
                if ((sources & 8194) == 8194) {
                    z = true;
                }
                if ((sources & 257) == 257 && device.getKeyboardType() == 2) {
                    z2 = true;
                }
            }
        }
        return z && z2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean padMode() {
        return this.padHide && this.padConnected && !this.editing;
    }

    private boolean joyHidden() {
        if (padMode()) {
            return true;
        }
        return this.padJoyHide && this.padConnected && !this.editing;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.unit = i2;
        layoutAll();
    }

    private void layoutAll() {
        Iterator<Btn> it = this.buttons.iterator();
        while (it.hasNext()) {
            place(it.next());
        }
        place(this.joy);
        placeFly();
        unoverlapNew();
        Btn btn = this.fuelBtn;
        if (btn != null && !btn.moved) {
            autoPlaceFuel(this.fuelBtn);
        }
        place(this.uiBack);
        this.joyR = this.joy.r;
        float f = this.joy.x;
        this.joyX = f;
        this.joyBaseX = f;
        float f2 = this.joy.y;
        this.joyY = f2;
        this.joyBaseY = f2;
        if (this.popup != null) {
            layoutPopup();
        }
    }

    private void place(Btn btn) {
        int width = getWidth();
        float height = getHeight();
        btn.r = btn.fr * btn.sz * height * this.scale;
        if (btn.moved) {
            float f = width;
            btn.x = Math.max(btn.r, Math.min(f - btn.r, btn.cx * f));
            btn.y = Math.max(btn.r, Math.min(height - btn.r, btn.cy * height));
        } else if (btn.fxw >= 0.0f) {
            btn.x = btn.fxw * width;
            btn.y = btn.fy * height;
        } else {
            btn.x = btn.fromRight ? width - (btn.fx * height) : btn.fx * height;
            btn.y = btn.fromBottom ? height - (btn.fy * height) : height * btn.fy;
        }
        if (btn.type == T_CARD) {
            btn.pillW = btn.r * 3.83f;
        }
        if (btn.type == T_FUEL) {
            btn.pillW = btn.r * fuelAspect();
        }
    }

    private float maxSize(Btn btn) {
        return Math.max(MIN_SZ, Math.min(MAX_SZ, IDLE_ALPHA / (btn.fr * this.scale)));
    }

    void applyAimSettings() {
        float assistStrength;
        if (this.aimPrefs == null) {
            this.aimPrefs = AimSettings.prefs(getContext());
        }
        this.gyroOn = AimSettings.gyroOn(this.aimPrefs);
        this.gyroMode = AimSettings.gyroMode(this.aimPrefs);
        this.gyroSens = AimSettings.gyroSens(this.aimPrefs);
        this.gyroInvY = AimSettings.gyroInvertY(this.aimPrefs);
        if (this.sch == 4 && this.fGyro && !this.gyroOn) {
            this.gyroOn = true;
            this.gyroMode = 1;
        }
        boolean assistOn = AimSettings.assistOn(this.aimPrefs);
        this.fireLook = AimSettings.fireLook(this.aimPrefs);
        this.aimLook = AimSettings.aimLook(this.aimPrefs);
        for (Btn btn : this.buttons) {
            if (btn.type == T_GYRO) {
                btn.on = this.gyroOn;
            } else if (btn.type == T_ASSIST) {
                btn.on = assistOn;
            }
        }
        if (this.live) {
            if (assistOn) {
                try {
                    assistStrength = AimSettings.assistStrength(this.aimPrefs);
                } catch (Throwable unused) {
                }
            } else {
                assistStrength = 0.0f;
            }
            GameActivity.nativeSetAimAssist(assistStrength);
            this.assistSent = true;
        }
        updateGyroSensor();
        invalidate();
    }

    private void updateGyroSensor() {
        SensorManager sensorManager;
        boolean z = this.live && this.gyroOn && getWindowVisibility() == 0;
        if (this.sensors == null) {
            SensorManager sensorManager2 = (SensorManager) getContext().getSystemService("sensor");
            this.sensors = sensorManager2;
            Sensor defaultSensor = sensorManager2 != null ? sensorManager2.getDefaultSensor(4) : null;
            this.gyroSensor = defaultSensor;
            if (defaultSensor == null && (sensorManager = this.sensors) != null) {
                this.gyroSensor = sensorManager.getDefaultSensor(T_CARD);
            }
        }
        Sensor sensor = this.gyroSensor;
        if (sensor == null) {
            return;
        }
        if (z && !this.gyroRegistered) {
            this.gyroLastNs = 0L;
            this.gyroRegistered = this.sensors.registerListener(this.gyroListener, sensor, 1);
        } else {
            if (z || !this.gyroRegistered) {
                return;
            }
            this.sensors.unregisterListener(this.gyroListener);
            this.gyroRegistered = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean engineZoomed() {
        if (this.live) {
            return GameActivity.nativeWeaponZoom() == 1;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean aiming() {
        for (Btn btn : this.buttons) {
            if (btn.type == 4 && btn.on) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        if (this.aimPrefs != null) {
            updateGyroSensor();
        }
        updateTiltSensor();
    }

    private void updateTiltSensor() {
        SensorManager sensorManager;
        boolean z = this.live && !this.preview && this.sch == 3 && this.fTilt && getWindowVisibility() == 0;
        if (this.sensors == null) {
            SensorManager sensorManager2 = (SensorManager) getContext().getSystemService("sensor");
            this.sensors = sensorManager2;
            Sensor defaultSensor = sensorManager2 != null ? sensorManager2.getDefaultSensor(4) : null;
            this.gyroSensor = defaultSensor;
            if (defaultSensor == null && (sensorManager = this.sensors) != null) {
                this.gyroSensor = sensorManager.getDefaultSensor(T_CARD);
            }
        }
        SensorManager sensorManager3 = this.sensors;
        if (sensorManager3 == null) {
            return;
        }
        if (this.tiltSensor == null) {
            Sensor defaultSensor2 = sensorManager3.getDefaultSensor(T_RUN);
            this.tiltSensor = defaultSensor2;
            if (defaultSensor2 == null) {
                this.tiltSensor = this.sensors.getDefaultSensor(1);
            }
        }
        Sensor sensor = this.tiltSensor;
        if (sensor == null) {
            return;
        }
        if (z && !this.tiltRegistered) {
            this.tiltBase = Float.NaN;
            this.tiltRegistered = this.sensors.registerListener(this.tiltListener, sensor, 1);
        } else {
            if (z || !this.tiltRegistered) {
                return;
            }
            this.sensors.unregisterListener(this.tiltListener);
            this.tiltRegistered = false;
            int i = this.tiltKey;
            if (i != 0) {
                keyUp(i);
                this.tiltKey = 0;
            }
        }
    }

    private void drawTiltHint(Canvas canvas) {
        if (this.tiltKey == 0 || this.uiMode || this.editing) {
            return;
        }
        float width = getWidth() / 2.0f;
        float f = this.unit;
        float f2 = 0.12f * f;
        float f3 = 0.02f * f;
        float f4 = f * 0.037f;
        float f5 = this.tiltKey == 45 ? -16.0f : 16.0f;
        canvas.save();
        canvas.rotate(f5, width, f2);
        this.stroke.setStrokeWidth(Math.max(1.5f, this.unit * 0.0028f));
        this.stroke.setColor(GH_ICE);
        this.stroke.setAlpha(230);
        float f6 = f2 + f4;
        float f7 = f3 * 0.35f;
        canvas.drawRoundRect(width - f3, f2 - f4, width + f3, f6, f7, f7, this.stroke);
        canvas.restore();
        String str = this.tiltKey == 45 ? "ВЫГЛЯНУЛ ВЛЕВО" : "ВЫГЛЯНУЛ ВПРАВО";
        float f8 = this.unit;
        smallText(canvas, str, width, f6 + (0.035f * f8), f8 * 0.0185f, GH_ICE, 235, MONO, Paint.Align.CENTER);
    }

    private void startQuick(Btn btn) {
        btn.on = true;
        if (this.quickStage != 0) {
            return;
        }
        if (!this.hudKnown) {
            tapKey(btn.key);
            return;
        }
        if (btn.key == 150) {
            tapKey(btn.key);
            return;
        }
        this.quickBtn = btn;
        this.quickPrev = this.hudSlot;
        this.quickHeld = true;
        this.quickT = SystemClock.uptimeMillis();
        this.quickT2 = 0L;
        this.quickStage = 1;
        if (this.hudSlot != btn.qslot) {
            tapKey(btn.key);
        }
        this.h.removeCallbacks(this.quickRun);
        this.h.postDelayed(this.quickRun, 40L);
    }

    private boolean stanceCheck(int i, float f) {
        Btn btn;
        Iterator<Btn> it = this.buttons.iterator();
        while (true) {
            if (!it.hasNext()) {
                btn = null;
                break;
            }
            btn = it.next();
            if (btn.type == T_STANCE && btn.pointer == i) {
                break;
            }
        }
        if (btn == null) {
            return false;
        }
        if (this.stanceUsed) {
            return true;
        }
        float f2 = f - this.stanceDownY;
        if (f2 < (-btn.r) * 0.7f) {
            this.stanceUsed = true;
            keyDown(62);
            this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    TouchControls.keyUp(62);
                }
            }, 120L);
            performHapticFeedback(4);
        } else if (f2 > btn.r * 0.7f) {
            this.stanceUsed = true;
            if (!btn.on) {
                btn.on = true;
                keyDown(btn.key);
            }
            setLowCrouch(true);
            updateJoy();
        }
        return true;
    }

    /* renamed from: lambda$new$2$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1757lambda$new$2$rustalkeranomalyTouchControls() {
        if (this.relFire) {
            Btn btn = this.aim;
            if (btn == null || !btn.on) {
                this.relFireAds = true;
                mouseDown(2);
                invalidate();
            }
        }
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        SensorManager sensorManager;
        SensorManager sensorManager2;
        super.onDetachedFromWindow();
        if (this.gyroRegistered && (sensorManager2 = this.sensors) != null) {
            sensorManager2.unregisterListener(this.gyroListener);
            this.gyroRegistered = false;
        }
        if (this.tiltRegistered && (sensorManager = this.sensors) != null) {
            sensorManager.unregisterListener(this.tiltListener);
            this.tiltRegistered = false;
        }
        Runnable[] runnableArr = {this.poll, this.idleAnim, this.wheelAnim, this.popupAnim, this.fadeAnim, this.refireRun, this.wheelHoldRun, this.quickRun, this.relFireAdsRun};
        for (int i = 0; i < T_RUN; i++) {
            this.h.removeCallbacks(runnableArr[i]);
        }
    }

    private void toast(String str) {
        Lang.toast(getContext(), str, 0).show();
    }

    void showAimSettings() {
        AlertDialog alertDialog = this.editDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        this.editDialog = AimSettings.show(getContext(), new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.applyAimSettings();
            }
        });
    }

    private void openPopup(Btn btn, int i) {
        this.popup = btn;
        this.popupPointer = i;
        this.popupSlid = false;
        this.popupFlash = -1;
        this.popupHover = -1;
        this.popupT0 = SystemClock.uptimeMillis();
        layoutPopup();
        this.h.removeCallbacks(this.popupClose);
        this.h.post(this.popupAnim);
    }

    void closePopup() {
        this.h.removeCallbacks(this.popupClose);
        if (this.popup == null) {
            return;
        }
        this.popup = null;
        this.popupPointer = -1;
        this.popupItems.clear();
        this.popupSlots.clear();
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void layoutPopup() {
        Btn byId;
        int i;
        double d;
        this.popupItems.clear();
        this.popupSlots.clear();
        Btn btn = this.popup;
        if (btn == null || btn.contents == null) {
            return;
        }
        for (String str : this.popup.contents) {
            Btn byId2 = byId(str);
            if (byId2 != null && !str.equals("wpn_func")) {
                if (byId2.items != null) {
                    if (byId2.count == 0) {
                    }
                    this.popupItems.add(byId2);
                } else {
                    if (byId2.slot > 0 && byId2.slotKnown && byId2.slotName.isEmpty()) {
                    }
                    this.popupItems.add(byId2);
                }
            }
        }
        if ((this.weaponGL > 0 || this.weaponAltSight) && baseId(this.popup).equals("weapons") && (byId = byId("wpn_func")) != null) {
            this.popupItems.add(byId);
        }
        int size = this.popupItems.size();
        int width = getWidth();
        int height = getHeight();
        if (size == 0 || width == 0) {
            return;
        }
        float max = Math.max(this.popup.r * 0.95f, this.unit * 0.06f);
        double d2 = size - 1;
        double d3 = max * 2.5d * d2;
        float max2 = Math.max(this.popup.r + (1.6f * max), (float) (d3 / Math.toRadians(105.0d)));
        float f = height;
        float f2 = width;
        double atan2 = Math.atan2((f / 2.0f) - this.popup.y, (f2 / 2.0f) - this.popup.x);
        float f3 = 1.1f * max;
        float f4 = 1.7f * max;
        int i2 = 0;
        while (true) {
            float f5 = f2;
            if (i2 >= T_JOY) {
                double d4 = atan2;
                double d5 = d2;
                this.popupSlots.clear();
                int i3 = 1;
                double d6 = size == 1 ? 0.0d : d3 / max2;
                int i4 = 0;
                while (i4 < size) {
                    if (size == i3) {
                        i = size;
                        d = 0.0d;
                    } else {
                        i = size;
                        d = ((-d6) / 2.0d) + ((i4 * d6) / d5);
                    }
                    double d7 = d4 + d;
                    double d8 = this.popup.x;
                    double cos = Math.cos(d7);
                    double d9 = max2;
                    this.popupSlots.add(new float[]{Math.max(f3, Math.min(f5 - f3, (float) (d8 + (cos * d9)))), Math.max(f3, Math.min(f - f4, (float) (this.popup.y + (Math.sin(d7) * d9)))), max});
                    i4++;
                    size = i;
                    i3 = 1;
                }
                return;
            }
            double d10 = d2;
            double d11 = size == 1 ? 0.0d : d3 / max2;
            int i5 = 0;
            while (i5 <= T_STANCE) {
                int i6 = i5 + 1;
                double d12 = atan2;
                double radians = d12 + Math.toRadians((i6 / 2) * T_GYRO * (i5 % 2 == 0 ? -1 : 1));
                this.popupSlots.clear();
                int i7 = 0;
                boolean z = true;
                while (i7 < size && z) {
                    int i8 = i7;
                    double d13 = radians;
                    double d14 = d13 + (size == 1 ? 0.0d : ((-d11) / 2.0d) + ((i8 * d11) / d10));
                    double d15 = max2;
                    float cos2 = (float) (this.popup.x + (Math.cos(d14) * d15));
                    float sin = (float) (this.popup.y + (Math.sin(d14) * d15));
                    boolean z2 = cos2 >= f3 && cos2 <= f5 - f3 && sin >= f3 && sin <= f - f4;
                    this.popupSlots.add(new float[]{cos2, sin, max});
                    i7 = i8 + 1;
                    radians = d13;
                    z = z2;
                }
                if (z) {
                    return;
                }
                i5 = i6;
                atan2 = d12;
            }
            i2++;
            max2 *= 1.15f;
            f2 = f5;
            d2 = d10;
        }
    }

    private int slotAt(float f, float f2) {
        for (int i = 0; i < this.popupSlots.size(); i++) {
            float[] fArr = this.popupSlots.get(i);
            if (Math.hypot(f - fArr[0], f2 - fArr[1]) <= fArr[2] * 1.2f) {
                return i;
            }
        }
        return -1;
    }

    private void usePopupItem(int i) {
        Btn btn = this.popupItems.get(i);
        performHapticFeedback(1);
        if (btn.items != null) {
            try {
                GameActivity.nativeUseItem(btn.items);
            } catch (Throwable unused) {
            }
            if (btn.count > 0) {
                btn.count--;
            }
        } else {
            tapKey(btn.key);
        }
        this.popupFlash = i;
        this.popupPointer = -1;
        invalidate();
        this.h.postDelayed(this.popupClose, 180L);
    }

    private int popupCount(Btn btn) {
        int i = -1;
        for (String str : btn.contents) {
            Btn byId = byId(str);
            if (byId != null && byId.count >= 0) {
                i = Math.max(i, 0) + byId.count;
            }
        }
        return i;
    }

    private void drawRunLock(Canvas canvas, int i, float f, float f2, float f3) {
        if ((this.joyPointer == -1 || f2 >= 0.0f || Math.abs(f) >= (-f2) * 0.85f || f3 <= this.joyR * 0.9f || !this.edgeSprintOn) && !this.autoRun) {
            return;
        }
        if (this.runLockIconOn || this.autoRun) {
            float f4 = this.joyBaseX;
            float f5 = this.joyBaseY;
            float f6 = this.joyR;
            float f7 = f5 - (RUN_LOCK_DIST * f6);
            float f8 = f6 * 0.55f;
            float min = this.autoRun ? 1.0f : Math.min(1.0f, (f3 - (0.9f * f6)) / (f6 * 1.2f));
            this.stroke.setColor(14725168);
            float f9 = i;
            this.stroke.setAlpha(Math.round(RING_INNER * f9 * min));
            float f10 = f7 + f8;
            canvas.drawLine(this.joyBaseX, this.joyBaseY - this.joyR, f4, f10, this.stroke);
            Btn btn = this.sprintBtn;
            Bitmap bitmap = btn != null ? btn.icon : null;
            if (this.tac) {
                this.fill.setColor((this.autoRun || this.runLockHot) ? 3813138 : INK);
                Paint paint = this.fill;
                int i2 = i + BLEED_MIN;
                paint.setAlpha(Math.round(Math.min(255, i2) * Math.max(0.35f, min)));
                canvas.drawCircle(f4, f7, f8, this.fill);
                this.stroke.setStrokeWidth(Math.max(this.unit * 0.0035f, 0.05f * f8));
                Paint paint2 = this.stroke;
                boolean z = this.autoRun;
                int i3 = CREAM;
                paint2.setColor((z || this.runLockHot) ? ACC : CREAM);
                this.stroke.setAlpha(Math.round(Math.min(255, i2) * Math.max(0.35f, min)));
                canvas.drawCircle(f4, f7, f8, this.stroke);
                Drawable drawable = this.joyGlyph;
                if (drawable != null) {
                    float f11 = f8 * 0.55f;
                    drawable.setBounds(Math.round(f4 - f11), Math.round(f7 - f11), Math.round(f4 + f11), Math.round(f7 + f11));
                    Drawable drawable2 = this.joyGlyph;
                    if (this.autoRun || this.runLockHot) {
                        i3 = ACC;
                    }
                    drawable2.setTint(i3);
                    this.joyGlyph.setAlpha(Math.round(Math.max(0.35f, min) * 255.0f));
                    this.joyGlyph.draw(canvas);
                }
                this.stroke.setStrokeWidth(this.unit * 0.004f);
                return;
            }
            if (bitmap != null) {
                this.bmp.setAlpha(Math.round(Math.min(255, i + 60) * Math.max(0.35f, min)));
                this.iconRect.set(f4 - f8, f7 - f8, f4 + f8, f10);
                canvas.drawBitmap(bitmap, (Rect) null, this.iconRect, this.bmp);
            } else {
                this.fill.setColor(2106392);
                this.fill.setAlpha(Math.round(f9 * min));
                canvas.drawCircle(f4, f7, f8, this.fill);
            }
            if (this.autoRun || this.runLockHot) {
                this.stroke.setColor(14725168);
                this.stroke.setAlpha(255);
                this.stroke.setStrokeWidth(this.unit * 0.008f);
                canvas.drawCircle(f4, f7, f8 * 1.08f, this.stroke);
                this.stroke.setStrokeWidth(this.unit * 0.004f);
            }
        }
    }

    private void drawPopup(Canvas canvas, int i) {
        int i2;
        if (this.popup == null) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis() - this.popupT0;
        boolean z = false;
        if (this.popupItems.isEmpty()) {
            this.txt.setColor(CREAM);
            this.txt.setAlpha(255);
            this.txt.setTextSize(this.unit * 0.034f);
            float measureText = (this.txt.measureText(this.popup.emptyText) / 2.0f) + (this.unit * 0.03f);
            float f = this.popup.x + (this.popup.x < ((float) getWidth()) / 2.0f ? this.popup.r + measureText + (this.unit * 0.02f) : ((-this.popup.r) - measureText) - (this.unit * 0.02f));
            this.fill.setColor(0);
            this.fill.setAlpha(190);
            float f2 = this.popup.y;
            float f3 = this.unit;
            canvas.drawRoundRect(f - measureText, this.popup.y - (this.unit * 0.04f), measureText + f, f2 + (0.035f * f3), f3 * 0.02f, f3 * 0.02f, this.fill);
            canvas.drawText(Lang.t(this.popup.emptyText), f, this.popup.y + (this.unit * 0.008f), this.txt);
            return;
        }
        float f4 = uptimeMillis;
        float f5 = 1.0f;
        float min = Math.min(1.0f, f4 / 180.0f);
        this.fill.setColor(0);
        this.fill.setAlpha(Math.round(min * 120.0f));
        canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.fill);
        drawButton(canvas, this.popup, 255);
        int i3 = 0;
        while (i3 < this.popupSlots.size()) {
            float[] fArr = this.popupSlots.get(i3);
            float max = Math.max(0.0f, Math.min(f5, (f4 - (i3 * 30.0f)) / 220.0f));
            if (max <= 0.0f) {
                i2 = i3;
            } else {
                float easeOutBack = easeOutBack(max);
                Btn btn = this.popupItems.get(i3);
                float f6 = btn.x;
                float f7 = btn.y;
                float f8 = btn.r;
                float f9 = btn.op;
                boolean z2 = btn.on;
                boolean z3 = btn.showLabel;
                boolean z4 = z;
                boolean z5 = (i3 == this.popupHover || i3 == this.popupFlash) ? true : z4 ? 1 : 0;
                i2 = i3;
                btn.x = this.popup.x + ((fArr[z4 ? 1 : 0] - this.popup.x) * easeOutBack);
                btn.y = this.popup.y + ((fArr[1] - this.popup.y) * easeOutBack);
                btn.r = fArr[2] * Math.max(0.05f, easeOutBack) * (z5 ? 1.18f : 1.0f);
                btn.on = z5;
                btn.op = 1.0f;
                btn.showLabel = z4;
                drawButton(canvas, btn, 255);
                if (max >= 1.0f) {
                    String str = (btn.slot <= 0 || btn.slotName.isEmpty()) ? btn.label : btn.slotName;
                    this.txt.setColor(z5 ? ACC : CREAM);
                    this.txt.setAlpha(255);
                    this.txt.setTextSize(Math.max(this.unit * 0.024f, fArr[2] * 0.34f));
                    float textSize = btn.y + btn.r + (this.txt.getTextSize() * 1.15f);
                    canvas.drawText(Lang.t(str), btn.x, textSize, this.txt);
                    if (btn.slot > 0 && !btn.slotAmmo.isEmpty()) {
                        this.txt.setColor(ACC);
                        this.txt.setTextSize(Math.max(this.unit * 0.022f, fArr[2] * 0.3f));
                        canvas.drawText(Lang.t(btn.slotAmmo), btn.x, textSize + (this.txt.getTextSize() * 1.1f), this.txt);
                    }
                }
                btn.x = f6;
                btn.y = f7;
                btn.r = f8;
                btn.op = f9;
                btn.on = z2;
                btn.showLabel = z3;
            }
            i3 = i2 + 1;
            z = false;
            f5 = 1.0f;
        }
    }

    /* renamed from: lambda$new$3$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1760lambda$new$3$rustalkeranomalyTouchControls() {
        Btn btn = this.wheelPending;
        if (btn == null || btn.pointer == -1) {
            return;
        }
        openWheel(this.wheelPending, false);
    }

    private void openWheel(Btn btn, boolean z) {
        this.h.removeCallbacks(this.wheelHoldRun);
        closePopup();
        this.wheel = btn;
        this.wheelPending = null;
        this.wheelSticky = z;
        this.wheelPointer = z ? -1 : btn.pointer;
        this.wheelSel = -1;
        this.wheelT0 = SystemClock.uptimeMillis();
        layoutWheel();
        performHapticFeedback(3);
        this.h.post(this.wheelAnim);
    }

    boolean padWheelOpen(boolean z) {
        if (!this.uiMode && !this.editing) {
            Btn byId = byId(z ? "weapons" : "items");
            if (byId == null && !z) {
                byId = byId("belt");
            }
            if (byId != null && byId.contents != null) {
                openWheel(byId, true);
                this.wheelPad = true;
                return true;
            }
        }
        return false;
    }

    boolean padWheelActive() {
        return this.wheel != null && this.wheelPad;
    }

    void padWheelStick(float f, float f2) {
        if (padWheelActive()) {
            int sectorForDir = (f * f) + (f2 * f2) < 0.3f ? this.wheelSel : sectorForDir(f, f2);
            if (sectorForDir >= 0 && !wheelEnabled(this.wheelItems.get(sectorForDir))) {
                sectorForDir = this.wheelSel;
            }
            if (sectorForDir != this.wheelSel) {
                this.wheelSel = sectorForDir;
                if (sectorForDir >= 0) {
                    performHapticFeedback(4);
                }
                invalidate();
            }
        }
    }

    void padWheelRelease() {
        if (padWheelActive()) {
            int i = this.wheelSel;
            if (i >= 0) {
                useWheelItem(i);
            } else {
                closeWheel();
            }
        }
    }

    void closeWheel() {
        this.h.removeCallbacks(this.wheelHoldRun);
        this.wheelPending = null;
        if (this.wheel == null) {
            return;
        }
        this.wheel = null;
        this.wheelPad = false;
        this.wheelPointer = -1;
        this.wheelSel = -1;
        this.wheelItems.clear();
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void layoutWheel() {
        int i;
        Btn byId;
        Btn byId2;
        this.wheelItems.clear();
        Btn btn = this.wheel;
        if (btn == null || btn.contents == null) {
            return;
        }
        for (String str : this.wheel.contents) {
            Btn byId3 = byId(str);
            if (byId3 != null) {
                this.wheelItems.add(byId3);
                if (str.equals("rifle") && "weapons".equals(baseId(this.wheel)) && !Arrays.asList(this.wheel.contents).contains("wpn_func") && (byId2 = byId("wpn_func")) != null) {
                    this.wheelItems.add(byId2);
                }
            }
        }
        if ("weapons".equals(baseId(this.wheel)) && !Arrays.asList(this.wheel.contents).contains("detector") && (byId = byId("detector")) != null) {
            this.wheelItems.add(byId);
        }
        int width = getWidth();
        float height = getHeight();
        float f = width;
        float min = Math.min(0.4f * height, 0.24f * f);
        this.wheelR = min;
        this.wheelR0 = min * RING_INNER;
        float f2 = this.unit * 0.02f;
        float f3 = f / 2.0f;
        float f4 = f3 + ((this.wheel.x - f3) * 0.22f);
        float f5 = MIN_SZ * height;
        float f6 = this.wheelR;
        this.wheelCx = Math.max(f6 + f2, Math.min((f - f6) - f2, f4));
        float f7 = this.wheelR;
        this.wheelCy = Math.max(f7 + f2, Math.min((height - f7) - f2, f5));
        if (this.wheelSel >= this.wheelItems.size() || ((i = this.wheelSel) >= 0 && !wheelEnabled(this.wheelItems.get(i)))) {
            this.wheelSel = -1;
        }
    }

    private boolean wheelEnabled(Btn btn) {
        return btn.items != null ? btn.count != 0 : btn.slot > 0 ? (btn.slotKnown && btn.slotName.isEmpty()) ? false : true : !"wpn_func".equals(btn.id) || this.weaponGL > 0 || this.weaponAltSight || this.editing;
    }

    private int sectorForDir(float f, float f2) {
        int size = this.wheelItems.size();
        if (size == 0) {
            return -1;
        }
        double atan2 = Math.atan2(f2, f) + 1.5707963267948966d;
        if (atan2 < 0.0d) {
            atan2 += 6.283185307179586d;
        }
        double d = 6.283185307179586d / size;
        return ((int) Math.floor((atan2 + (d / 2.0d)) / d)) % size;
    }

    private int wheelSectorAt(float f, float f2) {
        int sectorForDir;
        float f3 = f - this.wheelCx;
        float f4 = f2 - this.wheelCy;
        float hypot = (float) Math.hypot(f3, f4);
        if (hypot < this.wheelR0 * 0.85f || hypot > this.wheelR * 1.15f || (sectorForDir = sectorForDir(f3, f4)) < 0 || !wheelEnabled(this.wheelItems.get(sectorForDir))) {
            return -1;
        }
        return sectorForDir;
    }

    private void wheelDrag(float f, float f2) {
        float f3 = f - this.wheelDownX;
        float f4 = f2 - this.wheelDownY;
        float max = Math.max(this.wheel.r * 0.55f, this.unit * 0.035f);
        int sectorForDir = (f3 * f3) + (f4 * f4) < max * max ? -1 : sectorForDir(f3, f4);
        int i = (sectorForDir < 0 || wheelEnabled(this.wheelItems.get(sectorForDir))) ? sectorForDir : -1;
        if (i != this.wheelSel) {
            this.wheelSel = i;
            if (i >= 0) {
                performHapticFeedback(4);
            }
            invalidate();
        }
    }

    private void useWheelItem(int i) {
        if (i < 0 || i >= this.wheelItems.size()) {
            return;
        }
        Btn btn = this.wheelItems.get(i);
        performHapticFeedback(1);
        if (btn.items != null) {
            try {
                GameActivity.nativeUseItem(btn.items);
            } catch (Throwable unused) {
            }
            if (btn.count > 0) {
                btn.count--;
            }
        } else if (btn.key != 0) {
            tapKey(btn.key);
        }
        closeWheel();
    }

    private String wheelName(Btn btn) {
        return (btn.slot <= 0 || btn.slotName.isEmpty()) ? (btn.title == null || btn.items == null) ? btn.label : btn.title : btn.slotName;
    }

    private static String baseId(Btn btn) {
        return btn.copyOf != null ? btn.copyOf : btn.id;
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x02cc  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawWheel(android.graphics.Canvas r35) {
        /*
            Method dump skipped, instructions count: 1137
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.drawWheel(android.graphics.Canvas):void");
    }

    private void octPath(float f, float f2, float f3) {
        float f4 = 0.58f * f3;
        this.octP.reset();
        float f5 = f - f3;
        float f6 = f5 + f4;
        float f7 = f2 - f3;
        this.octP.moveTo(f6, f7);
        float f8 = f + f3;
        float f9 = f8 - f4;
        this.octP.lineTo(f9, f7);
        float f10 = f7 + f4;
        this.octP.lineTo(f8, f10);
        float f11 = f2 + f3;
        float f12 = f11 - f4;
        this.octP.lineTo(f8, f12);
        this.octP.lineTo(f9, f11);
        this.octP.lineTo(f6, f11);
        this.octP.lineTo(f5, f12);
        this.octP.lineTo(f5, f10);
        this.octP.close();
    }

    private void cutPath(float f, float f2, float f3, float f4, float f5) {
        this.octP.reset();
        this.octP.moveTo(f + f5, f2);
        this.octP.lineTo(f3, f2);
        this.octP.lineTo(f3, f4 - f5);
        this.octP.lineTo(f3 - f5, f4);
        this.octP.lineTo(f, f4);
        this.octP.lineTo(f, f2 + f5);
        this.octP.close();
    }

    private static int withA(int i, int i2) {
        return (i & 16777215) | (Math.max(0, Math.min(255, i2)) << 24);
    }

    private Drawable glyphFor(Btn btn) {
        String str;
        if (btn.glyph != null) {
            return btn.glyph;
        }
        String baseId = baseId(btn);
        if (baseId.equals("fire_l")) {
            str = "fire";
        } else if (baseId.equals("card_main")) {
            str = "rifle";
        } else if (baseId.equals("card_side")) {
            str = "pistol";
        } else if (baseId.equals("q_grenade")) {
            str = "grenade";
        } else if (baseId.equals("q_knife")) {
            str = "knife";
        } else if (baseId.equals("q_bolt")) {
            str = "bolt";
        } else {
            str = baseId.equals("stance") ? "crouch" : baseId.equals("ctx_food") ? "it_bread" : baseId.equals("ctx_energy") ? "it_energy" : null;
        }
        if (str == null) {
            return null;
        }
        Btn byId = byId(str);
        if (byId != null && byId.glyph != null) {
            return byId.glyph;
        }
        btn.glyph = glyph("tac_" + str);
        return btn.glyph;
    }

    private void drawGlyph(Canvas canvas, Drawable drawable, float f, float f2, float f3, float f4, int i, int i2) {
        if (drawable == null) {
            return;
        }
        if (drawable == this.sawGlThrust || drawable == this.sawGlSaw) {
            f3 *= 1.3f;
            f4 *= 1.3f;
        }
        drawable.setBounds(Math.round(f - f3), Math.round(f2 - f4), Math.round(f + f3), Math.round(f2 + f4));
        drawable.setTint(i);
        drawable.setAlpha(Math.max(0, Math.min(255, i2)));
        drawable.draw(canvas);
    }

    private void smallText(Canvas canvas, String str, float f, float f2, float f3, int i, int i2, Typeface typeface, Paint.Align align) {
        Typeface typeface2 = this.txt.getTypeface();
        Paint.Align textAlign = this.txt.getTextAlign();
        this.txt.setTypeface(typeface);
        this.txt.setTextAlign(align);
        this.txt.setTextSize(f3);
        this.txt.setColor(i);
        this.txt.setAlpha(Math.max(0, Math.min(255, i2)));
        this.txt.setShadowLayer(0.18f * f3, 0.0f, f3 * 0.06f, -872415232);
        canvas.drawText(str, f, f2, this.txt);
        this.txt.clearShadowLayer();
        this.txt.setTypeface(typeface2);
        this.txt.setTextAlign(textAlign);
    }

    private int quickCount(Btn btn) {
        if (btn.qslot != 4) {
            return -1;
        }
        for (Btn btn2 : this.buttons) {
            if (btn2.slot == 4 && btn2 != btn) {
                if (!btn2.slotKnown) {
                    return -1;
                }
                if (btn2.slotName.isEmpty()) {
                    return 0;
                }
                return parseInt(btn2.slotAmmo, -1);
            }
        }
        return -1;
    }

    private Btn slotBtn(int i) {
        for (Btn btn : this.buttons) {
            if (btn.slot == i && btn.type != T_CARD) {
                return btn;
            }
        }
        return null;
    }

    private void drawAssault(Canvas canvas, Btn btn, int i) {
        int i2;
        int i3;
        int i4;
        TouchControls touchControls;
        int i5;
        int i6;
        Btn slotBtn;
        if (btn.type == T_CONTEXT) {
            drawContext(canvas, btn, i);
            return;
        }
        if (btn.type == T_CARD) {
            drawCard(canvas, btn, i);
            return;
        }
        if (btn.pill && btn.type == 2) {
            drawChip(canvas, btn, i);
            return;
        }
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        int i7 = -1;
        boolean z = btn.on || btn.pointer != -1;
        boolean z2 = btn.pointer != -1 || (z && !isToggleType(btn.type));
        if (btn.type == T_QUICK && !this.editing) {
            i7 = quickCount(btn);
        }
        boolean z3 = (btn.items != null && btn.count == 0) || i7 == 0;
        if (reloadUseless(btn)) {
            z3 = true;
        }
        int i8 = z3 ? (round * 2) / T_MENU : round;
        boolean z4 = btn.type == 3;
        float f = btn.r;
        if (z2) {
            f *= 0.94f;
        }
        float f2 = f;
        float max = Math.max(1.5f, 0.045f * f2);
        if (btn == this.fire && !this.editing) {
            drawAmmoSegments(canvas, btn, f2, i8);
        }
        octPath(btn.x, btn.y, f2);
        this.fill.setColor(z4 ? AS_RED : AS_EDGE);
        float f3 = i8;
        this.fill.setAlpha(Math.min(255, Math.round((z4 ? 0.95f : z ? 0.9f : 0.55f) * f3)));
        canvas.drawPath(this.octP, this.fill);
        octPath(btn.x, btn.y, f2 - max);
        this.fill.setColor(z2 ? z4 ? -8775152 : -14012877 : z4 ? AS_RED_FILL : AS_FILL);
        this.fill.setAlpha(Math.round(f3 * (z2 ? 0.85f : 0.62f)));
        canvas.drawPath(this.octP, this.fill);
        Btn suggestItem = (!"items".equals(baseId(btn)) || this.editing) ? null : suggestItem();
        Drawable glyphFor = (suggestItem == null || suggestItem.glyph == null) ? glyphFor(btn) : suggestItem.glyph;
        if ("weapons".equals(baseId(btn)) && !this.editing && (i6 = this.hudSlot) > 0 && (slotBtn = slotBtn(i6)) != null && slotBtn.glyph != null) {
            glyphFor = slotBtn.glyph;
        }
        if (btn.items != null) {
            i7 = btn.count;
        } else if (suggestItem != null) {
            i7 = suggestItem.count;
        }
        int i9 = i7;
        float f4 = f2 * 0.46f;
        float f5 = (i9 < 0 || this.editing) ? btn.y : btn.y - (f2 * 0.12f);
        int i10 = AS_TXT;
        int i11 = AS_RED_I;
        if (!z4 && !z) {
            i11 = AS_TXT;
        }
        if (glyphFor != null) {
            drawGlyph(canvas, glyphFor, btn.x, f5, f4, f4, i11, i8 + 60);
            i2 = i9;
            i3 = round;
            i4 = 255;
        } else {
            i2 = i9;
            i3 = round;
            i4 = 255;
            smallText(canvas, btn.label, btn.x, btn.y + (0.12f * f2), Math.max(this.unit * 0.02f, 0.3f * f2), i11, i8 + 70, COND, Paint.Align.CENTER);
        }
        if (i2 >= 0 && !this.editing) {
            String valueOf = i2 > 99 ? "99" : String.valueOf(i2);
            float f6 = btn.x;
            float f7 = btn.y + (0.62f * f2);
            float f8 = f2 * 0.34f;
            if (i2 == 0) {
                i10 = -7696234;
            }
            smallText(canvas, valueOf, f6, f7, f8, i10, i8 + 90, COND, Paint.Align.CENTER);
        }
        if (btn.on && isToggleType(btn.type)) {
            this.fill.setColor(AS_RED);
            this.fill.setAlpha(i4);
            float f9 = f2 * 0.22f;
            canvas.drawRect(btn.x - f9, (btn.y - f2) - (2.6f * max), btn.x + f9, (btn.y - f2) - (max * 1.2f), this.fill);
        }
        if (btn.type != 4 || (i5 = this.leanKey) == 0) {
            touchControls = this;
        } else {
            float f10 = i5 == 45 ? -1.0f : 1.0f;
            String str = f10 < 0.0f ? "‹" : "›";
            touchControls = this;
            touchControls.smallText(canvas, str, btn.x + (f10 * f2 * 1.35f), btn.y + (0.22f * f2), f2 * 0.7f, AS_RED_I, 255, COND, Paint.Align.CENTER);
        }
        if (touchControls.sheetDrawing) {
            return;
        }
        if (touchControls.editing || btn.showLabel) {
            String str2 = btn.label;
            float f11 = btn.x;
            float f12 = btn.y + f2;
            float f13 = f2 * 0.24f;
            touchControls.smallText(canvas, str2, f11, (Math.max(touchControls.unit * 0.019f, f13) * 1.25f) + f12, Math.max(touchControls.unit * 0.019f, f13), AS_TXT, i3 + 80, COND, Paint.Align.CENTER);
        }
    }

    private void drawAmmoSegments(Canvas canvas, Btn btn, float f, int i) {
        Canvas canvas2;
        if (this.hudMag <= 0 || this.hudAmmo < 0) {
            return;
        }
        boolean z = this.fTarget;
        boolean z2 = true;
        boolean z3 = z && this.hudTargetRel == 1;
        boolean z4 = z && this.hudTargetRel == 2;
        float f2 = f * 1.28f;
        float f3 = f * 0.09f;
        this.arcRect.set(btn.x - f2, btn.y - f2, btn.x + f2, btn.y + f2);
        Paint.Cap strokeCap = this.stroke.getStrokeCap();
        this.stroke.setStrokeCap(Paint.Cap.BUTT);
        this.stroke.setStrokeWidth(f3);
        int i2 = z4 ? -7696234 : AS_RED;
        int i3 = this.hudMag;
        int i4 = 255;
        if (i3 <= 60) {
            float f4 = 360.0f / i3;
            int i5 = 0;
            while (i5 < this.hudMag) {
                boolean z5 = i5 < this.hudAmmo ? z2 : false;
                this.stroke.setColor(z5 ? i2 : AS_TXT);
                this.stroke.setAlpha(z5 ? Math.min(i4, i + 70) : Math.round(i * 0.38f));
                canvas.drawArc(this.arcRect, (i5 * f4) - 90.0f, 0.72f * f4, false, this.stroke);
                i5++;
                i2 = i2;
                i4 = i4;
                z2 = true;
            }
            canvas2 = canvas;
        } else {
            int i6 = i2;
            canvas2 = canvas;
            this.stroke.setColor(AS_TXT);
            this.stroke.setAlpha(Math.round(i * 0.22f));
            canvas2.drawCircle(btn.x, btn.y, f2, this.stroke);
            this.stroke.setColor(i6);
            this.stroke.setAlpha(Math.min(255, i + 70));
            canvas2.drawArc(this.arcRect, -90.0f, Math.min(1.0f, this.hudAmmo / this.hudMag) * 360.0f, false, this.stroke);
        }
        if (z3) {
            float f5 = f2 + (1.6f * f3);
            this.stroke.setStrokeWidth(MIN_SZ * f3);
            this.stroke.setColor(AS_RED);
            this.stroke.setAlpha(200);
            canvas2.drawCircle(btn.x, btn.y, f5, this.stroke);
            this.stroke.setStrokeWidth(1.8f * f3);
            this.stroke.setAlpha(60);
            canvas2.drawCircle(btn.x, btn.y, f5 + f3, this.stroke);
        }
        this.stroke.setStrokeCap(strokeCap);
        this.stroke.setStrokeWidth(this.unit * 0.004f);
    }

    private Drawable itemGlyph(String str) {
        String str2;
        if (str.contains("medkit_army")) {
            str2 = "it_medkit_army";
        } else if (str.contains("medkit_sci")) {
            str2 = "it_medkit_sci";
        } else if (str.contains("medkit")) {
            str2 = "it_medkit";
        } else if (str.contains("bandage")) {
            str2 = "bandage";
        } else if (str.contains("antirad")) {
            str2 = "it_antirad";
        } else if (str.contains("vodka")) {
            str2 = "it_vodka";
        } else if (str.contains("energy")) {
            str2 = "it_energy";
        } else if (str.contains("bread")) {
            str2 = "it_bread";
        } else if (str.contains("kolbasa") || str.contains("sausage")) {
            str2 = "it_kolbasa";
        } else {
            str2 = (str.contains("conserv") || str.contains("tushonka") || str.contains("beans")) ? "it_conserva" : "items";
        }
        if (!this.itemGlyphs.containsKey(str2)) {
            this.itemGlyphs.put(str2, glyph("tac_".concat(str2)));
        }
        return this.itemGlyphs.get(str2);
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x0089  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x009b  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00c4  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00d5  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x011c  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x013d  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x01e6  */
    /* JADX WARN: Removed duplicated region for block: B:55:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0157  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0120  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x00d9  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x009f  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x008b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawChip(android.graphics.Canvas r21, ru.stalker.anomaly.TouchControls.Btn r22, int r23) {
        /*
            Method dump skipped, instructions count: 529
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.drawChip(android.graphics.Canvas, ru.stalker.anomaly.TouchControls$Btn, int):void");
    }

    private void drawCard(Canvas canvas, Btn btn, int i) {
        String str;
        int i2;
        int i3;
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        boolean z = !this.editing && this.hudSlot == btn.slot;
        if (!this.editing && btn.slotKnown && btn.slotName.isEmpty()) {
            round = (round * 2) / T_MENU;
        }
        int i4 = round;
        float f = btn.r;
        float f2 = btn.pillW > 0.0f ? btn.pillW : btn.r * 3.83f;
        float f3 = f * 0.39f;
        cutPath(btn.x - f2, btn.y - f, btn.x + f2, btn.y + f, f3);
        this.fill.setColor(z ? AS_RED : AS_EDGE);
        float f4 = i4;
        this.fill.setAlpha(Math.round((z ? 0.95f : MIN_SZ) * f4));
        canvas.drawPath(this.octP, this.fill);
        float max = Math.max(1.5f, 0.065f * f);
        cutPath((btn.x - f2) + max, (btn.y - f) + max, (btn.x + f2) - max, (btn.y + f) - max, f3 - (max * MIN_SZ));
        this.fill.setColor(btn.pointer != -1 ? -14012877 : AS_FILL);
        this.fill.setAlpha(Math.round(f4 * 0.66f));
        canvas.drawPath(this.octP, this.fill);
        float f5 = (btn.x - f2) + (1.45f * f);
        drawGlyph(canvas, glyphFor(btn), f5, btn.y, f * 1.0f, 0.62f * f, z ? AS_TXT : -3551277, i4 + 60);
        String upperCase = this.editing ? btn.label : btn.slotName.isEmpty() ? "—" : btn.slotName.toUpperCase(new Locale("ru"));
        if (this.editing) {
            str = "";
        } else if (z && this.saw) {
            str = fuelPct() + "%";
        } else if (!z || (i2 = this.hudMag) <= 0 || (i3 = this.hudAmmo) < 0) {
            str = btn.slotAmmo;
        } else {
            str = i3 + "/" + i2;
        }
        float f6 = f * 0.66f;
        Typeface typeface = this.txt.getTypeface();
        this.txt.setTypeface(COND);
        this.txt.setTextSize(f6);
        float measureText = (((2.0f * f2) - (3.2f * f)) - (str.isEmpty() ? 0.0f : this.txt.measureText(str))) - (0.8f * f);
        float f7 = f6;
        while (f7 > 0.72f * f6 && this.txt.measureText(upperCase) > measureText) {
            f7 *= 0.94f;
            this.txt.setTextSize(f7);
        }
        while (upperCase.length() > 3 && this.txt.measureText(upperCase) > measureText) {
            upperCase = upperCase.substring(0, upperCase.length() - 2) + "…";
        }
        this.txt.setTypeface(typeface);
        float f8 = f5 + (1.25f * f);
        float f9 = btn.y + (f7 * 0.36f);
        int i5 = z ? AS_TXT : -3551277;
        int i6 = i4 + 80;
        Typeface typeface2 = COND;
        String str2 = str;
        smallText(canvas, upperCase, f8, f9, f7, i5, i6, typeface2, Paint.Align.LEFT);
        if (str2.isEmpty()) {
            return;
        }
        smallText(canvas, str2, (btn.x + f2) - (f * 0.55f), (f6 * 0.36f) + btn.y, f6, z ? AS_RED_I : -3551277, i6, typeface2, Paint.Align.RIGHT);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0032, code lost:
    
        if (r6.equals("ctx_food") == false) goto L11;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private boolean appeared(ru.stalker.anomaly.TouchControls.Btn r6) {
        /*
            r5 = this;
            int r0 = r5.sch
            r1 = 0
            r2 = 3
            if (r0 != r2) goto L5a
            boolean r0 = r5.editing
            if (r0 != 0) goto L5a
            boolean r0 = r5.hudKnown
            if (r0 != 0) goto Lf
            goto L5a
        Lf:
            java.lang.String r6 = baseId(r6)
            r6.hashCode()
            int r0 = r6.hashCode()
            r3 = 1
            r4 = -1
            switch(r0) {
                case -1392688224: goto L4b;
                case -969109085: goto L40;
                case -934641255: goto L35;
                case -157842570: goto L2c;
                case 100526016: goto L21;
                default: goto L1f;
            }
        L1f:
            r2 = r4
            goto L55
        L21:
            java.lang.String r0 = "items"
            boolean r6 = r6.equals(r0)
            if (r6 != 0) goto L2a
            goto L1f
        L2a:
            r2 = 4
            goto L55
        L2c:
            java.lang.String r0 = "ctx_food"
            boolean r6 = r6.equals(r0)
            if (r6 != 0) goto L55
            goto L1f
        L35:
            java.lang.String r0 = "reload"
            boolean r6 = r6.equals(r0)
            if (r6 != 0) goto L3e
            goto L1f
        L3e:
            r2 = 2
            goto L55
        L40:
            java.lang.String r0 = "q_bolt"
            boolean r6 = r6.equals(r0)
            if (r6 != 0) goto L49
            goto L1f
        L49:
            r2 = r3
            goto L55
        L4b:
            java.lang.String r0 = "ctx_energy"
            boolean r6 = r6.equals(r0)
            if (r6 != 0) goto L54
            goto L1f
        L54:
            r2 = r1
        L55:
            switch(r2) {
                case 0: goto L59;
                case 1: goto L59;
                case 2: goto L59;
                case 3: goto L59;
                case 4: goto L59;
                default: goto L58;
            }
        L58:
            return r1
        L59:
            return r3
        L5a:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.appeared(ru.stalker.anomaly.TouchControls$Btn):boolean");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x003b, code lost:
    
        if (r14.equals("ctx_food") == false) goto L11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:86:0x007f, code lost:
    
        if (r0.equals("ctx_food") == false) goto L39;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private boolean ghostShown(ru.stalker.anomaly.TouchControls.Btn r14) {
        /*
            Method dump skipped, instructions count: 328
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.ghostShown(ru.stalker.anomaly.TouchControls$Btn):boolean");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void drawGhost(Canvas canvas, Btn btn, int i) {
        float f;
        int i2;
        float f2;
        TouchControls touchControls;
        float f3;
        Object obj;
        Canvas canvas2;
        int i3;
        int i4;
        int i5;
        char c;
        String str;
        if (btn.type == T_CONTEXT) {
            drawContext(canvas, btn, i);
            return;
        }
        if (btn.pill && "weapons".equals(baseId(btn))) {
            drawWeaponLabel(canvas, btn, i, GH_LINE, MONO);
            return;
        }
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        boolean appeared = appeared(btn);
        boolean z = btn.on || btn.pointer != -1;
        boolean z2 = btn.pointer != -1 || (z && !isToggleType(btn.type));
        boolean z3 = appeared && "items".equals(baseId(btn)) && danger();
        float f4 = btn.r;
        if (z2) {
            f4 *= 0.94f;
        }
        float f5 = f4;
        float max = Math.max(2.0f, 0.036f * f5);
        int i6 = z3 ? GH_HOT : (appeared || z) ? GH_ICE : GH_LINE;
        this.fill.setColor(z3 ? -14153722 : appeared ? -16247788 : INK);
        float f6 = round;
        this.fill.setAlpha(Math.round(((appeared || z2) ? 0.36f : 0.18f) * f6));
        canvas.drawCircle(btn.x, btn.y, f5, this.fill);
        if (z3) {
            this.stroke.setStrokeWidth(4.0f * max);
            this.stroke.setColor(GH_HOT);
            this.stroke.setAlpha(Math.round(0.25f * f6));
            canvas.drawCircle(btn.x, btn.y, (1.5f * max) + f5, this.stroke);
        }
        this.stroke.setStrokeWidth(max);
        this.stroke.setColor(i6);
        this.stroke.setAlpha(Math.round(((appeared || z || z3) ? 0.95f : btn == this.fire ? 0.85f : 0.75f) * f6));
        canvas.drawCircle(btn.x, btn.y, f5, this.stroke);
        if (btn != this.fire || this.editing || this.hudMag <= 0 || this.hudAmmo < 0) {
            f = max;
            i2 = GH_LINE;
            f2 = 1.4f;
        } else {
            float f7 = 1.2f * f5;
            f2 = 1.4f;
            this.arcRect.set(btn.x - f7, btn.y - f7, btn.x + f7, btn.y + f7);
            this.stroke.setStrokeWidth(max * 1.4f);
            this.stroke.setColor(GH_LINE);
            this.stroke.setAlpha(Math.round(0.14f * f6));
            canvas.drawCircle(btn.x, btn.y, f7, this.stroke);
            this.stroke.setColor(GH_ICE);
            this.stroke.setAlpha(Math.min(255, round + BLEED_MIN));
            RectF rectF = this.arcRect;
            float min = Math.min(1.0f, this.hudAmmo / this.hudMag) * 360.0f;
            Paint paint = this.stroke;
            f = max;
            i2 = GH_LINE;
            canvas.drawArc(rectF, -90.0f, min, false, paint);
        }
        if (btn.type == T_STANCE) {
            this.stroke.setStrokeWidth(f);
            this.stroke.setColor(i2);
            this.stroke.setAlpha(Math.round(MIN_SZ * f6));
            float f8 = f5 * 0.2f;
            float f9 = 1.35f * f5;
            float f10 = btn.y - f9;
            float f11 = btn.y + f9;
            float f12 = f8 * 0.8f;
            float f13 = f10 + f12;
            canvas.drawLine(btn.x - f8, f13, btn.x, f10, this.stroke);
            canvas.drawLine(btn.x, f10, btn.x + f8, f13, this.stroke);
            float f14 = f11 - f12;
            canvas.drawLine(btn.x - f8, f14, btn.x, f11, this.stroke);
            canvas.drawLine(btn.x, f11, btn.x + f8, f14, this.stroke);
        }
        String str2 = null;
        Btn suggestItem = (!"items".equals(baseId(btn)) || this.editing) ? null : suggestItem();
        Drawable glyphFor = (suggestItem == null || suggestItem.glyph == null) ? glyphFor(btn) : suggestItem.glyph;
        int i7 = z3 ? -34192 : (appeared || z) ? GH_ICE : i2;
        float f15 = f5 * (btn == this.fire ? 0.38f : 0.42f);
        if (glyphFor == null) {
            touchControls = this;
            f3 = f5;
            obj = "items";
            canvas2 = canvas;
            touchControls.smallText(canvas2, btn.label, btn.x, btn.y + (f3 * 0.12f), Math.max(touchControls.unit * 0.018f, f3 * 0.28f), i7, round + 60, MONO, Paint.Align.CENTER);
        } else {
            float f16 = btn.x;
            boolean z4 = z;
            int i8 = i7;
            float f17 = btn.y;
            int round2 = Math.round(f6 * ((appeared || z4) ? 1.0f : 0.8f)) + 20;
            canvas2 = canvas;
            f3 = f5;
            touchControls = this;
            touchControls.drawGlyph(canvas2, glyphFor, f16, f17, f15, f15, i8, round2);
            obj = "items";
        }
        if (btn.on && touchControls.isToggleType(btn.type)) {
            Paint paint2 = touchControls.fill;
            i3 = GH_ICE;
            paint2.setColor(GH_ICE);
            i4 = 255;
            touchControls.fill.setAlpha(255);
            canvas2.drawCircle(btn.x, (btn.y - f3) - (3.0f * f), 1.3f * f, touchControls.fill);
        } else {
            i3 = GH_ICE;
            i4 = 255;
        }
        if (appeared) {
            String baseId = baseId(btn);
            baseId.hashCode();
            switch (baseId.hashCode()) {
                case -1392688224:
                    if (baseId.equals("ctx_energy")) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case -969109085:
                    if (baseId.equals("q_bolt")) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case -934641255:
                    if (baseId.equals("reload")) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case -157842570:
                    if (baseId.equals("ctx_food")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case 100526016:
                    if (baseId.equals(obj)) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                default:
                    c = 65535;
                    break;
            }
            switch (c) {
                case 0:
                    str2 = "УСТАЛОСТЬ";
                    break;
                case 1:
                    str2 = "АНОМАЛИЯ · " + Math.max(1, Math.round(touchControls.hudAnomaly / 10.0f)) + " М";
                    break;
                case 2:
                    if (touchControls.saw) {
                        str = "ТОПЛИВО " + touchControls.fuelPct() + "%";
                    } else {
                        str = touchControls.hudAmmo + " / " + touchControls.hudMag;
                    }
                    str2 = str;
                    break;
                case 3:
                    str2 = "ГОЛОД";
                    break;
                case SessionHandle.DHT_ANNOUNCE_SSL_TORRENT /* 4 */:
                    str = touchControls.hudBleed >= BLEED_MIN ? "КРОВОТЕЧЕНИЕ" : touchControls.hudRad >= RAD_MIN ? "ОБЛУЧЕНИЕ" : "РАНЕН";
                    str2 = str;
                    break;
            }
        }
        String str3 = (touchControls.sheetDrawing || !(touchControls.editing || btn.showLabel)) ? str2 : btn.label;
        if (str3 != null) {
            int i9 = i3;
            float f18 = btn.x;
            float f19 = btn.y + f3;
            float f20 = touchControls.unit;
            float f21 = f19 + (0.034f * f20);
            float f22 = f20 * 0.019f;
            int i10 = z3 ? -34192 : appeared ? i9 : GH_LINE;
            if (!appeared && !z3) {
                i4 = round + 60;
            }
            touchControls.smallText(canvas2, str3, f18, f21, f22, i10, i4, MONO, Paint.Align.CENTER);
        }
        if (btn.type != 4 || (i5 = touchControls.leanKey) == 0) {
            return;
        }
        float f23 = i5 == 45 ? -1.0f : 1.0f;
        touchControls.smallText(canvas, f23 < 0.0f ? "‹" : "›", btn.x + (f23 * f3 * f2), btn.y + (f3 * 0.22f), f3 * 0.7f, GH_ICE, 255, MONO, Paint.Align.CENTER);
    }

    private void drawWeaponLabel(Canvas canvas, Btn btn, int i, int i2, Typeface typeface) {
        String str;
        String str2;
        int i3;
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        boolean z = this.editing;
        str = "";
        if (z || (i3 = this.hudSlot) <= 0) {
            str2 = z ? "ОРУЖИЕ" : "";
        } else {
            Btn slotBtn = slotBtn(i3);
            StringBuilder sb = new StringBuilder((slotBtn == null || slotBtn.slotName.isEmpty()) ? "" : slotBtn.slotName.toUpperCase(new Locale("ru")));
            if (this.sch == 4 && this.hudFire > 0 && !this.saw) {
                sb.append(" · ");
                sb.append(this.hudFire == 1 ? "ОДИНОЧНЫЙ" : "ОЧЕРЕДЬ");
            }
            if (!this.saw && this.hudAmmo >= 0) {
                sb.append(" · ");
                sb.append(this.hudAmmo);
                int i4 = this.hudMag;
                if (i4 > 0 && this.sch == 4) {
                    str = "/" + i4;
                }
                sb.append(str);
            }
            str2 = sb.toString();
        }
        if (str2.isEmpty()) {
            btn.pillW = btn.r * 2.0f;
            return;
        }
        float f = this.unit * 0.021f;
        Typeface typeface2 = this.txt.getTypeface();
        this.txt.setTypeface(typeface);
        this.txt.setTextSize(f);
        btn.pillW = Math.max(btn.r * 2.0f, (this.txt.measureText(str2) / 2.0f) + (RING_INNER * f));
        this.txt.setTypeface(typeface2);
        if (btn.pointer != -1) {
            this.fill.setColor(INK);
            this.fill.setAlpha(150);
            canvas.drawRoundRect(btn.x - btn.pillW, btn.y - (1.1f * f), btn.x + btn.pillW, btn.y + (0.9f * f), f, f, this.fill);
        }
        smallText(canvas, str2, btn.x, btn.y + (0.36f * f), f, i2, Math.min(255, round + 90), typeface, Paint.Align.CENTER);
    }

    private void drawMarksman(Canvas canvas, Btn btn, int i) {
        float f;
        Canvas canvas2;
        int i2;
        int i3;
        int i4;
        TouchControls touchControls;
        int i5;
        int i6;
        Canvas canvas3;
        int i7;
        if (btn.type == T_CONTEXT) {
            drawContext(canvas, btn, i);
            return;
        }
        if (btn.pill && "weapons".equals(baseId(btn))) {
            drawWeaponLabel(canvas, btn, i, MK_CREAM, MONO);
            return;
        }
        if (btn.pill) {
            drawMarksmanPill(canvas, btn, i);
            return;
        }
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        boolean z = btn.on || btn.pointer != -1;
        boolean z2 = btn.pointer != -1 || (z && !isToggleType(btn.type));
        boolean z3 = btn.items != null && btn.count == 0;
        if (reloadUseless(btn)) {
            z3 = true;
        }
        int i8 = z3 ? (round * 2) / T_MENU : round;
        float f2 = btn.r;
        if (z2) {
            f2 *= 0.94f;
        }
        float f3 = f2;
        boolean z4 = btn.type == 3;
        if (z4 || btn.type == 4) {
            float f4 = (z4 ? 1.23f : 1.18f) * f3;
            this.stroke.setStrokeWidth(f3 * 0.1f);
            this.stroke.setColor(MK_CREAM);
            this.stroke.setAlpha(Math.round(i8 * IDLE_ALPHA));
            Paint.Cap strokeCap = this.stroke.getStrokeCap();
            this.stroke.setStrokeCap(Paint.Cap.BUTT);
            int i9 = z4 ? 60 : 36;
            f = 0.45f;
            this.arcRect.set(btn.x - f4, btn.y - f4, btn.x + f4, btn.y + f4);
            float f5 = 360.0f / i9;
            int i10 = 0;
            while (i10 < i9) {
                canvas.drawArc(this.arcRect, i10 * f5, 0.09f * f5, false, this.stroke);
                i10++;
                strokeCap = strokeCap;
                f4 = f4;
                f5 = f5;
                i9 = i9;
            }
            canvas2 = canvas;
            float f6 = f4;
            i2 = MK_AMB;
            i3 = MK_CREAM;
            this.stroke.setStrokeCap(strokeCap);
            if (z4 && this.relFire) {
                this.stroke.setStrokeWidth(Math.max(2.0f, 0.04f * f3));
                this.stroke.setColor(MK_AMB);
                this.stroke.setAlpha(255);
                canvas2.drawCircle(btn.x, btn.y, f6, this.stroke);
            }
        } else {
            i3 = MK_CREAM;
            f = 0.45f;
            i2 = MK_AMB;
            canvas2 = canvas;
        }
        this.fill.setColor(MK_GLASS);
        float f7 = i8;
        this.fill.setAlpha(Math.round((z2 ? 0.8f : 0.62f) * f7));
        canvas2.drawCircle(btn.x, btn.y, f3, this.fill);
        this.fill.setColor(-12830674);
        this.fill.setAlpha(Math.round(0.32f * f7));
        float f8 = f3 * 0.18f;
        float f9 = f3 * 0.22f;
        canvas2.drawCircle(btn.x - f8, btn.y - f9, 0.62f * f3, this.fill);
        this.stroke.setStrokeWidth(Math.max(1.2f, 0.02f * f3));
        this.stroke.setColor((z || z4) ? i2 : i3);
        this.stroke.setAlpha(Math.round(f7 * ((z || z4) ? 0.7f : 0.35f)));
        canvas2.drawCircle(btn.x, btn.y, f3, this.stroke);
        if (z4 && (!this.saw || !btn.sawLook)) {
            this.stroke.setColor(i2);
            this.stroke.setAlpha(Math.min(255, i8 + 80));
            float f10 = f3 * 0.27f;
            int i11 = 0;
            for (int i12 = 3; i11 < i12; i12 = 3) {
                float f11 = i11;
                float f12 = (btn.y - (0.36f * f3)) + (f11 * f3 * 0.31f);
                float f13 = f10 * (1.0f - (f11 * 0.12f));
                this.stroke.setStrokeWidth(f3 * (0.07f - (f11 * 0.01f)));
                float f14 = f12 + (0.17f * f3);
                canvas.drawLine(btn.x - f13, f14, btn.x, f12, this.stroke);
                canvas.drawLine(btn.x, f12, btn.x + f13, f14, this.stroke);
                i11++;
            }
            canvas3 = canvas;
            touchControls = this;
            i5 = round;
            i6 = i2;
        } else {
            Btn suggestItem = (!"items".equals(baseId(btn)) || this.editing) ? null : suggestItem();
            Drawable glyphFor = (suggestItem == null || suggestItem.glyph == null) ? glyphFor(btn) : suggestItem.glyph;
            int i13 = btn.items != null ? btn.count : suggestItem != null ? suggestItem.count : -1;
            float f15 = f3 * f;
            float f16 = (i13 < 0 || this.editing) ? btn.y : btn.y - (0.1f * f3);
            if (glyphFor != null) {
                float f17 = btn.x;
                int i14 = (z || z4) ? i2 : i3;
                i4 = i13;
                touchControls = this;
                touchControls.drawGlyph(canvas, glyphFor, f17, f16, f15, f15, i14, i8 + 60);
                i5 = round;
                i6 = i2;
            } else {
                i4 = i13;
                touchControls = this;
                i5 = round;
                i6 = i2;
                touchControls.smallText(canvas, btn.label, btn.x, btn.y + (0.12f * f3), Math.max(touchControls.unit * 0.018f, 0.28f * f3), MK_CREAM, i8 + 60, MONO, Paint.Align.CENTER);
            }
            if (i4 < 0 || touchControls.editing) {
                canvas3 = canvas;
            } else {
                canvas3 = canvas;
                touchControls.smallText(canvas3, String.valueOf(Math.min(99, i4)), btn.x, (0.66f * f3) + btn.y, f3 * 0.3f, MK_CREAM, i8 + 80, MONO, Paint.Align.CENTER);
            }
        }
        if (btn.type == 4 && !touchControls.saw) {
            touchControls.drawZoomRail(canvas3, btn, i8);
        }
        if (btn.on && touchControls.isToggleType(btn.type) && btn.type != 4) {
            touchControls.fill.setColor(i6);
            touchControls.fill.setAlpha(255);
            canvas3.drawCircle(btn.x, (btn.y - f3) - f8, 0.06f * f3, touchControls.fill);
        }
        if (btn.type == 4 && (i7 = touchControls.leanKey) != 0) {
            float f18 = i7 == 45 ? -1.0f : 1.0f;
            touchControls.smallText(canvas3, f18 < 0.0f ? "‹" : "›", btn.x + (f18 * f3 * 1.45f), btn.y + f9, f3 * 0.7f, MK_AMB, 255, MONO, Paint.Align.CENTER);
        }
        if (touchControls.sheetDrawing) {
            return;
        }
        if (touchControls.editing || btn.showLabel) {
            String str = btn.label;
            float f19 = btn.x;
            float f20 = btn.y + f3;
            float f21 = touchControls.unit;
            touchControls.smallText(canvas, str, f19, f20 + (0.03f * f21), 0.019f * f21, MK_CREAM, i5 + 80, MONO, Paint.Align.CENTER);
        }
    }

    private void drawMarksmanPill(Canvas canvas, Btn btn, int i) {
        String str;
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        boolean z = btn.on || btn.pointer != -1;
        if (this.editing) {
            str = btn.label;
        } else {
            str = btn.label + " · ДЕРЖАТЬ";
        }
        float f = this.unit * 0.019f;
        Typeface typeface = this.txt.getTypeface();
        Paint paint = this.txt;
        Typeface typeface2 = MONO;
        paint.setTypeface(typeface2);
        this.txt.setTextSize(f);
        btn.pillW = Math.max(btn.r * 1.5f, (this.txt.measureText(str) / 2.0f) + (1.1f * f));
        this.txt.setTypeface(typeface);
        this.fill.setColor(MK_GLASS);
        float f2 = round;
        this.fill.setAlpha(Math.round((z ? 0.8f : RING_INNER) * f2));
        canvas.drawRoundRect(btn.x - btn.pillW, btn.y - btn.r, btn.x + btn.pillW, btn.y + btn.r, btn.r, btn.r, this.fill);
        this.stroke.setStrokeWidth(Math.max(1.2f, btn.r * 0.05f));
        this.stroke.setColor(z ? MK_AMB : MK_CREAM);
        this.stroke.setAlpha(Math.round(f2 * (z ? 0.8f : 0.4f)));
        canvas.drawRoundRect(btn.x - btn.pillW, btn.y - btn.r, btn.x + btn.pillW, btn.y + btn.r, btn.r, btn.r, this.stroke);
        smallText(canvas, str, btn.x, btn.y + (0.36f * f), f, z ? MK_AMB : MK_CREAM, Math.min(255, round + 80), typeface2, Paint.Align.CENTER);
    }

    private void drawZoomRail(Canvas canvas, Btn btn, int i) {
        float f;
        float f2;
        float f3 = btn.y - (btn.r * 3.1f);
        float f4 = btn.y - (btn.r * 1.35f);
        float f5 = this.unit;
        if (f3 < 0.04f * f5) {
            return;
        }
        this.stroke.setStrokeWidth(Math.max(1.0f, f5 * 0.0019f));
        this.stroke.setColor(MK_CREAM);
        float f6 = i;
        this.stroke.setAlpha(Math.round(f6 * IDLE_ALPHA));
        canvas.drawLine(btn.x, f3, btn.x, f4, this.stroke);
        this.stroke.setAlpha(Math.round(RING_INNER * f6));
        for (int i2 = 0; i2 <= 8; i2++) {
            float f7 = f3 + (((f4 - f3) * i2) / 8.0f);
            if (i2 % 2 == 0) {
                f = btn.r;
                f2 = 0.21f;
            } else {
                f = btn.r;
                f2 = 0.13f;
            }
            float f8 = f * f2;
            canvas.drawLine(btn.x - f8, f7, btn.x + f8, f7, this.stroke);
        }
        float max = f4 - ((f4 - f3) * Math.max(0.0f, Math.min(1.0f, this.zoomKnob)));
        float f9 = btn.r * 0.2f;
        this.octP.reset();
        this.octP.moveTo(btn.x, max - f9);
        this.octP.lineTo(btn.x + f9, max);
        this.octP.lineTo(btn.x, max + f9);
        this.octP.lineTo(btn.x - f9, max);
        this.octP.close();
        this.fill.setColor(MK_AMB);
        this.fill.setAlpha(Math.min(255, i + 60));
        canvas.drawPath(this.octP, this.fill);
        float f10 = this.unit * 0.017f;
        smallText(canvas, "×", btn.x + (btn.r * IDLE_ALPHA), f3 + (0.36f * f10), f10, MK_CREAM, Math.round(f6 * 0.7f), MONO, Paint.Align.LEFT);
    }

    private void drawRange(Canvas canvas, int i) {
        int i2;
        if (!this.fRange || this.uiMode || this.editing || this.preview || (i2 = this.hudTargetDist) < 0 || i2 > 30000) {
            return;
        }
        float width = getWidth() / 2.0f;
        float height = getHeight() / 2.0f;
        float f = this.unit * 0.028f;
        String str = Math.max(1, Math.round(this.hudTargetDist / 10.0f)) + " м";
        float f2 = this.unit;
        Typeface typeface = MONO;
        smallText(canvas, str, (0.03f * f2) + width, height - (f2 * 0.012f), f, MK_AMB, 235, typeface, Paint.Align.LEFT);
        int i3 = this.hudTargetRel;
        String str2 = i3 == 1 ? "ВРАГ" : i3 == 2 ? "СВОЙ" : i3 == 3 ? "НЕЙТРАЛ" : null;
        if (str2 != null) {
            float f3 = this.unit;
            smallText(canvas, str2, width + (0.031f * f3), (0.024f * f3) + height, 0.017f * f3, i3 == 1 ? -2072518 : MK_CREAM, 220, typeface, Paint.Align.LEFT);
        }
    }

    private void drawJoyAssault(Canvas canvas, int i, float f, float f2, float f3, float f4, boolean z) {
        this.fill.setColor(AS_FILL);
        this.fill.setAlpha(z ? (i * 2) / T_MENU : i / T_MENU);
        canvas.drawCircle(f, f2, this.joyR, this.fill);
        this.stroke.setStrokeWidth(Math.max(1.5f, this.joyR * 0.02f));
        Paint paint = this.stroke;
        int i2 = AS_EDGE;
        paint.setColor(AS_EDGE);
        float f5 = i;
        this.stroke.setAlpha(Math.round(0.38f * f5));
        canvas.drawCircle(f, f2, this.joyR, this.stroke);
        float f6 = this.joyR * 0.4f;
        octPath(f3, f4, f6);
        Paint paint2 = this.fill;
        if (this.autoRun) {
            i2 = AS_RED;
        }
        paint2.setColor(i2);
        this.fill.setAlpha(Math.round(0.55f * f5) + BLEED_MIN);
        canvas.drawPath(this.octP, this.fill);
        octPath(f3, f4, f6 - Math.max(1.5f, 0.06f * f6));
        this.fill.setColor(AS_FILL);
        this.fill.setAlpha(Math.round(f5 * 0.62f));
        canvas.drawPath(this.octP, this.fill);
    }

    private void drawJoyGhost(Canvas canvas, int i, float f, float f2, float f3, float f4, boolean z) {
        this.stroke.setStrokeWidth(Math.max(1.5f, this.joyR * 0.02f));
        Paint paint = this.stroke;
        int i2 = GH_LINE;
        paint.setColor(GH_LINE);
        float f5 = i;
        this.stroke.setAlpha(Math.round((z ? 0.32f : 0.16f) * f5));
        canvas.drawCircle(f, f2, this.joyR, this.stroke);
        if (z) {
            this.stroke.setAlpha(Math.round(IDLE_ALPHA * f5));
            canvas.drawCircle(f3, f4, this.joyR * 0.33f, this.stroke);
        }
        Paint paint2 = this.fill;
        if (this.autoRun) {
            i2 = GH_ICE;
        }
        paint2.setColor(i2);
        this.fill.setAlpha(Math.round(f5 * 0.3f) + (this.autoRun ? 120 : 0));
        if (z) {
            f = f3;
        }
        if (z) {
            f2 = f4;
        }
        canvas.drawCircle(f, f2, (this.joyR * 0.045f) + 2.0f, this.fill);
    }

    private void drawJoyMarksman(Canvas canvas, int i, float f, float f2, float f3, float f4, boolean z) {
        this.fill.setColor(MK_GLASS);
        this.fill.setAlpha(z ? (i * 2) / T_MENU : i / T_JOY);
        canvas.drawCircle(f, f2, this.joyR, this.fill);
        float f5 = this.joyR * 0.97f;
        this.arcRect.set(f - f5, f2 - f5, f + f5, f5 + f2);
        Paint.Cap strokeCap = this.stroke.getStrokeCap();
        this.stroke.setStrokeCap(Paint.Cap.BUTT);
        this.stroke.setStrokeWidth(this.joyR * 0.1f);
        this.stroke.setColor(MK_CREAM);
        float f6 = i;
        this.stroke.setAlpha(Math.round(0.38f * f6));
        for (int i2 = 0; i2 < 48; i2++) {
            canvas.drawArc(this.arcRect, i2 * 7.5f, 0.75f, false, this.stroke);
        }
        this.stroke.setStrokeCap(strokeCap);
        this.stroke.setStrokeWidth(1.2f);
        this.stroke.setAlpha(Math.round(0.25f * f6));
        canvas.drawCircle(f, f2, this.joyR * 1.04f, this.stroke);
        this.fill.setColor(MK_GLASS);
        this.fill.setAlpha(Math.round(0.62f * f6) + 30);
        canvas.drawCircle(f3, f4, this.joyR * 0.37f, this.fill);
        this.stroke.setColor(MK_CREAM);
        this.stroke.setAlpha(Math.round(f6 * 0.35f));
        canvas.drawCircle(f3, f4, this.joyR * 0.37f, this.stroke);
        this.fill.setColor(MK_AMB);
        this.fill.setAlpha(255);
        canvas.drawCircle(f3, f4, (this.joyR * 0.045f) + 1.5f, this.fill);
    }

    private Btn curtainItem(int i) {
        String str;
        if (i < T_JOY) {
            str = CURTAIN_IN[i];
        } else {
            int i2 = i - T_JOY;
            String[] strArr = CURTAIN_OUT;
            str = i2 < strArr.length ? strArr[i2] : null;
        }
        if (str == null) {
            return null;
        }
        return byId(str);
    }

    private boolean curtainDown(int i, float f, float f2) {
        if (this.sch != 3 || !this.fCurtain || this.curtainPointer != -1 || this.editing || f2 > this.unit * 0.2f || Math.abs(f - (getWidth() / 2.0f)) > getWidth() * 0.2f) {
            return false;
        }
        this.curtainPointer = i;
        this.curtainDownY = f2;
        this.curtainOpen = false;
        this.curtainSel = -1;
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x0087  */
    /* JADX WARN: Removed duplicated region for block: B:26:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void curtainMove(float r6, float r7) {
        /*
            r5 = this;
            boolean r0 = r5.curtainOpen
            if (r0 != 0) goto L1b
            float r0 = r5.curtainDownY
            float r0 = r7 - r0
            float r1 = r5.unit
            r2 = 1028443341(0x3d4ccccd, float:0.05)
            float r1 = r1 * r2
            int r0 = (r0 > r1 ? 1 : (r0 == r1 ? 0 : -1))
            if (r0 >= 0) goto L14
            goto L8f
        L14:
            r0 = 1
            r5.curtainOpen = r0
            r0 = 3
            r5.performHapticFeedback(r0)
        L1b:
            int r0 = r5.getWidth()
            float r0 = (float) r0
            r1 = 1073741824(0x40000000, float:2.0)
            float r0 = r0 / r1
            float r6 = r6 - r0
            double r0 = (double) r6
            double r6 = (double) r7
            double r2 = java.lang.Math.hypot(r0, r6)
            float r2 = (float) r2
            double r6 = java.lang.Math.atan2(r6, r0)
            double r6 = java.lang.Math.toDegrees(r6)
            r0 = 4618441417868443648(0x4018000000000000, double:6.0)
            int r0 = (r6 > r0 ? 1 : (r6 == r0 ? 0 : -1))
            r1 = -1
            if (r0 < 0) goto L78
            r3 = 4640326097307697152(0x4065c00000000000, double:174.0)
            int r0 = (r6 > r3 ? 1 : (r6 == r3 ? 0 : -1))
            if (r0 > 0) goto L78
            r3 = 4640114991075164160(0x4065000000000000, double:168.0)
            double r3 = r3 - r6
            r6 = 4628011567076605952(0x403a000000000000, double:26.0)
            double r3 = r3 / r6
            int r6 = (int) r3
            r7 = 5
            int r6 = java.lang.Math.min(r7, r6)
            r7 = 0
            int r6 = java.lang.Math.max(r7, r6)
            float r7 = r5.unit
            r0 = 1042536202(0x3e23d70a, float:0.16)
            float r0 = r0 * r7
            int r0 = (r2 > r0 ? 1 : (r2 == r0 ? 0 : -1))
            r3 = 1054112481(0x3ed47ae1, float:0.415)
            if (r0 < 0) goto L68
            float r0 = r7 * r3
            int r0 = (r2 > r0 ? 1 : (r2 == r0 ? 0 : -1))
            if (r0 > 0) goto L68
            goto L79
        L68:
            float r3 = r3 * r7
            int r0 = (r2 > r3 ? 1 : (r2 == r3 ? 0 : -1))
            if (r0 <= 0) goto L78
            r0 = 1060320051(0x3f333333, float:0.7)
            float r7 = r7 * r0
            int r7 = (r2 > r7 ? 1 : (r2 == r7 ? 0 : -1))
            if (r7 > 0) goto L78
            int r6 = r6 + 6
            goto L79
        L78:
            r6 = r1
        L79:
            if (r6 < 0) goto L82
            ru.stalker.anomaly.TouchControls$Btn r7 = r5.curtainItem(r6)
            if (r7 != 0) goto L82
            goto L83
        L82:
            r1 = r6
        L83:
            int r6 = r5.curtainSel
            if (r1 == r6) goto L8f
            r5.curtainSel = r1
            if (r1 < 0) goto L8f
            r6 = 4
            r5.performHapticFeedback(r6)
        L8f:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.curtainMove(float, float):void");
    }

    private void curtainUp() {
        int i;
        Btn curtainItem = (!this.curtainOpen || (i = this.curtainSel) < 0) ? null : curtainItem(i);
        this.curtainPointer = -1;
        this.curtainOpen = false;
        this.curtainSel = -1;
        if (curtainItem != null && curtainItem.contents != null) {
            openWheel(curtainItem, true);
        } else if (curtainItem != null && curtainItem.key != 0) {
            tapKey(curtainItem.key);
        }
        invalidate();
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x0127  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x016c A[LOOP:1: B:37:0x016a->B:38:0x016c, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:43:0x019f A[LOOP:2: B:41:0x019c->B:43:0x019f, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x01c9 A[EDGE_INSN: B:44:0x01c9->B:45:0x01c9 BREAK  A[LOOP:2: B:41:0x019c->B:43:0x019f], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x01cd  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x014e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawCurtain(android.graphics.Canvas r25, int r26) {
        /*
            Method dump skipped, instructions count: 660
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.drawCurtain(android.graphics.Canvas, int):void");
    }

    /* JADX WARN: Code restructure failed: missing block: B:165:0x03c3, code lost:
    
        if (r37.type != ru.stalker.anomaly.TouchControls.T_ASSIST) goto L199;
     */
    /* JADX WARN: Removed duplicated region for block: B:203:0x04a2  */
    /* JADX WARN: Removed duplicated region for block: B:206:0x0515  */
    /* JADX WARN: Removed duplicated region for block: B:209:0x0536  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x053a  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x0519  */
    /* JADX WARN: Removed duplicated region for block: B:213:0x04a5  */
    /* JADX WARN: Removed duplicated region for block: B:216:0x0564  */
    /* JADX WARN: Removed duplicated region for block: B:223:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawTac(android.graphics.Canvas r36, ru.stalker.anomaly.TouchControls.Btn r37, int r38) {
        /*
            Method dump skipped, instructions count: 1455
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.drawTac(android.graphics.Canvas, ru.stalker.anomaly.TouchControls$Btn, int):void");
    }

    private void drawContext(Canvas canvas, Btn btn, int i) {
        int i2;
        float f;
        int i3;
        String str;
        TouchControls touchControls;
        Canvas canvas2;
        boolean contextShown = contextShown(btn);
        float min = Math.min(1.0f, (SystemClock.uptimeMillis() - this.hudActionT) / 200.0f);
        if (!this.hudKnown || this.editing) {
            min = 1.0f;
        } else if (!contextShown) {
            min = 1.0f - min;
        }
        if (this.actionAlways && !this.editing && btn.pointer == -1) {
            min = Math.max(min, this.hudAction.isEmpty() ? 0.55f : 1.0f);
        }
        if (min <= 0.01f) {
            btn.pillW = 0.0f;
            return;
        }
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        int round2 = Math.round(Math.min(255, round + 60) * min);
        String upperCase = (!this.carrying || this.editing) ? (this.editing || this.hudAction.isEmpty()) ? btn.label : this.hudAction.toUpperCase(new Locale("ru")) : "ОТПУСТИТЬ";
        float f2 = btn.r;
        float f3 = 0.95f * f2;
        float f4 = 0.62f * f2;
        this.txt.setTextSize(Math.max(this.unit * 0.024f, f4));
        float measureText = this.txt.measureText(upperCase);
        float f5 = f2 * IDLE_ALPHA;
        float f6 = ((((f4 * 2.0f) + f5) + measureText) + (0.9f * f2)) / 2.0f;
        btn.pillW = f6;
        boolean z = btn.pointer != -1;
        int i4 = this.sch;
        int i5 = i4 == 2 ? AS_EDGE : i4 == 3 ? GH_ICE : i4 == 4 ? MK_AMB : ACC;
        this.fill.setColor(z ? 3813138 : INK);
        this.fill.setAlpha(Math.round((z ? 230 : 175) * min * Math.max(RING_INNER, round / 255.0f)));
        Paint paint = this.stroke;
        float f7 = this.unit * 0.004f;
        int i6 = this.sch;
        paint.setStrokeWidth(Math.max(f7, ((i6 == 3 || i6 == 4) ? 0.035f : 0.06f) * f2));
        this.stroke.setColor(i5);
        this.stroke.setAlpha(round2);
        if (this.sch == 2) {
            i2 = i5;
            cutPath(btn.x - f6, btn.y - f3, btn.x + f6, btn.y + f3, f3 * 0.42f);
            canvas.drawPath(this.octP, this.fill);
            canvas.drawPath(this.octP, this.stroke);
            str = upperCase;
            f = f2;
            touchControls = this;
            canvas2 = canvas;
            i3 = 2;
        } else {
            i2 = i5;
            f = f2;
            i3 = 2;
            str = upperCase;
            touchControls = this;
            canvas.drawRoundRect(btn.x - f6, btn.y - f3, btn.x + f6, btn.y + f3, f3, f3, this.fill);
            canvas2 = canvas;
            canvas2.drawRoundRect(btn.x - f6, btn.y - f3, btn.x + f6, btn.y + f3, f3, f3, touchControls.stroke);
        }
        float f8 = (btn.x - f6) + f5 + f4;
        Drawable drawable = btn.glyph;
        int i7 = AS_TXT;
        if (drawable != null) {
            btn.glyph.setBounds(Math.round(f8 - f4), Math.round(btn.y - f4), Math.round(f8 + f4), Math.round(btn.y + f4));
            btn.glyph.setTint(touchControls.sch == i3 ? AS_TXT : i2);
            btn.glyph.setAlpha(round2);
            btn.glyph.draw(canvas2);
        }
        Paint paint2 = touchControls.txt;
        if (z) {
            i7 = i2;
        } else if (touchControls.sch != i3) {
            i7 = CREAM;
        }
        paint2.setColor(i7);
        touchControls.txt.setAlpha(round2);
        Paint.Align textAlign = touchControls.txt.getTextAlign();
        touchControls.txt.setTextAlign(Paint.Align.LEFT);
        canvas2.drawText(Lang.t(str), f8 + f4 + (f * 0.35f), btn.y + (touchControls.txt.getTextSize() * 0.36f), touchControls.txt);
        touchControls.txt.setTextAlign(textAlign);
    }

    private void noteActivity() {
        this.lastActivity = SystemClock.uptimeMillis();
        this.h.removeCallbacks(this.idleAnim);
        this.h.postDelayed(this.idleAnim, (this.sch == 3 && this.fFade) ? 3000L : IDLE_MS);
    }

    private float idleFactor() {
        boolean z = this.sch == 3 && this.fFade;
        long uptimeMillis = (SystemClock.uptimeMillis() - this.lastActivity) - (z ? 3000L : IDLE_MS);
        if (this.preview || uptimeMillis <= 0 || this.wheel != null || this.autoRun || this.curtainOpen) {
            return 1.0f;
        }
        return 1.0f - ((1.0f - (z ? 0.2f : IDLE_ALPHA)) * Math.min(1.0f, uptimeMillis / 500.0f));
    }

    private void drawTacJoy(Canvas canvas, int i, float f, float f2, float f3, float f4, boolean z) {
        int i2 = this.sch;
        if (i2 == 2) {
            drawJoyAssault(canvas, i, f, f2, f3, f4, z);
            return;
        }
        if (i2 == 3) {
            drawJoyGhost(canvas, i, f, f2, f3, f4, z);
            return;
        }
        if (i2 == 4) {
            drawJoyMarksman(canvas, i, f, f2, f3, f4, z);
            return;
        }
        float max = Math.max(this.unit * 0.0035f, this.joyR * 0.03f);
        this.fill.setColor(INK);
        this.fill.setAlpha(z ? (i * 2) / T_MENU : i / 4);
        canvas.drawCircle(f, f2, this.joyR, this.fill);
        this.stroke.setStrokeWidth(max);
        Paint paint = this.stroke;
        int i3 = CREAM;
        paint.setColor(CREAM);
        float f5 = i;
        this.stroke.setAlpha(Math.round(0.7f * f5));
        canvas.drawCircle(f, f2, this.joyR, this.stroke);
        for (int i4 = 0; i4 < 8; i4++) {
            double d = (i4 * 3.141592653589793d) / 4.0d;
            float cos = (float) Math.cos(d);
            float sin = (float) Math.sin(d);
            float f6 = i4 % 2 == 0 ? 0.86f : 0.92f;
            float f7 = this.joyR;
            canvas.drawLine((cos * f7 * f6) + f, f2 + (sin * f7 * f6), (cos * f7) + f, f2 + (sin * f7), this.stroke);
        }
        if (z) {
            this.stroke.setAlpha(Math.round(f5 * (this.analogWalk ? RING_INNER : 0.25f)));
            this.stroke.setColor(this.analogWalk ? ACC : CREAM);
            canvas.drawCircle(f, f2, this.joyR * 0.62f, this.stroke);
        }
        Paint paint2 = this.fill;
        if (this.autoRun) {
            i3 = ACC;
        }
        paint2.setColor(i3);
        this.fill.setAlpha(Math.min(255, i + 30));
        canvas.drawCircle(f3, f4, this.joyR * 0.3f, this.fill);
        this.stroke.setColor(ACC);
        this.stroke.setAlpha(Math.min(255, i + 60));
        canvas.drawCircle(f3, f4, this.joyR * 0.3f, this.stroke);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String opLabel(int i) {
        return "Непрозрачность: " + i + "%" + (i == 0 ? " — невидимая, но нажимается" : "");
    }

    void tuneSelected() {
        final Btn btn = this.sel;
        if (btn == null || btn == this.joy || this.bar == null) {
            return;
        }
        Context context = getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int round = Math.round(this.unit * 0.04f);
        linearLayout.setPadding(round, round / 2, round, 0);
        final TextView textView = new TextView(context);
        textView.setTextColor(CREAM);
        textView.setText(opLabel(Math.round(btn.op * 100.0f)));
        SeekBar seekBar = new SeekBar(context);
        seekBar.setMax(100);
        seekBar.setProgress(Math.round(btn.op * 100.0f));
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ru.stalker.anomaly.TouchControls.7
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                btn.op = i / 100.0f;
                textView.setText(TouchControls.opLabel(i));
                TouchControls.this.invalidate();
            }
        });
        linearLayout.addView(textView);
        linearLayout.addView(seekBar);
        if (btn.icon != null || btn.glyph != null) {
            CheckBox checkBox = new CheckBox(context);
            checkBox.setText("Подпись под кнопкой");
            checkBox.setTextColor(CREAM);
            checkBox.setChecked(btn.showLabel);
            checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda21
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    TouchControls.this.m1767lambda$tuneSelected$4$rustalkeranomalyTouchControls(btn, compoundButton, z);
                }
            });
            linearLayout.addView(checkBox);
        }
        AlertDialog.Builder positiveButton = new Lang.Builder(context, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(btn.title != null ? btn.title : btn.label).setView(linearLayout).setPositiveButton("Готово", (DialogInterface.OnClickListener) null);
        if (btn.contents != null) {
            positiveButton.setNeutralButton(btn.type == T_WHEEL ? "Что в колесе…" : "Что в меню…", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda22
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    TouchControls.this.m1768lambda$tuneSelected$5$rustalkeranomalyTouchControls(btn, dialogInterface, i);
                }
            });
        }
        if (isModKey(btn)) {
            TextView textView2 = new TextView(context);
            textView2.setTextColor(CREAM);
            textView2.setText("Подпись кнопки (клавиша сейчас: " + keyName(btn.key) + ")");
            final EditText editText = new EditText(context);
            editText.setSingleLine(true);
            editText.setText(btn.label);
            editText.setTextColor(-1);
            editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(T_WHEEL)});
            linearLayout.addView(textView2);
            linearLayout.addView(editText);
            positiveButton.setPositiveButton("Готово", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda23
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    TouchControls.this.m1769lambda$tuneSelected$6$rustalkeranomalyTouchControls(editText, btn, dialogInterface, i);
                }
            });
            positiveButton.setNeutralButton("Клавиша…", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda24
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    TouchControls.this.m1770lambda$tuneSelected$7$rustalkeranomalyTouchControls(btn, dialogInterface, i);
                }
            });
        }
        AlertDialog alertDialog = this.editDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        this.editDialog = positiveButton.show();
    }

    /* renamed from: lambda$tuneSelected$4$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1767lambda$tuneSelected$4$rustalkeranomalyTouchControls(Btn btn, CompoundButton compoundButton, boolean z) {
        btn.showLabel = z;
        invalidate();
    }

    /* renamed from: lambda$tuneSelected$5$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1768lambda$tuneSelected$5$rustalkeranomalyTouchControls(Btn btn, DialogInterface dialogInterface, int i) {
        chooseContents(btn);
    }

    /* renamed from: lambda$tuneSelected$6$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1769lambda$tuneSelected$6$rustalkeranomalyTouchControls(EditText editText, Btn btn, DialogInterface dialogInterface, int i) {
        String trim = editText.getText().toString().replace(';', ' ').trim();
        if (trim.isEmpty() || trim.equals(btn.label)) {
            return;
        }
        pushUndo();
        btn.label = trim.toUpperCase(Locale.ROOT);
        invalidate();
    }

    /* renamed from: lambda$tuneSelected$7$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1770lambda$tuneSelected$7$rustalkeranomalyTouchControls(Btn btn, DialogInterface dialogInterface, int i) {
        chooseModKey(btn);
    }

    private void chooseContents(final Btn btn) {
        final ArrayList arrayList = new ArrayList();
        boolean z = btn.type != T_WHEEL || "items".equals(baseId(btn));
        for (Btn btn2 : this.buttons) {
            if (btn2.copyOf == null && !btn2.id.equals("medkit")) {
                String str = btn2.items;
                if (!z) {
                    if (str == null && btn2.type != 2 && btn2.type != 0) {
                    }
                    arrayList.add(btn2);
                } else if (str != null) {
                    arrayList.add(btn2);
                }
            }
        }
        int size = arrayList.size();
        String[] strArr = new String[size];
        final boolean[] zArr = new boolean[arrayList.size()];
        List asList = Arrays.asList(btn.contents);
        for (int i = 0; i < size; i++) {
            strArr[i] = ((Btn) arrayList.get(i)).title != null ? ((Btn) arrayList.get(i)).title : ((Btn) arrayList.get(i)).label;
            zArr[i] = asList.contains(((Btn) arrayList.get(i)).id);
        }
        this.editDialog = new Lang.Builder(getContext(), android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Что показывать: " + btn.label).setMultiChoiceItems(strArr, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(DialogInterface dialogInterface, int i2, boolean z2) {
                TouchControls.lambda$chooseContents$8(zArr, dialogInterface, i2, z2);
            }
        }).setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda9
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                TouchControls.lambda$chooseContents$9(zArr, arrayList, btn, dialogInterface, i2);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    static /* synthetic */ void lambda$chooseContents$8(boolean[] zArr, DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    static /* synthetic */ void lambda$chooseContents$9(boolean[] zArr, List list, Btn btn, DialogInterface dialogInterface, int i) {
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < zArr.length; i2++) {
            if (zArr[i2]) {
                arrayList.add(((Btn) list.get(i2)).id);
            }
        }
        btn.contents = (String[]) arrayList.toArray(new String[0]);
    }

    static AtomicFile layoutFile(Context context, int i, boolean z) {
        return new AtomicFile(new File(context.getDir("files_anomaly", 0), SCHEME_FILES[Math.max(0, Math.min(r1.length - 1, i))] + ".txt"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Btn byId(String str) {
        if (this.joy.id.equals(str)) {
            return this.joy;
        }
        for (Btn btn : this.buttons) {
            if (btn.id.equals(str)) {
                return btn;
            }
        }
        return null;
    }

    private void loadLayout() {
        resetState();
        ArrayList arrayList = new ArrayList();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(layoutFile(getContext(), this.sch, false).openRead(), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    } else {
                        arrayList.add(readLine);
                    }
                } finally {
                }
            }
            bufferedReader.close();
        } catch (Exception unused) {
        }
        applyLayoutLines(arrayList);
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x00ad A[Catch: Exception -> 0x0127, TryCatch #0 {Exception -> 0x0127, blocks: (B:3:0x0002, B:4:0x0006, B:6:0x000c, B:8:0x0021, B:10:0x002d, B:12:0x0035, B:14:0x0041, B:16:0x0045, B:17:0x004a, B:19:0x004d, B:22:0x0058, B:24:0x0061, B:26:0x0065, B:30:0x006d, B:32:0x0088, B:35:0x0090, B:37:0x00ad, B:38:0x00c8, B:40:0x00cd, B:42:0x00d1, B:44:0x00d9, B:45:0x00e4, B:46:0x00dc, B:47:0x00e6, B:50:0x00ec, B:52:0x00f9, B:54:0x0101, B:55:0x0109, B:57:0x010e, B:59:0x011a, B:60:0x0122), top: B:2:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x00d9 A[Catch: Exception -> 0x0127, TryCatch #0 {Exception -> 0x0127, blocks: (B:3:0x0002, B:4:0x0006, B:6:0x000c, B:8:0x0021, B:10:0x002d, B:12:0x0035, B:14:0x0041, B:16:0x0045, B:17:0x004a, B:19:0x004d, B:22:0x0058, B:24:0x0061, B:26:0x0065, B:30:0x006d, B:32:0x0088, B:35:0x0090, B:37:0x00ad, B:38:0x00c8, B:40:0x00cd, B:42:0x00d1, B:44:0x00d9, B:45:0x00e4, B:46:0x00dc, B:47:0x00e6, B:50:0x00ec, B:52:0x00f9, B:54:0x0101, B:55:0x0109, B:57:0x010e, B:59:0x011a, B:60:0x0122), top: B:2:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00dc A[Catch: Exception -> 0x0127, TryCatch #0 {Exception -> 0x0127, blocks: (B:3:0x0002, B:4:0x0006, B:6:0x000c, B:8:0x0021, B:10:0x002d, B:12:0x0035, B:14:0x0041, B:16:0x0045, B:17:0x004a, B:19:0x004d, B:22:0x0058, B:24:0x0061, B:26:0x0065, B:30:0x006d, B:32:0x0088, B:35:0x0090, B:37:0x00ad, B:38:0x00c8, B:40:0x00cd, B:42:0x00d1, B:44:0x00d9, B:45:0x00e4, B:46:0x00dc, B:47:0x00e6, B:50:0x00ec, B:52:0x00f9, B:54:0x0101, B:55:0x0109, B:57:0x010e, B:59:0x011a, B:60:0x0122), top: B:2:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00ec A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0006 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void applyLayoutLines(java.util.List<java.lang.String> r9) {
        /*
            Method dump skipped, instructions count: 296
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.applyLayoutLines(java.util.List):void");
    }

    private String layoutText() {
        StringBuilder sb = new StringBuilder();
        ArrayList<Btn> arrayList = new ArrayList(this.buttons);
        arrayList.add(this.joy);
        for (Btn btn : arrayList) {
            boolean z = isModKey(btn) && !(btn.key == btn.defKey && btn.label.equals(btn.defLabel));
            Locale locale = Locale.ROOT;
            String str = btn.id;
            Integer valueOf = Integer.valueOf(btn.visible ? 1 : 0);
            Float valueOf2 = Float.valueOf(btn.moved ? btn.cx : -1.0f);
            Float valueOf3 = Float.valueOf(btn.moved ? btn.cy : -1.0f);
            Float valueOf4 = Float.valueOf(btn.sz);
            Float valueOf5 = Float.valueOf(btn.op);
            Integer valueOf6 = Integer.valueOf(btn.showLabel ? 1 : 0);
            String str2 = "";
            String join = btn.contents != null ? String.join(",", btn.contents) : "";
            if (z) {
                str2 = ";" + btn.key + ";" + btn.label.replace(';', ' ').replace('\n', ' ');
            }
            sb.append(String.format(locale, "%s;%d;%.4f;%.4f;%.3f;%.2f;%d;%s%s%n", str, valueOf, valueOf2, valueOf3, valueOf4, valueOf5, valueOf6, join, str2));
        }
        return sb.toString();
    }

    void setEditBackdrop(Bitmap bitmap) {
        this.editBackdrop = bitmap;
        invalidate();
    }

    private void pushUndo() {
        String layoutText = layoutText();
        if (layoutText.equals(this.undo.peek())) {
            return;
        }
        this.undo.push(layoutText);
        while (this.undo.size() > BLEED_MIN) {
            this.undo.removeLast();
        }
    }

    boolean canUndo() {
        return !this.undo.isEmpty();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void undoEdit() {
        if (this.undo.isEmpty() || this.bar == null) {
            return;
        }
        String pop = this.undo.pop();
        Btn btn = this.sel;
        String str = btn != null ? btn.id : null;
        resetState();
        applyLayoutLines(Arrays.asList(pop.split("\n")));
        layoutAll();
        Btn byId = str != null ? byId(str) : null;
        this.sel = byId;
        if (byId != null && !byId.visible) {
            this.sel = null;
        }
        this.pinchPointer = -1;
        this.dragPointer = -1;
        this.bar.update();
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void cycleSelectedOpacity() {
        if (this.sel == null || this.bar == null) {
            return;
        }
        pushUndo();
        float f = this.sel.op;
        Btn btn = this.sel;
        float f2 = 1.0f;
        if (btn == this.joy) {
            if (f > 0.85f) {
                f2 = 0.7f;
            } else if (f > 0.55f) {
                f2 = 0.4f;
            }
            btn.op = f2;
        } else {
            if (f > 0.85f) {
                f2 = 0.7f;
            } else if (f > 0.55f) {
                f2 = 0.4f;
            } else if (f > 0.2f) {
                f2 = 0.0f;
            }
            btn.op = f2;
        }
        this.bar.update();
        invalidate();
    }

    int selectedOpacity() {
        Btn btn = this.sel;
        if (btn == null) {
            return 100;
        }
        return Math.round(btn.op * 100.0f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void toggleSelectedLabel() {
        Btn btn = this.sel;
        if (btn == null || btn == this.joy || this.bar == null) {
            return;
        }
        pushUndo();
        this.sel.showLabel = !r0.showLabel;
        this.bar.update();
        invalidate();
    }

    boolean selectedLabel() {
        Btn btn = this.sel;
        return btn != null && btn.showLabel;
    }

    boolean selectedHasContents() {
        Btn btn = this.sel;
        return (btn == null || btn.contents == null) ? false : true;
    }

    boolean selectedIsModKey() {
        return isModKey(this.sel);
    }

    String selectedKeyName() {
        if (isModKey(this.sel)) {
            return keyName(this.sel.key);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void chooseSelectedKey() {
        if (isModKey(this.sel)) {
            chooseModKey(this.sel);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void renameSelected() {
        if (isModKey(this.sel)) {
            tuneSelected();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void chooseSelectedContents() {
        Btn btn = this.sel;
        if (btn == null || btn.contents == null) {
            return;
        }
        pushUndo();
        chooseContents(this.sel);
    }

    int selectedSizePct() {
        Btn btn = this.sel;
        if (btn == null) {
            return 100;
        }
        return Math.round(btn.sz * 100.0f);
    }

    boolean snapEnabled() {
        if (this.snapOn == null) {
            this.snapOn = Boolean.valueOf(getContext().getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_SNAP, true));
        }
        return this.snapOn.booleanValue();
    }

    void toggleSnap() {
        this.snapOn = Boolean.valueOf(!snapEnabled());
        getContext().getSharedPreferences("launcher_anomaly", 4).edit().putBoolean(PREF_SNAP, this.snapOn.booleanValue()).apply();
    }

    /* JADX WARN: Code restructure failed: missing block: B:64:0x0102, code lost:
    
        if ((r6 >= 0.0f) != (r18.guideY >= 0.0f)) goto L55;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void moveSnapped(ru.stalker.anomaly.TouchControls.Btn r19, float r20, float r21) {
        /*
            Method dump skipped, instructions count: 278
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.moveSnapped(ru.stalker.anomaly.TouchControls$Btn, float, float):void");
    }

    private boolean saveLayout() {
        FileOutputStream fileOutputStream;
        String layoutText = layoutText();
        AtomicFile layoutFile = layoutFile(getContext(), this.sch, false);
        try {
            fileOutputStream = layoutFile.startWrite();
            try {
                fileOutputStream.write(layoutText.getBytes(StandardCharsets.UTF_8));
                layoutFile.finishWrite(fileOutputStream);
                return true;
            } catch (Exception unused) {
                if (fileOutputStream != null) {
                    layoutFile.failWrite(fileOutputStream);
                }
                return false;
            }
        } catch (Exception unused2) {
            fileOutputStream = null;
        }
    }

    private void resetState() {
        removeCopies();
        for (Btn btn : this.buttons) {
            btn.visible = btn.defVisible;
            btn.moved = false;
            btn.sz = 1.0f;
            btn.op = 1.0f;
            btn.showLabel = false;
            btn.contents = btn.defContents;
            if (isModKey(btn)) {
                btn.key = btn.defKey;
                btn.label = btn.defLabel;
                modTitle(btn);
            }
        }
        this.esc.visible = true;
        this.joy.moved = false;
        this.joy.sz = 1.0f;
        this.joy.op = 1.0f;
    }

    boolean isCutscene() {
        return this.cutscene;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean updateHud() {
        boolean z;
        int i;
        int i2;
        try {
            String nativeHudState = GameActivity.nativeHudState();
            if (nativeHudState == null) {
                return false;
            }
            this.hudKnown = true;
            String[] split = nativeHudState.split("\n", -1);
            String trim = split.length > 0 ? split[0].trim() : "";
            int parseInt = split.length > 1 ? parseInt(split[1], -1) : -1;
            int parseInt2 = split.length > 2 ? parseInt(split[2], 0) : 0;
            int parseInt3 = split.length > 3 ? parseInt(split[3], 0) : 0;
            int parseInt4 = split.length > 4 ? parseInt(split[4], 1000) : 1000;
            int parseInt5 = split.length > T_MENU ? parseInt(split[T_MENU], 0) : 0;
            int parseInt6 = split.length > T_JOY ? parseInt(split[T_JOY], 0) : 0;
            int parseInt7 = split.length > 8 ? parseInt(split[8], -1) : -1;
            int parseInt8 = split.length > T_ITEM ? parseInt(split[T_ITEM], -1) : -1;
            if (parseInt8 != this.zoomCaps) {
                this.zoomCaps = parseInt8;
                invalidate();
            }
            if (parseInt7 >= 0) {
                this.thirdPerson = parseInt7 == 1;
            }
            Btn btn = this.viewBtn;
            if (btn != null) {
                boolean z2 = btn.on;
                boolean z3 = this.thirdPerson;
                if (z2 != z3) {
                    this.viewBtn.on = z3;
                    invalidate();
                }
            }
            int parseInt9 = split.length > T_RUN ? parseInt(split[T_RUN], 0) : 0;
            int parseInt10 = split.length > T_GYRO ? parseInt(split[T_GYRO], -1) : -1;
            int parseInt11 = split.length > T_ASSIST ? parseInt(split[T_ASSIST], -1) : -1;
            int parseInt12 = split.length > T_WHEEL ? parseInt(split[T_WHEEL], 0) : 0;
            boolean z4 = false;
            int parseInt13 = split.length > T_CONTEXT ? parseInt(split[T_CONTEXT], -1) : -1;
            int parseInt14 = split.length > T_ZOOM ? parseInt(split[T_ZOOM], 1000) : 1000;
            int i3 = parseInt2;
            String str = split.length > T_VIEW ? split[T_VIEW] : "";
            boolean z5 = split.length > T_CARD && "1".equals(split[T_CARD].trim());
            if (z5 != this.cutscene) {
                this.cutscene = z5;
                if (z5) {
                    releaseAll();
                }
                z4 = true;
            }
            if (parseInt9 != this.hudTargetRel || parseInt11 / T_MENU != this.hudAnomaly / T_MENU || parseInt12 != this.hudFire || parseInt13 / 20 != this.hudSatiety / 20 || parseInt14 / 50 != this.hudPower / 50 || !str.equals(this.hudQslots) || (this.sch == 4 && parseInt10 / T_MENU != this.hudTargetDist / T_MENU)) {
                z4 = true;
            }
            this.hudTargetRel = parseInt9;
            this.hudTargetDist = parseInt10;
            this.hudAnomaly = parseInt11;
            this.hudFire = parseInt12;
            this.hudSatiety = parseInt13;
            this.hudPower = parseInt14;
            this.hudQslots = str;
            if (this.vibro && this.hudKnownHp) {
                int i4 = this.hudHealth;
                if (parseInt4 < i4 - 8) {
                    buzz(Math.min(140, ((i4 - parseInt4) / 3) + 35), 220);
                }
            }
            this.hudKnownHp = true;
            if (parseInt4 != this.hudHealth || parseInt5 != this.hudBleed || parseInt6 != this.hudRad) {
                this.hudHealth = parseInt4;
                this.hudBleed = parseInt5;
                this.hudRad = parseInt6;
                z4 = true;
            }
            if (trim.equals(this.hudAction)) {
                z = z4;
            } else {
                if (trim.isEmpty() != this.hudAction.isEmpty()) {
                    this.hudActionT = SystemClock.uptimeMillis();
                    this.h.removeCallbacks(this.fadeAnim);
                    this.h.post(this.fadeAnim);
                    if (!trim.isEmpty()) {
                        performHapticFeedback(4);
                    }
                }
                this.hudAction = trim;
                z = true;
            }
            if (this.vibro && parseInt3 == this.hudSlot && parseInt >= 0 && parseInt < (i2 = this.hudAmmo) && i2 - parseInt <= BLEED_MIN) {
                buzz(22, 150);
            }
            if (parseInt == this.hudAmmo) {
                i = i3;
                if (i == this.hudMag && parseInt3 == this.hudSlot) {
                    return z;
                }
            } else {
                i = i3;
            }
            this.hudAmmo = parseInt;
            this.hudMag = i;
            this.hudSlot = parseInt3;
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    private static int parseInt(String str, int i) {
        try {
            return Integer.parseInt(str.trim());
        } catch (Exception unused) {
            return i;
        }
    }

    private Btn suggestItem() {
        Btn have;
        Btn have2;
        Btn have3;
        if (this.tac && this.hudKnown) {
            if (this.hudBleed >= BLEED_MIN && (have3 = have("bandage")) != null) {
                return have3;
            }
            if (this.hudRad >= RAD_MIN && (have2 = have("it_antirad")) != null) {
                return have2;
            }
            if (this.hudHealth <= HEALTH_LOW || this.hudBleed >= BLEED_MIN) {
                String[] strArr = {"it_medkit", "it_medkit_army", "it_medkit_sci"};
                for (int i = 0; i < 3; i++) {
                    Btn have4 = have(strArr[i]);
                    if (have4 != null) {
                        return have4;
                    }
                }
            }
            if (this.hudRad >= RAD_MIN && (have = have("it_vodka")) != null) {
                return have;
            }
        }
        return null;
    }

    private Btn have(String str) {
        Btn byId = byId(str);
        if (byId == null || byId.count <= 0) {
            return null;
        }
        return byId;
    }

    private boolean danger() {
        if (this.tac && this.hudKnown) {
            return this.hudBleed >= BLEED_MIN || this.hudRad >= RAD_MIN || this.hudHealth <= HEALTH_DANGER;
        }
        return false;
    }

    /* renamed from: lambda$new$11$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1751lambda$new$11$rustalkeranomalyTouchControls() {
        Btn btn = this.ctxBtn;
        if (btn == null || !btn.on) {
            return;
        }
        this.ctxLongFired = true;
        keyDown(59);
        tapKey(this.ctxBtn.key);
        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.keyUp(59);
            }
        }, 140L);
        this.carrying = true;
        performHapticFeedback(0);
        invalidate();
    }

    private boolean contextShown(Btn btn) {
        return (!this.editing && this.hudKnown && this.hudAction.isEmpty() && btn.pointer == -1 && !this.carrying) ? false : true;
    }

    private boolean contextTouchable(Btn btn) {
        return this.actionAlways || contextShown(btn);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncSprint() {
        try {
            int nativeSprintState = GameActivity.nativeSprintState();
            if ((this.autoRun || this.edgeSprint) && (nativeSprintState & 1) == 0 && (nativeSprintState & 4) != 0) {
                long uptimeMillis = SystemClock.uptimeMillis();
                if (uptimeMillis > this.sprintRetry) {
                    this.sprintRetry = uptimeMillis + 450;
                    setSprint(true);
                }
            }
            if (nativeSprintState != this.sprintState) {
                this.sprintState = nativeSprintState;
                invalidate();
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncAim() {
        Btn btn = this.aim;
        if (btn == null || !btn.on) {
            return;
        }
        try {
            int nativeWeaponZoom = GameActivity.nativeWeaponZoom();
            long uptimeMillis = SystemClock.uptimeMillis();
            if (nativeWeaponZoom == 0) {
                this.aim.on = false;
                mouseUp(2);
                syncSiblings(this.aim);
                invalidate();
                return;
            }
            if (nativeWeaponZoom != 2 || uptimeMillis <= this.aimRetry) {
                return;
            }
            this.aimRetry = uptimeMillis + 600;
            mouseUp(2);
            this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda34
                @Override // java.lang.Runnable
                public final void run() {
                    TouchControls.this.m1766lambda$syncAim$12$rustalkeranomalyTouchControls();
                }
            }, 60L);
        } catch (Throwable unused) {
        }
    }

    /* renamed from: lambda$syncAim$12$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1766lambda$syncAim$12$rustalkeranomalyTouchControls() {
        if (this.aim.on) {
            mouseDown(2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void keyDown(int i) {
        int down = KeyBinds.down(i);
        if (KeyBinds.isConsole(down)) {
            return;
        }
        SDLActivity.onNativeKeyDown(down);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void keyUp(int i) {
        int up = KeyBinds.up(i);
        if (KeyBinds.isConsole(up)) {
            return;
        }
        SDLActivity.onNativeKeyUp(up);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tapKey(final int i) {
        keyDown(i);
        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.keyUp(i);
            }
        }, 60L);
    }

    void shoulderTrigger(boolean z, boolean z2) {
        int i = z ? 1 : 2;
        if (z2) {
            mouseDown(i);
        } else {
            mouseUp(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mouseDown(int i) {
        if (i == 1) {
            this.lastPressAt = SystemClock.uptimeMillis();
        }
        int i2 = i | this.mouseState;
        this.mouseState = i2;
        SDLActivity.onNativeMouse(i2, 0, 0.0f, 0.0f, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mouseUp(int i) {
        int i2 = this.mouseState;
        if ((i2 & i) == 0) {
            return;
        }
        int i3 = (~i) & i2;
        this.mouseState = i3;
        SDLActivity.onNativeMouse(i3, 1, 0.0f, 0.0f, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mouseMove(float f, float f2) {
        float f3 = this.lookRemX + f;
        this.lookRemX = f3;
        float f4 = this.lookRemY + f2;
        this.lookRemY = f4;
        int i = (int) f3;
        int i2 = (int) f4;
        if (i == 0 && i2 == 0) {
            return;
        }
        float f5 = i;
        this.lookRemX = f3 - f5;
        float f6 = i2;
        this.lookRemY = f4 - f6;
        SDLActivity.onNativeMouse(0, 2, f5, f6, true);
    }

    private void setCursor(float f, float f2) {
        try {
            GameActivity.nativeTouchCursor(f / getWidth(), f2 / getHeight());
        } catch (Throwable unused) {
        }
        SDLActivity.onNativeMouse(0, 2, 1.0f, 0.0f, true);
    }

    void releaseAll() {
        this.h.removeCallbacks(this.runLockRun);
        this.h.removeCallbacks(this.uiPress);
        this.h.removeCallbacks(this.uiLongPress);
        this.h.removeCallbacks(this.menuLongPress);
        this.h.removeCallbacks(this.deferredClick);
        this.h.removeCallbacks(this.deferredRelease);
        this.clickPending = false;
        if (this.kW) {
            keyUp(51);
        }
        if (this.kA) {
            keyUp(29);
        }
        if (this.kS) {
            keyUp(47);
        }
        if (this.kD) {
            keyUp(32);
        }
        this.kD = false;
        this.kS = false;
        this.kA = false;
        this.kW = false;
        this.autoRun = false;
        if (this.analogWalk) {
            this.analogWalk = false;
            keyUp(59);
        }
        stopLean();
        closePopup();
        closeWheel();
        this.h.removeCallbacks(this.quickRun);
        this.h.removeCallbacks(this.relFireAdsRun);
        if (this.quickStage == 2) {
            mouseUp(1);
        }
        this.quickStage = 0;
        this.quickBtn = null;
        this.relFireAds = false;
        this.relFire = false;
        this.curtainPointer = -1;
        this.curtainOpen = false;
        this.curtainSel = -1;
        int i = this.tiltKey;
        if (i != 0) {
            keyUp(i);
            this.tiltKey = 0;
        }
        for (Btn btn : this.buttons) {
            if (btn.on && (btn.type == 0 || btn.type == 1 || btn.type == T_STANCE)) {
                keyUp(btn.key);
            }
            if (isCrouch(btn) && btn.on) {
                setLowCrouch(false);
            }
            btn.on = false;
            btn.pointer = -1;
        }
        this.uiBack.on = false;
        this.uiBack.pointer = -1;
        mouseUp(1);
        mouseUp(2);
        this.uiSecond = -1;
        this.uiPointer = -1;
        this.lookPointer = -1;
        this.joyPointer = -1;
        this.uiLong = false;
        this.uiMoved = false;
        this.uiScrolling = false;
        this.uiPressed = false;
        float f = this.joy.x;
        this.joyX = f;
        this.joyBaseX = f;
        float f2 = this.joy.y;
        this.joyY = f2;
        this.joyBaseY = f2;
        invalidate();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if ((this.cutscene && !this.uiMode && !this.editing) || this.preview) {
            return false;
        }
        if (this.editing) {
            editTouch(motionEvent);
        } else if (this.uiMode) {
            uiTouch(motionEvent);
        } else {
            if (this.loading) {
                if (motionEvent.getActionMasked() == 1) {
                    mouseDown(1);
                    this.h.postDelayed(this.deferredRelease, 40L);
                }
                return true;
            }
            if (!padMode()) {
                gameTouch(motionEvent);
            }
        }
        return true;
    }

    private long pressDelay() {
        return Math.max(50L, (this.lastPressAt + 280) - SystemClock.uptimeMillis());
    }

    /* renamed from: lambda$new$14$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1752lambda$new$14$rustalkeranomalyTouchControls() {
        mouseUp(1);
    }

    /* renamed from: lambda$new$15$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1753lambda$new$15$rustalkeranomalyTouchControls() {
        this.clickPending = false;
        mouseDown(1);
        this.h.postDelayed(this.deferredRelease, 40L);
    }

    private void flushDeferredClick() {
        if (this.clickPending) {
            this.h.removeCallbacks(this.deferredClick);
            this.deferredClick.run();
        }
        this.h.removeCallbacks(this.deferredRelease);
        mouseUp(1);
    }

    /* renamed from: lambda$new$16$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1754lambda$new$16$rustalkeranomalyTouchControls() {
        if (this.uiPointer == -1 && this.uiPressed) {
            return;
        }
        this.uiPressed = true;
        mouseDown(1);
    }

    /* renamed from: lambda$new$18$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1756lambda$new$18$rustalkeranomalyTouchControls() {
        if (this.uiPointer == -1 || this.uiMoved || this.uiScrolling) {
            return;
        }
        this.uiLong = true;
        mouseUp(1);
        this.uiPressed = false;
        performHapticFeedback(0);
        mouseDown(2);
        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                TouchControls.this.m1755lambda$new$17$rustalkeranomalyTouchControls();
            }
        }, 60L);
    }

    /* renamed from: lambda$new$17$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1755lambda$new$17$rustalkeranomalyTouchControls() {
        mouseUp(2);
    }

    private void uiTouch(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        int pointerId = motionEvent.getPointerId(actionIndex);
        if (this.uiBack.pointer != -1) {
            if (actionMasked == 1 || actionMasked == 3 || (actionMasked == T_JOY && pointerId == this.uiBack.pointer)) {
                this.uiBack.pointer = -1;
                this.uiBack.on = false;
                invalidate();
                return;
            }
            return;
        }
        if (this.uiRelative && pdaTouch(motionEvent, actionMasked, actionIndex, pointerId)) {
            return;
        }
        if (actionMasked == 0) {
            uiDown(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex), pointerId);
            return;
        }
        if (actionMasked == 1) {
            if (pointerId == this.uiPointer) {
                uiUp(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex), false);
            }
            this.uiSecond = -1;
            return;
        }
        if (actionMasked != 2) {
            if (actionMasked == 3) {
                if (this.uiPointer != -1) {
                    uiUp(0.0f, 0.0f, true);
                }
                this.uiSecond = -1;
                return;
            }
            if (actionMasked != T_MENU) {
                if (actionMasked != T_JOY) {
                    return;
                }
                if (pointerId == this.uiSecond) {
                    this.uiSecond = -1;
                    return;
                } else {
                    if (pointerId == this.uiPointer) {
                        uiUp(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex), false);
                        return;
                    }
                    return;
                }
            }
            if (this.uiPointer == -1) {
                uiDown(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex), pointerId);
                return;
            }
            if (this.uiSecond == -1) {
                this.uiSecond = pointerId;
                this.uiScrolling = true;
                this.scrollAcc = 0.0f;
                this.h.removeCallbacks(this.uiPress);
                this.h.removeCallbacks(this.uiLongPress);
                mouseUp(1);
                this.uiPressed = false;
                return;
            }
            return;
        }
        int findPointerIndex = motionEvent.findPointerIndex(this.uiPointer);
        if (findPointerIndex < 0) {
            return;
        }
        float x = motionEvent.getX(findPointerIndex);
        float y = motionEvent.getY(findPointerIndex);
        if (this.uiScrolling) {
            this.scrollAcc += y - this.uiLastY;
            float f = this.unit * 0.06f;
            while (Math.abs(this.scrollAcc) >= f) {
                float f2 = this.scrollAcc > 0.0f ? 1.0f : -1.0f;
                SDLActivity.onNativeMouse(0, 8, 0.0f, f2, false);
                this.scrollAcc -= f2 * f;
            }
            this.uiLastX = x;
            this.uiLastY = y;
            return;
        }
        if (!this.uiMoved && !this.uiLong && Math.hypot(x - this.uiDownX, y - this.uiDownY) > this.unit * 0.025f) {
            this.uiMoved = true;
            this.h.removeCallbacks(this.uiLongPress);
            if (!this.uiPressed && !this.uiRelative) {
                this.h.removeCallbacks(this.uiPress);
                this.uiPressed = true;
                mouseDown(1);
            }
        }
        if (this.uiMoved && (x != this.uiLastX || y != this.uiLastY)) {
            try {
                GameActivity.nativeTouchCursor(x / getWidth(), y / getHeight());
            } catch (Throwable unused) {
            }
            if (!this.uiRelative) {
                mouseMove(x - this.uiLastX, y - this.uiLastY);
            }
        }
        this.uiLastX = x;
        this.uiLastY = y;
    }

    private static boolean pdaKeep(Btn btn) {
        String baseId = baseId(btn);
        if (btn.visible) {
            return "fire".equals(baseId) || "reload".equals(baseId);
        }
        return false;
    }

    private boolean pdaTouch(MotionEvent motionEvent, int i, int i2, int i3) {
        if (i != 0) {
            if (i != 1) {
                if (i == 2) {
                    int i4 = this.joyPointer;
                    int findPointerIndex = i4 != -1 ? motionEvent.findPointerIndex(i4) : -1;
                    if (findPointerIndex >= 0) {
                        this.joyX = motionEvent.getX(findPointerIndex);
                        this.joyY = motionEvent.getY(findPointerIndex);
                        updateJoy();
                        invalidate();
                    }
                    return false;
                }
                if (i != 3) {
                    if (i != T_MENU) {
                        if (i != T_JOY) {
                            return false;
                        }
                    }
                }
            }
            boolean z = false;
            for (Btn btn : this.buttons) {
                if (btn.pointer != -1 && (i == 3 || btn.pointer == i3)) {
                    if (btn.type == 3) {
                        mouseUp(1);
                    }
                    btn.pointer = -1;
                    btn.on = false;
                    z = true;
                }
            }
            int i5 = this.joyPointer;
            if (i5 != -1 && (i == 3 || i5 == i3)) {
                this.joyPointer = -1;
                float f = this.joy.x;
                this.joyX = f;
                this.joyBaseX = f;
                float f2 = this.joy.y;
                this.joyY = f2;
                this.joyBaseY = f2;
                updateJoy();
                z = true;
            }
            if (z) {
                invalidate();
            }
            return (!z || i == 3 || i3 == this.uiPointer) ? false : true;
        }
        float x = motionEvent.getX(i2);
        float y = motionEvent.getY(i2);
        if (this.uiBack.hit(x, y)) {
            return false;
        }
        for (int size = this.buttons.size() - 1; size >= 0; size--) {
            Btn btn2 = this.buttons.get(size);
            if (pdaKeep(btn2) && btn2.pointer == -1 && btn2.hit(x, y)) {
                btn2.pointer = i3;
                btn2.on = true;
                performHapticFeedback(1);
                if (btn2.type == 3) {
                    flushDeferredClick();
                    mouseDown(1);
                } else {
                    tapKey(btn2.key);
                }
                invalidate();
                return true;
            }
        }
        if (this.joyPointer != -1 || joyHidden() || Math.hypot(x - this.joy.x, y - this.joy.y) >= this.joy.r * 1.5f) {
            return false;
        }
        this.joyPointer = i3;
        this.joyBaseX = this.joy.x;
        this.joyBaseY = this.joy.y;
        this.joyX = x;
        this.joyY = y;
        updateJoy();
        invalidate();
        return true;
    }

    private void drawPdaControls(Canvas canvas, int i) {
        TouchControls touchControls;
        Canvas canvas2;
        int i2;
        if (joyHidden()) {
            touchControls = this;
            canvas2 = canvas;
            i2 = i;
        } else {
            float f = this.joyX;
            float f2 = this.joyY;
            float f3 = f - this.joyBaseX;
            float f4 = f2 - this.joyBaseY;
            float hypot = (float) Math.hypot(f3, f4);
            float f5 = this.joyR;
            if (hypot > f5) {
                f = this.joyBaseX + ((f3 / hypot) * f5);
                f2 = this.joyBaseY + ((f4 / hypot) * f5);
            }
            float f6 = f;
            float f7 = f2;
            if (this.tac) {
                touchControls = this;
                canvas2 = canvas;
                i2 = i;
                touchControls.drawTacJoy(canvas2, i2, this.joyBaseX, this.joyBaseY, f6, f7, this.joyPointer != -1);
            } else {
                touchControls = this;
                canvas2 = canvas;
                i2 = i;
                touchControls.fill.setColor(16777215);
                touchControls.fill.setAlpha(touchControls.joyPointer != -1 ? i2 / 3 : i2 / T_JOY);
                canvas2.drawCircle(touchControls.joyBaseX, touchControls.joyBaseY, touchControls.joyR, touchControls.fill);
                touchControls.stroke.setColor(16777215);
                touchControls.stroke.setAlpha(i2);
                canvas2.drawCircle(touchControls.joyBaseX, touchControls.joyBaseY, touchControls.joyR, touchControls.stroke);
                touchControls.fill.setColor(14725168);
                touchControls.fill.setAlpha(i2);
                canvas2.drawCircle(f6, f7, touchControls.joyR * 0.42f, touchControls.fill);
            }
        }
        for (Btn btn : touchControls.buttons) {
            if (pdaKeep(btn)) {
                if (touchControls.tac) {
                    drawTac(canvas2, btn, i2);
                } else {
                    drawButton(canvas2, btn, i2);
                }
            }
        }
    }

    private void drawFirstLoad(Canvas canvas) {
        Canvas canvas2 = canvas;
        int color = this.txt.getColor();
        float textSize = this.txt.getTextSize();
        float width = getWidth() / 2.0f;
        float height = getHeight() * 0.84f;
        this.txt.setShadowLayer(this.unit * 0.012f, 0.0f, 0.0f, -16777216);
        this.txt.setColor(-858424);
        this.txt.setTextSize(this.unit * 0.036f);
        canvas2.drawText("ИДЁТ ЗАГРУЗКА — НЕ ЗАКРЫВАЙТЕ ИГРУ", width, height, this.txt);
        this.txt.setColor(-3554642);
        this.txt.setTextSize(this.unit * 0.027f);
        String[] strArr = FIRST_LOAD_STAGES;
        int i = 1;
        int max = Math.max(0, Math.min(strArr.length - 1, this.firstLoadStage));
        canvas2.drawText(strArr[max], width, (this.unit * 0.05f) + height, this.txt);
        if (max > 0) {
            float f = this.unit;
            float f2 = 0.069f * f;
            float f3 = height + (f * 0.067f);
            float length = width - (((strArr.length - 1) * f2) / 2.0f);
            int color2 = this.fill.getColor();
            while (i < FIRST_LOAD_STAGES.length) {
                this.fill.setColor(i == max ? -858424 : i < max ? -5861275 : -2075507912);
                float f4 = length + f2;
                float f5 = this.unit;
                float f6 = f3;
                canvas2.drawRect(length, f6, f4 - (0.009f * f5), (f5 * 0.007f) + f3, this.fill);
                i++;
                canvas2 = canvas;
                f3 = f6;
                length = f4;
            }
            this.fill.setColor(color2);
        }
        this.txt.clearShadowLayer();
        this.txt.setColor(color);
        this.txt.setTextSize(textSize);
    }

    private void placeUiKeys() {
        this.uiKeys.r = this.uiBack.r * 0.8f;
        this.uiKeys.x = this.uiBack.x;
        this.uiKeys.y = this.uiBack.y + (this.uiBack.r * 1.3f) + (this.uiKeys.r * 1.5f);
    }

    private void chooseUiKey() {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Btn btn : this.buttons) {
            if (btn.copyOf == null && btn.id.startsWith("modkey_")) {
                arrayList.add(Integer.valueOf(btn.key));
                arrayList2.add("Своя кнопка «" + btn.label + "» — " + keyName(btn.key));
            }
        }
        for (int i : MOD_KEY_CHOICES) {
            arrayList.add(Integer.valueOf(i));
            arrayList2.add(keyName(i));
        }
        Context context = getContext();
        float f = getResources().getDisplayMetrics().density;
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        float f2 = f * 14.0f;
        float f3 = 10.0f * f;
        linearLayout2.setPadding(Math.round(f2), Math.round(f3), Math.round(f2), Math.round(f3));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-233565168);
        gradientDrawable.setCornerRadius(f3);
        gradientDrawable.setStroke(Math.round(f), 1441589210);
        linearLayout2.setBackground(gradientDrawable);
        TextView textView = new TextView(context);
        textView.setText("Какую клавишу нажать в игре");
        textView.setTextColor(-858424);
        textView.setTextSize(16.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView);
        TextView textView2 = new TextView(context);
        textView2.setText("Сначала коснитесь в игре действия, которое назначаете, потом выберите клавишу");
        textView2.setTextColor(-5659759);
        textView2.setTextSize(12.0f);
        float f4 = 6.0f * f;
        textView2.setPadding(0, Math.round(2.0f * f), 0, Math.round(f4));
        linearLayout2.addView(textView2);
        linearLayout2.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        final PopupWindow popupWindow = new PopupWindow((View) linearLayout2, Math.round(Math.min(getWidth() * RING_INNER, 460.0f * f)), Math.round(getHeight() * 0.86f), false);
        popupWindow.setOutsideTouchable(true);
        popupWindow.setBackgroundDrawable(new ColorDrawable(0));
        for (int i2 = 0; i2 < arrayList2.size(); i2++) {
            final int intValue = ((Integer) arrayList.get(i2)).intValue();
            TextView textView3 = new TextView(context);
            textView3.setText((CharSequence) arrayList2.get(i2));
            textView3.setTextColor(CREAM);
            textView3.setTextSize(15.0f);
            float f5 = 9.0f * f;
            textView3.setPadding(Math.round(f4), Math.round(f5), Math.round(f4), Math.round(f5));
            textView3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    TouchControls.this.m1750lambda$chooseUiKey$21$rustalkeranomalyTouchControls(popupWindow, intValue, view);
                }
            });
            linearLayout.addView(textView3);
        }
        TextView textView4 = new TextView(context);
        textView4.setText("ОТМЕНА");
        textView4.setTextColor(-5659759);
        textView4.setTextSize(14.0f);
        textView4.setTypeface(Typeface.DEFAULT_BOLD);
        textView4.setGravity(8388613);
        textView4.setPadding(0, Math.round(f * 8.0f), Math.round(f4), 0);
        textView4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                popupWindow.dismiss();
            }
        });
        linearLayout2.addView(textView4);
        popupWindow.showAtLocation(this, T_QUICK, 0, 0);
    }

    /* renamed from: lambda$chooseUiKey$21$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1750lambda$chooseUiKey$21$rustalkeranomalyTouchControls(PopupWindow popupWindow, final int i, View view) {
        popupWindow.dismiss();
        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                SDLActivity.onNativeKeyDown(i);
            }
        }, 150L);
        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                SDLActivity.onNativeKeyUp(i);
            }
        }, 230L);
    }

    private void uiDown(float f, float f2, int i) {
        if (uiKeysShown()) {
            placeUiKeys();
            if (this.uiKeys.hit(f, f2)) {
                performHapticFeedback(1);
                chooseUiKey();
                return;
            }
        }
        if (this.uiBack.hit(f, f2)) {
            this.uiBack.pointer = i;
            this.uiBack.on = true;
            performHapticFeedback(1);
            tapKey(this.uiBack.key);
            invalidate();
            return;
        }
        flushDeferredClick();
        this.uiPointer = i;
        this.uiSecond = -1;
        this.uiLastX = f;
        this.uiDownX = f;
        this.uiLastY = f2;
        this.uiDownY = f2;
        long uptimeMillis = SystemClock.uptimeMillis();
        this.uiDownTime = uptimeMillis;
        boolean z = false;
        this.uiScrolling = false;
        this.uiLong = false;
        this.uiMoved = false;
        this.uiPressed = false;
        if (this.uiRelative) {
            try {
                GameActivity.nativeTouchCursor(f / getWidth(), f2 / getHeight());
            } catch (Throwable unused) {
            }
            this.h.postDelayed(this.uiLongPress, 550L);
            return;
        }
        if (uptimeMillis - this.lastTapUp < SAW_HOLD_MS && Math.hypot(f - this.lastTapX, f2 - this.lastTapY) < this.unit * 0.05f) {
            z = true;
        }
        setCursor(f, f2);
        if (z) {
            this.uiPressed = true;
            mouseDown(1);
        } else {
            this.h.postDelayed(this.uiPress, pressDelay());
        }
        this.h.postDelayed(this.uiLongPress, 550L);
    }

    private void uiUp(float f, float f2, boolean z) {
        this.h.removeCallbacks(this.uiLongPress);
        boolean z2 = this.uiMoved;
        boolean z3 = (z2 || this.uiLong || this.uiScrolling) ? false : true;
        this.uiPointer = -1;
        this.uiSecond = -1;
        if (z) {
            this.h.removeCallbacks(this.uiPress);
            mouseUp(1);
            this.uiScrolling = false;
            this.uiPressed = false;
            return;
        }
        if (this.uiScrolling || this.uiLong) {
            this.h.removeCallbacks(this.uiPress);
            mouseUp(1);
            this.uiScrolling = false;
            this.uiPressed = false;
            return;
        }
        if (this.uiRelative) {
            if (z3) {
                this.clickPending = true;
                this.h.postDelayed(this.deferredClick, pressDelay());
            }
            this.uiPressed = false;
            return;
        }
        if (!this.uiPressed) {
            this.h.removeCallbacks(this.uiPress);
            this.clickPending = true;
            this.h.postDelayed(this.deferredClick, pressDelay());
        } else if (z2) {
            setCursor(f, f2);
            this.h.postDelayed(this.deferredRelease, 60L);
        } else {
            mouseUp(1);
        }
        this.uiPressed = false;
        if (z3) {
            this.lastTapUp = SystemClock.uptimeMillis();
            this.lastTapX = f;
            this.lastTapY = f2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:112:0x01a2  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void gameTouch(android.view.MotionEvent r14) {
        /*
            Method dump skipped, instructions count: 864
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.gameTouch(android.view.MotionEvent):void");
    }

    private boolean aimLookMove(int i, float f, float f2) {
        Btn btn;
        Iterator<Btn> it = this.buttons.iterator();
        while (true) {
            if (!it.hasNext()) {
                btn = null;
                break;
            }
            btn = it.next();
            if (btn.type == 4 && btn.pointer == i) {
                break;
            }
        }
        if (btn == null) {
            return false;
        }
        if (!this.aimLookActive) {
            float f3 = f - this.aimDownX;
            float f4 = f2 - this.aimZoomY;
            float f5 = (f3 * f3) + (f4 * f4);
            float f6 = this.FIRE_LOOK_SLOP;
            if (f5 < f6 * f6) {
                return true;
            }
            this.aimLookActive = true;
            this.aimLookX = f;
            this.aimLookY = f2;
            return true;
        }
        float max = ((this.lookSens * 1.1f) * 1080.0f) / Math.max(1.0f, this.unit);
        mouseMove((f - this.aimLookX) * max, (f2 - this.aimLookY) * max);
        this.aimLookX = f;
        this.aimLookY = f2;
        return true;
    }

    private boolean zoomCheck(int i, float f, float f2) {
        Btn btn;
        Iterator<Btn> it = this.buttons.iterator();
        while (true) {
            if (!it.hasNext()) {
                btn = null;
                break;
            }
            btn = it.next();
            if (btn.type == 4 && btn.pointer == i) {
                break;
            }
        }
        if (btn != null && (btn.on || this.aimWasOn)) {
            float f3 = f2 - this.aimZoomY;
            if (!this.aimZoomed && Math.abs(f - this.aimDownX) > Math.abs(f3)) {
                return false;
            }
            float f4 = btn.r * MIN_SZ;
            if (Math.abs(f3) < f4) {
                return this.aimZoomed;
            }
            if (!btn.on) {
                if (this.aimLeaned || SystemClock.uptimeMillis() - this.aimDownT > SAW_HOLD_MS) {
                    return false;
                }
                btn.on = true;
                mouseDown(2);
                syncSiblings(btn);
                this.aimLeaned = true;
                invalidate();
            }
            try {
                if (GameActivity.nativeWeaponZoom() != 1) {
                    return this.aimZoomed;
                }
                int i2 = f3 < 0.0f ? 1 : -1;
                int abs = (int) (Math.abs(f3) / f4);
                for (int i3 = 0; i3 < abs; i3++) {
                    SDLActivity.onNativeMouse(0, 8, 0.0f, i2, false);
                }
                this.zoomKnob = Math.max(0.0f, Math.min(1.0f, this.zoomKnob + (i2 * abs * 0.125f)));
                this.aimZoomY += (-i2) * abs * f4;
                this.aimZoomed = true;
                this.aimLeaned = true;
                return true;
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    private boolean leanCheck(int i, float f) {
        Btn btn;
        Iterator<Btn> it = this.buttons.iterator();
        while (true) {
            if (!it.hasNext()) {
                btn = null;
                break;
            }
            btn = it.next();
            if (btn.type == 4 && btn.pointer == i) {
                break;
            }
        }
        int i2 = 0;
        if (btn == null) {
            return false;
        }
        float f2 = f - this.aimDownX;
        int i3 = this.leanKey;
        if (f2 < (-btn.r) * 0.75f) {
            i2 = 45;
        } else if (f2 > btn.r * 0.75f) {
            i2 = 33;
        } else if (Math.abs(f2) >= btn.r * 0.4f) {
            i2 = i3;
        }
        int i4 = this.leanKey;
        if (i2 != i4) {
            if (i4 != 0) {
                keyUp(i4);
            }
            if (i2 != 0) {
                keyDown(i2);
                performHapticFeedback(4);
                if (!this.aimLeaned && btn.on != this.aimWasOn && SystemClock.uptimeMillis() - this.aimDownT < SAW_HOLD_MS) {
                    btn.on = this.aimWasOn;
                    if (btn.on) {
                        mouseDown(2);
                    } else {
                        mouseUp(2);
                    }
                    syncSiblings(btn);
                }
                this.aimLeaned = true;
            }
            this.leanKey = i2;
            invalidate();
        }
        return true;
    }

    private void stopLean() {
        int i = this.leanKey;
        if (i != 0) {
            keyUp(i);
            this.leanKey = 0;
            invalidate();
        }
    }

    private void unoverlapNew() {
        int width = getWidth();
        int height = getHeight();
        if (width == 0) {
            return;
        }
        for (Btn btn : this.buttons) {
            if (btn.visible && !btn.moved && "view".equals(baseId(btn)) && !freeAt(btn, btn.x, btn.y)) {
                float f = btn.r * 2.2f;
                boolean z = false;
                for (int i = 1; i <= 4 && !z; i++) {
                    int i2 = 0;
                    while (true) {
                        int i3 = i * 8;
                        if (i2 < i3 && !z) {
                            double d = (i2 * 6.283185307179586d) / i3;
                            float f2 = i;
                            float cos = btn.x + (((float) Math.cos(d)) * f * f2);
                            float sin = btn.y + (((float) Math.sin(d)) * f * f2);
                            if (cos >= btn.r && sin >= btn.r && cos <= width - btn.r && sin <= height - btn.r && freeAt(btn, cos, sin)) {
                                btn.x = cos;
                                btn.y = sin;
                                z = true;
                            }
                            i2++;
                        }
                    }
                }
            }
        }
    }

    private boolean freeAt(Btn btn, float f, float f2) {
        if (Math.hypot(f - this.joy.x, f2 - this.joy.y) < this.joy.r + btn.r) {
            return false;
        }
        for (Btn btn2 : this.buttons) {
            if (btn2 != btn && btn2.visible && Math.hypot(f - btn2.x, f2 - btn2.y) < (btn2.r + btn.r) * 1.05f) {
                return false;
            }
        }
        return true;
    }

    private boolean inJoyZone(float f, float f2) {
        if (joyHidden()) {
            return false;
        }
        if (this.joyStatic) {
            return Math.hypot((double) (f - this.joy.x), (double) (f2 - this.joy.y)) < ((double) (this.joy.r * 1.3f));
        }
        if (Math.hypot(f - this.joy.x, f2 - this.joy.y) < this.joy.r * 1.5f) {
            return true;
        }
        if (f2 < Math.min(getHeight() * 0.22f, this.joy.y - this.joy.r)) {
            return false;
        }
        return this.joy.x < ((float) getWidth()) / 2.0f ? f < Math.max(((float) getWidth()) * 0.42f, this.joy.x + (this.joy.r * 2.2f)) : f > Math.min(((float) getWidth()) * 0.58f, this.joy.x - (this.joy.r * 2.2f));
    }

    /* renamed from: lambda$new$23$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1758lambda$new$23$rustalkeranomalyTouchControls() {
        this.menuLongFired = true;
        this.esc.on = false;
        this.esc.pointer = -1;
        performHapticFeedback(0);
        startEdit();
    }

    private static boolean isLean(Btn btn) {
        String baseId = baseId(btn);
        return "lean_l".equals(baseId) || "lean_r".equals(baseId);
    }

    private void pressButton(Btn btn, int i, float f, float f2) {
        Btn btn2;
        if (this.vibro) {
            buzz(T_WHEEL, 70);
        }
        performHapticFeedback(1);
        if (this.autoRun && this.sprintBtn != null && (btn.type == 3 || btn.type == T_CONTEXT || ((btn.type == 4 && !btn.on) || (btn.type == 1 && isCrouch(btn) && !btn.on)))) {
            setAutoRun(this.sprintBtn, false);
        }
        btn.pointer = i;
        try {
            switch (btn.type) {
                case 0:
                    if (this.leanToggle && isLean(btn)) {
                        btn.on = !btn.on;
                        if (btn.on) {
                            for (Btn btn3 : this.buttons) {
                                if (btn3 != btn && isLean(btn3) && btn3.on) {
                                    btn3.on = false;
                                    keyUp(btn3.key);
                                }
                            }
                            keyDown(btn.key);
                            break;
                        } else {
                            keyUp(btn.key);
                            break;
                        }
                    } else {
                        btn.on = true;
                        keyDown(btn.key);
                        break;
                    }
                    break;
                case 1:
                    btn.on = !btn.on;
                    if (btn.on) {
                        keyDown(btn.key);
                    } else {
                        keyUp(btn.key);
                    }
                    syncSiblings(btn);
                    if (this.tac && (isCrouch(btn) || "walk".equals(baseId(btn)))) {
                        updateJoy();
                    }
                    if (isCrouch(btn)) {
                        this.h.removeCallbacks(this.lowCrouchRun);
                        if (btn.on) {
                            this.lowCrouchBtn = btn;
                            this.h.postDelayed(this.lowCrouchRun, 450L);
                            break;
                        } else {
                            setLowCrouch(false);
                            break;
                        }
                    }
                    break;
                case 2:
                    btn.on = true;
                    if ("fly".equals(baseId(btn))) {
                        flyToggle();
                        break;
                    } else if ("inspect".equals(baseId(btn))) {
                        GameActivity.nativeInspectWeapon();
                        break;
                    } else if ("drag".equals(btn.id)) {
                        keyDown(59);
                        tapKey(btn.key);
                        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda4
                            @Override // java.lang.Runnable
                            public final void run() {
                                TouchControls.keyUp(59);
                            }
                        }, 140L);
                        break;
                    } else {
                        tapKey(btn.key);
                        break;
                    }
                case 3:
                    if (this.sch == 4 && this.fRelease && btn == this.fire && this.hudFire == 1 && !this.uiMode && !this.saw) {
                        btn.on = true;
                        this.relFire = true;
                        this.relFireAds = false;
                        this.fireStartX = f;
                        this.fireLastX = f;
                        this.fireStartY = f2;
                        this.fireLastY = f2;
                        this.fireLookActive = false;
                        this.h.removeCallbacks(this.relFireAdsRun);
                        Btn btn4 = this.aim;
                        if (btn4 == null || !btn4.on) {
                            this.h.postDelayed(this.relFireAdsRun, 170L);
                            break;
                        }
                    } else {
                        if ("fire_ads".equals(baseId(btn)) && (((btn2 = this.aim) == null || !btn2.on) && !this.uiMode)) {
                            this.adsByFire = true;
                            mouseDown(2);
                        }
                        btn.on = true;
                        this.fireStartX = f;
                        this.fireLastX = f;
                        this.fireStartY = f2;
                        this.fireLastY = f2;
                        this.fireLookActive = false;
                        mouseDown(1);
                        this.refireAmmo = this.hudAmmo;
                        long uptimeMillis = SystemClock.uptimeMillis();
                        this.refirePressT = uptimeMillis;
                        this.refireShotT = uptimeMillis;
                        this.h.removeCallbacks(this.refireRun);
                        if (this.holdRefire) {
                            this.h.postDelayed(this.refireRun, 120L);
                            break;
                        }
                    }
                    break;
                case SessionHandle.DHT_ANNOUNCE_SSL_TORRENT /* 4 */:
                    this.aimWasOn = btn.on;
                    this.aimDownX = f;
                    this.aimZoomY = f2;
                    this.aimZoomed = false;
                    this.aimLookActive = false;
                    this.aimDownT = SystemClock.uptimeMillis();
                    this.aimLeaned = false;
                    btn.on = !btn.on;
                    this.aimRetry = SystemClock.uptimeMillis() + 600;
                    if (btn.on) {
                        mouseDown(2);
                    } else {
                        mouseUp(2);
                    }
                    syncSiblings(btn);
                    break;
                case T_MENU /* 5 */:
                    btn.on = true;
                    this.menuLongFired = false;
                    this.h.postDelayed(this.menuLongPress, 700L);
                    break;
                case T_ITEM /* 7 */:
                    btn.on = true;
                    GameActivity.nativeUseItem(btn.items);
                    break;
                case 8:
                    btn.on = true;
                    if (this.popup == btn) {
                        closePopup();
                        break;
                    } else {
                        openPopup(btn, i);
                        break;
                    }
                case T_RUN /* 9 */:
                    setAutoRun(btn, !this.autoRun);
                    break;
                case T_GYRO /* 10 */:
                    this.aimPrefs.edit().putBoolean("gyro_on", !AimSettings.gyroOn(this.aimPrefs)).commit();
                    applyAimSettings();
                    toast(!AimSettings.gyroOn(this.aimPrefs) ? "Гироскоп выключен" : AimSettings.hasGyro(getContext()) ? "Гироскоп включён" : "Гироскоп включён, но в телефоне нет этого датчика");
                    break;
                case T_ASSIST /* 11 */:
                    this.aimPrefs.edit().putBoolean("assist_on", !AimSettings.assistOn(this.aimPrefs)).commit();
                    applyAimSettings();
                    toast(AimSettings.assistOn(this.aimPrefs) ? "Помощь в наведении включена" : "Помощь в наведении выключена");
                    break;
                case T_WHEEL /* 12 */:
                    btn.on = true;
                    this.wheelPending = btn;
                    this.wheelDownX = f;
                    this.wheelDownY = f2;
                    this.h.removeCallbacks(this.wheelHoldRun);
                    this.h.postDelayed(this.wheelHoldRun, WHEEL_HOLD_MS);
                    break;
                case T_CONTEXT /* 13 */:
                    btn.on = true;
                    this.ctxLongFired = false;
                    this.ctxBtn = btn;
                    this.h.removeCallbacks(this.ctxLongRun);
                    this.h.postDelayed(this.ctxLongRun, RUN_LOCK_HOLD_MS);
                    break;
                case T_ZOOM /* 14 */:
                    btn.on = true;
                    SDLActivity.onNativeMouse(0, 8, 0.0f, btn.key, false);
                    break;
                case T_VIEW /* 15 */:
                    boolean z = !this.thirdPerson;
                    this.thirdPerson = z;
                    btn.on = z;
                    try {
                        GameActivity.nativeSetView(this.thirdPerson ? 1 : 0);
                    } catch (Throwable unused) {
                    }
                    getContext().getSharedPreferences("launcher_anomaly", 4).edit().putBoolean("third_person", this.thirdPerson).apply();
                    toast(this.thirdPerson ? "Вид от третьего лица" : "Вид от первого лица");
                    break;
                case T_CARD /* 16 */:
                    btn.on = true;
                    if (!btn.slotKnown || !btn.slotName.isEmpty()) {
                        if (this.hudSlot == btn.slot) {
                            if (this.fCard) {
                                tapKey(46);
                                break;
                            }
                        } else {
                            tapKey(btn.slot + T_ITEM);
                            break;
                        }
                    }
                    break;
                case T_QUICK /* 17 */:
                    startQuick(btn);
                    break;
                case T_STANCE /* 18 */:
                    this.stanceDownY = f2;
                    this.stanceUsed = false;
                    break;
                case T_FUEL /* 19 */:
                    btn.on = true;
                    if (this.saw) {
                        if (this.sawCans == 0) {
                            toast("Нет канистры с бензосмесью");
                            break;
                        } else {
                            int i2 = this.hudMag;
                            if (i2 <= 0 || this.hudAmmo < i2) {
                                tapKey(btn.key);
                                break;
                            } else {
                                toast("Бак полный");
                                break;
                            }
                        }
                    }
                    break;
            }
        } catch (Throwable unused2) {
        }
    }

    /* renamed from: lambda$new$25$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1759lambda$new$25$rustalkeranomalyTouchControls() {
        Btn btn = this.lowCrouchBtn;
        if (btn == null || !btn.on || this.lowCrouchBtn.pointer == -1) {
            return;
        }
        setLowCrouch(true);
    }

    private boolean isCrouch(Btn btn) {
        return "crouch".equals(btn.copyOf != null ? btn.copyOf : btn.id);
    }

    private void setLowCrouch(boolean z) {
        if (z == this.lowCrouch) {
            return;
        }
        this.lowCrouch = z;
        if (z) {
            boolean z2 = false;
            for (Btn btn : this.buttons) {
                if ("walk".equals(btn.copyOf != null ? btn.copyOf : btn.id) && btn.on) {
                    z2 = true;
                }
            }
            this.lowCrouchShift = !z2;
            if (!z2) {
                keyDown(59);
            }
            performHapticFeedback(0);
            toast("Низкий присед");
            return;
        }
        if (this.lowCrouchShift) {
            this.lowCrouchShift = false;
            keyUp(59);
        }
    }

    private void releaseButton(Btn btn) {
        btn.pointer = -1;
        if (isCrouch(btn)) {
            this.h.removeCallbacks(this.lowCrouchRun);
        }
        switch (btn.type) {
            case 0:
                if (!this.leanToggle || !isLean(btn)) {
                    btn.on = false;
                    keyUp(btn.key);
                    break;
                }
                break;
            case 2:
            case T_ITEM /* 7 */:
            case 8:
            case T_ZOOM /* 14 */:
            case T_FUEL /* 19 */:
                btn.on = false;
                break;
            case 3:
                btn.on = false;
                this.h.removeCallbacks(this.refireRun);
                if (this.relFire) {
                    this.relFire = false;
                    this.h.removeCallbacks(this.relFireAdsRun);
                    mouseDown(1);
                    final boolean z = this.relFireAds;
                    this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda30
                        @Override // java.lang.Runnable
                        public final void run() {
                            TouchControls.this.m1763lambda$releaseButton$27$rustalkeranomalyTouchControls(z);
                        }
                    }, 70L);
                    this.relFireAds = false;
                    break;
                } else {
                    mouseUp(1);
                    if (this.adsByFire && "fire_ads".equals(baseId(btn))) {
                        this.adsByFire = false;
                        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda31
                            @Override // java.lang.Runnable
                            public final void run() {
                                TouchControls.this.m1764lambda$releaseButton$28$rustalkeranomalyTouchControls();
                            }
                        }, 150L);
                        break;
                    }
                }
                break;
            case SessionHandle.DHT_ANNOUNCE_SSL_TORRENT /* 4 */:
                stopLean();
                if ((this.aimHold || (this.saw && SystemClock.uptimeMillis() - this.aimDownT > SAW_HOLD_MS)) && btn.on && !this.aimWasOn) {
                    btn.on = false;
                    mouseUp(2);
                    syncSiblings(btn);
                    break;
                }
                break;
            case T_MENU /* 5 */:
                btn.on = false;
                this.h.removeCallbacks(this.menuLongPress);
                if (!this.menuLongFired) {
                    Runnable runnable = this.onMenuTap;
                    if (runnable != null && !this.uiMode) {
                        runnable.run();
                        this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda32
                            @Override // java.lang.Runnable
                            public final void run() {
                                TouchControls.this.m1765lambda$releaseButton$29$rustalkeranomalyTouchControls();
                            }
                        }, 90L);
                        break;
                    } else {
                        tapKey(btn.key);
                        break;
                    }
                }
                break;
            case T_WHEEL /* 12 */:
                btn.on = false;
                this.h.removeCallbacks(this.wheelHoldRun);
                if (this.wheel == btn && !this.wheelSticky) {
                    int i = this.wheelSel;
                    if (i < 0) {
                        this.wheelSticky = true;
                        this.wheelPointer = -1;
                        invalidate();
                        break;
                    } else {
                        useWheelItem(i);
                        break;
                    }
                } else if (this.wheelPending == btn) {
                    this.wheelPending = null;
                    Btn suggestItem = "items".equals(baseId(btn)) ? suggestItem() : null;
                    if (suggestItem != null) {
                        try {
                            GameActivity.nativeUseItem(suggestItem.items);
                        } catch (Throwable unused) {
                        }
                        if (suggestItem.count > 0) {
                            suggestItem.count--;
                            break;
                        }
                    } else if (!"weapons".equals(baseId(btn))) {
                        if (btn.key == 0) {
                            openWheel(btn, true);
                            break;
                        } else {
                            tapKey(btn.key);
                            break;
                        }
                    } else {
                        nextWeaponSlot();
                        break;
                    }
                }
                break;
            case T_CONTEXT /* 13 */:
                btn.on = false;
                this.h.removeCallbacks(this.ctxLongRun);
                if (!this.ctxLongFired) {
                    tapKey(btn.key);
                    this.carrying = false;
                    break;
                }
                break;
            case T_CARD /* 16 */:
                btn.on = false;
                break;
            case T_QUICK /* 17 */:
                btn.on = false;
                this.quickHeld = false;
                if (this.quickBtn == btn && this.quickStage == 2) {
                    mouseUp(1);
                    this.quickStage = 3;
                    this.quickT = SystemClock.uptimeMillis();
                    break;
                }
                break;
            case T_STANCE /* 18 */:
                if (!this.stanceUsed) {
                    btn.on = !btn.on;
                    if (btn.on) {
                        keyDown(btn.key);
                    } else {
                        keyUp(btn.key);
                        setLowCrouch(false);
                    }
                    updateJoy();
                    break;
                }
                break;
        }
    }

    /* renamed from: lambda$releaseButton$27$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1763lambda$releaseButton$27$rustalkeranomalyTouchControls(boolean z) {
        mouseUp(1);
        if (z) {
            Btn btn = this.aim;
            if (btn == null || !btn.on) {
                this.h.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        TouchControls.this.m1762lambda$releaseButton$26$rustalkeranomalyTouchControls();
                    }
                }, 260L);
            }
        }
    }

    /* renamed from: lambda$releaseButton$26$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1762lambda$releaseButton$26$rustalkeranomalyTouchControls() {
        Btn btn = this.aim;
        if (btn == null || !btn.on) {
            mouseUp(2);
        }
    }

    /* renamed from: lambda$releaseButton$28$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1764lambda$releaseButton$28$rustalkeranomalyTouchControls() {
        Btn btn = this.aim;
        if (btn == null || !btn.on) {
            mouseUp(2);
        }
    }

    /* renamed from: lambda$releaseButton$29$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1765lambda$releaseButton$29$rustalkeranomalyTouchControls() {
        tapKey(111);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean fireHeld() {
        for (Btn btn : this.buttons) {
            if (btn.type == 3 && btn.pointer != -1) {
                return true;
            }
        }
        return false;
    }

    private boolean firePointer(int i) {
        if (!this.fireLook) {
            return false;
        }
        for (Btn btn : this.buttons) {
            if (btn.type == 3 && btn.pointer == i) {
                return true;
            }
        }
        return false;
    }

    private static void setSprint(boolean z) {
        try {
            GameActivity.nativeSetSprint(z);
        } catch (Throwable unused) {
        }
    }

    private static float edgeSprintLen(SharedPreferences sharedPreferences) {
        return Math.max(110, Math.min(220, sharedPreferences.getInt(PREF_EDGE_SPRINT_LEN, EDGE_SPRINT_LEN_DEF))) / 100.0f;
    }

    /* renamed from: lambda$new$30$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1761lambda$new$30$rustalkeranomalyTouchControls() {
        if (!this.runLockHot || this.joyPointer == -1 || this.autoRun || this.sprintBtn == null) {
            return;
        }
        performHapticFeedback(0);
        setAutoRun(this.sprintBtn, true);
    }

    private void setAutoRun(Btn btn, boolean z) {
        this.autoRun = z;
        btn.on = z;
        if (z) {
            this.kW = setKey(this.kW, true, 51);
            setSprint(true);
        } else {
            boolean z2 = this.edgeSprint && this.joyPointer != -1;
            this.edgeSprint = z2;
            setSprint(z2);
            updateJoy();
        }
        invalidate();
    }

    /* JADX WARN: Code restructure failed: missing block: B:73:0x0131, code lost:
    
        if (r4 != false) goto L82;
     */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0139  */
    /* JADX WARN: Removed duplicated region for block: B:89:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void updateJoy() {
        /*
            Method dump skipped, instructions count: 337
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.TouchControls.updateJoy():void");
    }

    private boolean anyOn(String str) {
        for (Btn btn : this.buttons) {
            if (btn.on && str.equals(baseId(btn))) {
                return true;
            }
        }
        return false;
    }

    private static boolean setKey(boolean z, boolean z2, int i) {
        if (z2 && !z) {
            keyDown(i);
        }
        if (!z2 && z) {
            keyUp(i);
        }
        return z2;
    }

    boolean isEditing() {
        return this.editing && this.bar != null;
    }

    List<RectF> occupied() {
        ArrayList arrayList = new ArrayList();
        if (getVisibility() == 0 && !this.uiMode) {
            for (Btn btn : this.buttons) {
                if (btn.visible && btn.r > 0.0f) {
                    float f = ((btn.type == T_CONTEXT || btn.pill) && btn.pillW > btn.r) ? btn.pillW + (btn.r * 0.2f) : btn.r * 1.15f;
                    float f2 = btn.r * 1.15f;
                    arrayList.add(new RectF(btn.x - f, btn.y - f2, btn.x + f, btn.y + f2));
                }
            }
            if (this.joy.r > 0.0f) {
                arrayList.add(new RectF(this.joy.x - (this.joy.r * 1.3f), this.joy.y - (this.joy.r * 1.3f), this.joy.x + (this.joy.r * 1.3f), this.joy.y + (this.joy.r * 1.3f)));
            }
        }
        return arrayList;
    }

    void setOnEditEnd(Runnable runnable) {
        this.onEditEnd = runnable;
    }

    void startEdit() {
        if (this.bar != null) {
            return;
        }
        releaseAll();
        this.editing = true;
        this.sel = null;
        int i = this.sawSlotMask;
        this.saw = false;
        this.sawSlotMask = 0;
        applySawLook();
        this.sawSlotMask = i;
        boolean z = this.live && !this.uiMode;
        this.pausedByEdit = z;
        if (z) {
            tapKey(111);
        }
        this.bar = new ControlsEditBar(getContext(), this);
        ((ViewGroup) getParent()).addView(this.bar, new ViewGroup.LayoutParams(-1, -1));
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void endEdit(boolean z) {
        if (this.bar == null) {
            return;
        }
        if (z && !saveLayout()) {
            Lang.toast(getContext(), "Не удалось сохранить раскладку", 1).show();
            return;
        }
        if (!z) {
            loadLayout();
        }
        this.sheet = false;
        AlertDialog alertDialog = this.editDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
            this.editDialog = null;
        }
        if (this.pausedByEdit && this.uiMode) {
            tapKey(111);
            releaseAll();
            this.uiMode = false;
        }
        this.pausedByEdit = false;
        layoutAll();
        ((ViewGroup) this.bar.getParent()).removeView(this.bar);
        this.bar = null;
        boolean z2 = this.live;
        this.editing = !z2;
        this.sel = null;
        this.pinchPointer = -1;
        this.dragPointer = -1;
        if (z2) {
            updateSaw();
            applySawLook();
        }
        invalidate();
        Runnable runnable = this.onEditEnd;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void resetLayout() {
        if (this.bar == null) {
            return;
        }
        pushUndo();
        resetState();
        layoutAll();
        this.sel = null;
        this.pinchPointer = -1;
        this.dragPointer = -1;
        this.bar.update();
        invalidate();
    }

    private void previewDemo() {
        this.hudMag = 30;
        this.hudAmmo = 21;
        this.hudSlot = 3;
        this.hudFire = 1;
        this.hudQslots = "bread:4,medkit:3,bandage:2,energy_drink:1";
        String[][] strArr = {new String[]{"НОЖ", ""}, new String[]{"ПМ", "8"}, new String[]{"АК-74", "21"}, new String[]{"РГД-5", "2"}, new String[]{"БИНОКЛЬ", ""}, new String[]{"БОЛТ", ""}};
        for (Btn btn : this.buttons) {
            if (btn.slot >= 1 && btn.slot <= T_JOY) {
                btn.slotName = strArr[btn.slot - 1][0];
                btn.slotAmmo = strArr[btn.slot - 1][1];
                btn.slotKnown = true;
            }
        }
    }

    void setOnOpenPanel(Runnable runnable) {
        this.onOpenPanel = runnable;
    }

    boolean canOpenPanel() {
        return this.onOpenPanel != null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void openPanel() {
        Runnable runnable = this.onOpenPanel;
        if (runnable == null) {
            return;
        }
        this.pausedByEdit = false;
        Runnable runnable2 = this.onEditEnd;
        this.onEditEnd = null;
        endEdit(true);
        this.onEditEnd = runnable2;
        runnable.run();
    }

    void setOnMenuTap(Runnable runnable) {
        this.onMenuTap = runnable;
    }

    void tapEscape() {
        tapKey(111);
    }

    boolean inMenu() {
        return this.uiMode;
    }

    void setOnSchemeChange(Runnable runnable) {
        this.onSchemeChange = runnable;
    }

    void chooseScheme() {
        if (this.bar == null) {
            return;
        }
        final int i = this.sch;
        int length = SCHEME_NAMES.length;
        String[] strArr = new String[length];
        for (int i2 = 0; i2 < length; i2++) {
            strArr[i2] = SCHEME_NAMES[i2] + " — " + SCHEME_NOTES[i2];
        }
        AlertDialog alertDialog = this.editDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        this.editDialog = new Lang.Builder(getContext(), android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Схема управления").setSingleChoiceItems(strArr, i, new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                TouchControls.this.m1748lambda$chooseScheme$31$rustalkeranomalyTouchControls(i, dialogInterface, i3);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: ru.stalker.anomaly.TouchControls$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                TouchControls.this.m1749lambda$chooseScheme$32$rustalkeranomalyTouchControls(dialogInterface);
            }
        }).show();
    }

    /* renamed from: lambda$chooseScheme$31$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1748lambda$chooseScheme$31$rustalkeranomalyTouchControls(int i, DialogInterface dialogInterface, int i2) {
        dialogInterface.dismiss();
        if (i2 == i || this.onSchemeChange == null) {
            return;
        }
        setScheme(getContext(), i2);
        Runnable runnable = this.onEditEnd;
        this.onEditEnd = null;
        endEdit(true);
        this.onEditEnd = runnable;
        this.onSchemeChange.run();
    }

    /* renamed from: lambda$chooseScheme$32$ru-stalker-anomaly-TouchControls, reason: not valid java name */
    /* synthetic */ void m1749lambda$chooseScheme$32$rustalkeranomalyTouchControls(DialogInterface dialogInterface) {
        if (this.editDialog == dialogInterface) {
            this.editDialog = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void resizeSelected(float f) {
        if (this.sel == null) {
            return;
        }
        pushUndo();
        Btn btn = this.sel;
        setSize(btn, btn.sz * f);
        this.bar.update();
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void hideSelected() {
        if (canHideSelected()) {
            pushUndo();
            if (this.sel.copyOf != null) {
                this.buttons.remove(this.sel);
            }
            this.sel.visible = false;
            this.sel = null;
            this.pinchPointer = -1;
            this.dragPointer = -1;
            this.bar.update();
            invalidate();
        }
    }

    String selectedInfo() {
        Btn btn = this.sel;
        if (btn == null) {
            return null;
        }
        return btn.label + " · " + Math.round(this.sel.sz * 100.0f) + "%";
    }

    boolean canHideSelected() {
        Btn btn = this.sel;
        return (btn == null || btn == this.joy || btn == this.esc) ? false : true;
    }

    boolean canTuneSelected() {
        Btn btn = this.sel;
        return (btn == null || btn == this.joy) ? false : true;
    }

    boolean canFadeSelected() {
        return this.sel != null;
    }

    boolean canCopySelected() {
        Btn btn = this.sel;
        return (btn == null || btn == this.joy || btn == this.esc) ? false : true;
    }

    boolean selectedIsCopy() {
        Btn btn = this.sel;
        return (btn == null || btn.copyOf == null) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void copySelected() {
        if (!canCopySelected() || this.bar == null) {
            return;
        }
        pushUndo();
        Btn byId = this.sel.copyOf != null ? byId(this.sel.copyOf) : this.sel;
        if (byId == null) {
            return;
        }
        int i = 2;
        while (true) {
            if (byId(byId.id + "#" + i) == null) {
                break;
            } else {
                i++;
            }
        }
        Btn makeCopy = makeCopy(byId, byId.id + "#" + i);
        makeCopy.sz = this.sel.sz;
        makeCopy.op = this.sel.op;
        makeCopy.showLabel = this.sel.showLabel;
        makeCopy.contents = this.sel.contents;
        makeCopy.visible = true;
        place(makeCopy);
        int width = getWidth();
        int height = getHeight();
        float f = this.sel.r * RUN_LOCK_DIST;
        float f2 = width;
        makeCopy.cx = Math.max(makeCopy.r, Math.min(f2 - makeCopy.r, this.sel.x + f <= f2 - makeCopy.r ? this.sel.x + f : this.sel.x - f)) / f2;
        makeCopy.cy = this.sel.y / height;
        makeCopy.moved = true;
        place(makeCopy);
        this.sel = makeCopy;
        this.bar.update();
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void chooseButtons() {
        if (this.bar == null) {
            return;
        }
        openSheet();
    }

    private static int sheetGroup(String str) {
        if (str.startsWith("it_")) {
            return 2;
        }
        int i = 0;
        while (true) {
            String[] strArr = SHEET_IDS;
            if (i >= strArr.length) {
                return 3;
            }
            if (strArr[i].contains("," + str + ",")) {
                return i;
            }
            i++;
        }
    }

    void openSheet(boolean z) {
        this.sheetOnly = z;
        openSheet();
    }

    void openSheet() {
        this.sheet = true;
        this.sheetScroll = 0.0f;
        this.sheetPointer = -1;
        ControlsEditBar controlsEditBar = this.bar;
        if (controlsEditBar != null) {
            controlsEditBar.setVisibility(8);
        }
        invalidate();
    }

    private void closeSheet() {
        this.sheet = false;
        if (this.sheetOnly) {
            endEdit(true);
            return;
        }
        ControlsEditBar controlsEditBar = this.bar;
        if (controlsEditBar != null) {
            controlsEditBar.setVisibility(0);
            this.bar.update();
        }
        Btn btn = this.sel;
        if (btn != null && !btn.visible) {
            this.sel = null;
            this.pinchPointer = -1;
            this.dragPointer = -1;
        }
        invalidate();
    }

    private void sheetToggle(Btn btn) {
        boolean z = btn.visible;
        btn.visible = !z;
        if (!z && !btn.moved) {
            placeFree(btn);
        }
        performHapticFeedback(!z ? 1 : 4);
        invalidate();
    }

    private void sheetTouch(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        float y = motionEvent.getY(motionEvent.getActionIndex());
        float x = motionEvent.getX(motionEvent.getActionIndex());
        if (actionMasked == 0) {
            this.sheetPointer = motionEvent.getPointerId(0);
            this.sheetDownY = y;
            this.sheetDownScroll = this.sheetScroll;
            this.sheetMoved = false;
            return;
        }
        if (actionMasked != 1) {
            if (actionMasked != 2) {
                if (actionMasked != 3) {
                    return;
                }
                this.sheetPointer = -1;
                return;
            }
            int findPointerIndex = motionEvent.findPointerIndex(this.sheetPointer);
            if (findPointerIndex < 0) {
                return;
            }
            float y2 = motionEvent.getY(findPointerIndex) - this.sheetDownY;
            if (Math.abs(y2) > this.unit * 0.02f) {
                this.sheetMoved = true;
            }
            if (this.sheetMoved) {
                this.sheetScroll = Math.max(0.0f, Math.min(this.sheetMax, this.sheetDownScroll - y2));
                invalidate();
                return;
            }
            return;
        }
        if (this.sheetMoved || this.sheetPointer != motionEvent.getPointerId(0)) {
            this.sheetPointer = -1;
            return;
        }
        this.sheetPointer = -1;
        if (this.sheetDone.contains(x, y)) {
            performHapticFeedback(1);
            closeSheet();
            return;
        }
        if (this.sheetEdge.contains(x, y)) {
            this.edgeSprintOn = !this.edgeSprintOn;
            getContext().getSharedPreferences("launcher_anomaly", 4).edit().putBoolean(PREF_EDGE_SPRINT, this.edgeSprintOn).apply();
            performHapticFeedback(1);
            invalidate();
            return;
        }
        if (this.sheetAlways.contains(x, y)) {
            this.actionAlways = !this.actionAlways;
            getContext().getSharedPreferences("launcher_anomaly", 4).edit().putBoolean(PREF_ACTION_ALWAYS, this.actionAlways).apply();
            performHapticFeedback(1);
            invalidate();
            return;
        }
        if (y < this.sheetTop) {
            return;
        }
        for (int i = 0; i < this.sheetRects.size(); i++) {
            if (this.sheetRects.get(i).contains(x, this.sheetScroll + y)) {
                sheetToggle(this.sheetBtns.get(i));
                return;
            }
        }
    }

    private String fit(String str, float f) {
        if (this.txt.measureText(str) <= f) {
            return str;
        }
        while (str.length() > 1) {
            if (this.txt.measureText(str + "…") <= f) {
                break;
            }
            str = str.substring(0, str.length() - 1);
        }
        return str + "…";
    }

    private void drawSheet(Canvas canvas) {
        int width = getWidth();
        int height = getHeight();
        this.fill.setColor(-15855604);
        float f = width;
        float f2 = height;
        Canvas canvas2 = canvas;
        canvas2.drawRect(0.0f, 0.0f, f, f2, this.fill);
        float f3 = f2 * 0.06f;
        Paint.Align textAlign = this.txt.getTextAlign();
        this.txt.setTextAlign(Paint.Align.LEFT);
        int i = 0;
        int i2 = 0;
        for (Btn btn : this.buttons) {
            if (btn != this.esc) {
                i2++;
                if (btn.visible) {
                    i++;
                }
            }
        }
        this.txt.setColor(ACC);
        this.txt.setAlpha(255);
        float f4 = 0.05f * f2;
        this.txt.setTextSize(f4);
        this.txt.setLetterSpacing(0.08f);
        float textSize = this.txt.getTextSize() + f3;
        canvas2.drawText(Lang.t("КНОПКИ НА ЭКРАНЕ"), f3, textSize, this.txt);
        this.txt.setLetterSpacing(0.0f);
        this.txt.setColor(CREAM);
        this.txt.setAlpha(170);
        float f5 = 0.03f * f2;
        this.txt.setTextSize(f5);
        String str = "Нажмите на кнопку — она появится в игре или спрячется · на экране " + i + " из " + i2;
        float measureText = f3 + this.txt.measureText(str);
        canvas2.drawText(Lang.t(str), f3, (0.055f * f2) + textSize, this.txt);
        this.txt.setTextSize(0.036f * f2);
        float measureText2 = this.txt.measureText("ГОТОВО") + (0.09f * f2);
        float f6 = f2 * 0.085f;
        float f7 = f - f3;
        float f8 = f3 * 0.8f;
        this.sheetDone.set(f7 - measureText2, f8, f7, f8 + f6);
        this.fill.setColor(ACC);
        this.fill.setAlpha(255);
        float f9 = f6 / 2.0f;
        canvas2.drawRoundRect(this.sheetDone, f9, f9, this.fill);
        this.txt.setTextAlign(Paint.Align.CENTER);
        this.txt.setColor(INK);
        this.txt.setAlpha(255);
        canvas2.drawText(Lang.t("ГОТОВО"), this.sheetDone.centerX(), this.sheetDone.centerY() + (this.txt.getTextSize() * 0.36f), this.txt);
        this.txt.setTextAlign(Paint.Align.LEFT);
        this.txt.setTextSize(0.032f * f2);
        float f10 = f2 * 0.075f;
        float f11 = f2 * 0.042f;
        float f12 = f10 + f4;
        float f13 = f2 * 0.04f;
        float measureText3 = f12 + this.txt.measureText("«Действие» всегда на экране") + f13;
        float f14 = (this.sheetDone.left - f13) - measureText3;
        float f15 = f10 / 2.0f;
        this.sheetAlways.set(f14, this.sheetDone.centerY() - f15, measureText3 + f14, this.sheetDone.centerY() + f15);
        this.fill.setColor(this.actionAlways ? -14015466 : -15460849);
        canvas2.drawRoundRect(this.sheetAlways, f15, f15, this.fill);
        this.stroke.setStrokeWidth(Math.max(1.0f, 0.003f * f2));
        this.stroke.setColor(this.actionAlways ? ACC : -12960720);
        this.stroke.setAlpha(255);
        canvas2.drawRoundRect(this.sheetAlways, f15, f15, this.stroke);
        float f16 = f14 + f5;
        float centerY = this.sheetAlways.centerY();
        this.fill.setColor(this.actionAlways ? ACC : -12960720);
        float f17 = f11 / 2.0f;
        float f18 = centerY - f17;
        float f19 = f16 + f10;
        canvas2.drawRoundRect(f16, f18, f19, centerY + f17, f17, f17, this.fill);
        this.fill.setColor(this.actionAlways ? INK : CREAM);
        float f20 = 0.38f * f11;
        canvas2.drawCircle(this.actionAlways ? f19 - f17 : f16 + f17, centerY, f20, this.fill);
        this.txt.setColor(this.actionAlways ? CREAM : -6645624);
        float f21 = f2 * 0.025f;
        canvas2.drawText(Lang.t("«Действие» всегда на экране"), f19 + f21, (this.txt.getTextSize() * 0.36f) + centerY, this.txt);
        float measureText4 = f12 + this.txt.measureText("Бег у края джойстика") + f13;
        float f22 = this.sheetDone.right - measureText4;
        float f23 = f2 * 0.02f;
        float f24 = this.sheetDone.bottom + f23;
        if (f22 < measureText + f5) {
            f24 = textSize + f6;
        }
        this.sheetEdge.set(f22, f24, f22 + measureText4, f24 + f10);
        this.fill.setColor(this.edgeSprintOn ? -14015466 : -15460849);
        canvas2.drawRoundRect(this.sheetEdge, f15, f15, this.fill);
        this.stroke.setColor(this.edgeSprintOn ? ACC : -12960720);
        this.stroke.setAlpha(255);
        canvas2.drawRoundRect(this.sheetEdge, f15, f15, this.stroke);
        float f25 = f22 + f5;
        float centerY2 = this.sheetEdge.centerY();
        this.fill.setColor(this.edgeSprintOn ? ACC : -12960720);
        float f26 = f25 + f10;
        canvas2.drawRoundRect(f25, centerY2 - f17, f26, centerY2 + f17, f17, f17, this.fill);
        this.fill.setColor(this.edgeSprintOn ? INK : CREAM);
        canvas2.drawCircle(this.edgeSprintOn ? f26 - f17 : f25 + f17, centerY2, f20, this.fill);
        this.txt.setColor(this.edgeSprintOn ? CREAM : -6645624);
        canvas2.drawText(Lang.t("Бег у края джойстика"), f26 + f21, centerY2 + (this.txt.getTextSize() * 0.36f), this.txt);
        this.sheetTop = Math.max((f2 * 0.19f) + f3, this.sheetEdge.bottom + f23);
        float f27 = f - (f3 * 2.0f);
        int max = Math.max(4, Math.min(T_RUN, (int) (f27 / (f2 * 0.22f))));
        float f28 = (f27 - ((max - 1) * f21)) / max;
        float min = Math.min(0.92f * f28, f2 * 0.3f);
        this.sheetBtns.clear();
        this.sheetRects.clear();
        canvas2.save();
        canvas2.clipRect(0.0f, this.sheetTop, f, f2);
        canvas2.translate(0.0f, -this.sheetScroll);
        float f29 = this.sheetTop + (f2 * 0.01f);
        for (int i3 = 0; i3 < SHEET_TITLES.length; i3++) {
            ArrayList arrayList = new ArrayList();
            for (Btn btn2 : this.buttons) {
                if (btn2 != this.esc && sheetGroup(baseId(btn2)) == i3) {
                    arrayList.add(btn2);
                }
            }
            if (!arrayList.isEmpty()) {
                this.txt.setTextAlign(Paint.Align.LEFT);
                this.txt.setColor(ACC);
                this.txt.setAlpha(220);
                this.txt.setTextSize(f5);
                this.txt.setLetterSpacing(0.12f);
                String[] strArr = SHEET_TITLES;
                canvas2.drawText(Lang.t(strArr[i3]), f3, this.txt.getTextSize() + f29, this.txt);
                this.txt.setLetterSpacing(0.0f);
                this.stroke.setColor(ACC);
                this.stroke.setAlpha(60);
                ArrayList arrayList2 = arrayList;
                canvas2.drawLine((this.txt.measureText(strArr[i3]) * 1.15f) + f3 + f5, (this.txt.getTextSize() * 0.65f) + f29, f7, (this.txt.getTextSize() * 0.65f) + f29, this.stroke);
                float textSize2 = f29 + (this.txt.getTextSize() * 1.8f);
                int i4 = 0;
                while (i4 < arrayList2.size()) {
                    ArrayList arrayList3 = arrayList2;
                    Btn btn3 = (Btn) arrayList3.get(i4);
                    int i5 = i4 % max;
                    if (i5 == 0 && i4 > 0) {
                        textSize2 += min + f21;
                    }
                    float f30 = (i5 * (f28 + f21)) + f3;
                    RectF rectF = new RectF(f30, textSize2, f30 + f28, textSize2 + min);
                    this.sheetBtns.add(btn3);
                    this.sheetRects.add(rectF);
                    drawSheetTile(canvas2, btn3, rectF);
                    i4++;
                    arrayList2 = arrayList3;
                }
                f29 = textSize2 + (2.2f * f21) + min;
            }
        }
        canvas2.restore();
        this.sheetMax = Math.max(0.0f, f29 - f2);
        if (this.sheetScroll > 1.0f) {
            this.fill.setColor(INK);
            int i6 = 0;
            while (i6 < T_JOY) {
                this.fill.setAlpha(150 - (i6 * 25));
                float f31 = this.sheetTop;
                float f32 = (i6 * height * 0.006f) + f31;
                i6++;
                canvas2.drawRect(0.0f, f32, f, (i6 * height * 0.006f) + f31, this.fill);
                canvas2 = canvas;
            }
        }
        this.txt.setTextAlign(textAlign);
    }

    private void drawSheetTile(Canvas canvas, Btn btn, RectF rectF) {
        boolean z = btn.visible;
        float height = rectF.height() * 0.12f;
        this.fill.setColor(z ? -14015466 : -15592432);
        this.fill.setAlpha(255);
        canvas.drawRoundRect(rectF, height, height, this.fill);
        this.stroke.setStrokeWidth(Math.max(1.5f, rectF.height() * (z ? 0.018f : 0.01f)));
        this.stroke.setColor(z ? ACC : -13355476);
        this.stroke.setAlpha(z ? 230 : 255);
        canvas.drawRoundRect(rectF, height, height, this.stroke);
        float f = btn.x;
        float f2 = btn.y;
        float f3 = btn.r;
        float f4 = btn.pillW;
        boolean z2 = btn.on;
        int i = btn.pointer;
        btn.x = rectF.centerX();
        btn.y = rectF.top + (rectF.height() * 0.43f);
        btn.r = rectF.height() * (btn.type == T_CONTEXT ? 0.13f : 0.25f);
        btn.on = false;
        btn.pointer = -1;
        int i2 = z ? 255 : 95;
        this.sheetDrawing = true;
        if (this.tac) {
            drawTac(canvas, btn, i2);
        } else {
            drawButton(canvas, btn, i2);
        }
        this.sheetDrawing = false;
        btn.x = f;
        btn.y = f2;
        btn.r = f3;
        btn.pillW = f4;
        btn.on = z2;
        btn.pointer = i;
        Paint.Align textAlign = this.txt.getTextAlign();
        this.txt.setTextAlign(Paint.Align.CENTER);
        this.txt.setColor(z ? CREAM : -8948118);
        this.txt.setAlpha(255);
        this.txt.setTextSize(rectF.height() * 0.11f);
        String str = btn.title != null ? btn.title : btn.label;
        String[] strArr = {" (", " — ", ": "};
        for (int i3 = 0; i3 < 3; i3++) {
            int indexOf = str.indexOf(strArr[i3]);
            if (indexOf > 0) {
                str = str.substring(0, indexOf);
            }
        }
        if (str.length() > 1 && str.equals(str.toUpperCase(new Locale("ru")))) {
            str = str.charAt(0) + str.substring(1).toLowerCase(new Locale("ru"));
        }
        canvas.drawText(Lang.t(fit(str, rectF.width() * 0.9f)), rectF.centerX(), rectF.bottom - (rectF.height() * 0.09f), this.txt);
        this.txt.setTextAlign(textAlign);
        float height2 = rectF.height() * 0.085f;
        float f5 = height2 * 1.5f;
        float f6 = rectF.right - f5;
        float f7 = rectF.top + f5;
        if (z) {
            this.fill.setColor(ACC);
            canvas.drawCircle(f6, f7, height2, this.fill);
            this.stroke.setColor(INK);
            this.stroke.setAlpha(255);
            this.stroke.setStrokeWidth(0.28f * height2);
            this.sheetPath.reset();
            this.sheetPath.moveTo(f6 - (IDLE_ALPHA * height2), (0.02f * height2) + f7);
            this.sheetPath.lineTo(f6 - (0.1f * height2), (0.38f * height2) + f7);
            this.sheetPath.lineTo(f6 + (MIN_SZ * height2), f7 - (height2 * 0.35f));
            this.stroke.setStyle(Paint.Style.STROKE);
            canvas.drawPath(this.sheetPath, this.stroke);
            return;
        }
        this.stroke.setColor(-11184310);
        this.stroke.setAlpha(255);
        this.stroke.setStrokeWidth(0.18f * height2);
        canvas.drawCircle(f6, f7, height2, this.stroke);
        float f8 = height2 * IDLE_ALPHA;
        canvas.drawLine(f6 - f8, f7, f6 + f8, f7, this.stroke);
        canvas.drawLine(f6, f7 - f8, f6, f7 + f8, this.stroke);
    }

    private void placeFree(Btn btn) {
        float f;
        int width = getWidth();
        int height = getHeight();
        if (width == 0) {
            return;
        }
        float f2 = 1.15f;
        float f3 = btn.r * 1.15f;
        float f4 = 2.1f * f3;
        float f5 = height;
        int i = 3;
        boolean z = false;
        boolean z2 = true;
        float[] fArr = {0.58f * f5, 0.42f * f5, f5 * 0.74f};
        int i2 = 0;
        while (i2 < i) {
            float f6 = fArr[i2];
            float f7 = width;
            float max = Math.max(f3, 0.28f * f7);
            while (max < f7 - f3) {
                float f8 = f2;
                float[] fArr2 = fArr;
                boolean z3 = Math.hypot((double) (max - this.joy.x), (double) (f6 - this.joy.y)) > ((double) (this.joy.r + f3)) ? z2 : z;
                for (Btn btn2 : this.buttons) {
                    if (!z3) {
                        break;
                    }
                    if (btn2 == btn || !btn2.visible) {
                        f = f7;
                    } else {
                        f = f7;
                        if (Math.hypot(max - btn2.x, f6 - btn2.y) < (btn2.r * f8) + f3) {
                            z3 = false;
                        }
                    }
                    f7 = f;
                }
                float f9 = f7;
                if (z3) {
                    moveTo(btn, max, f6);
                    return;
                }
                max += f4;
                f2 = f8;
                fArr = fArr2;
                f7 = f9;
                z2 = true;
                z = false;
            }
            i2++;
            z2 = true;
            i = 3;
            z = false;
        }
    }

    private void setSize(Btn btn, float f) {
        btn.sz = Math.max(MIN_SZ, Math.min(maxSize(btn), f));
        btn.r = btn.fr * btn.sz * getHeight() * this.scale;
        moveTo(btn, btn.x, btn.y);
    }

    private void moveTo(Btn btn, float f, float f2) {
        btn.x = Math.max(btn.r, Math.min(getWidth() - btn.r, f));
        btn.y = Math.max(btn.r, Math.min(getHeight() - btn.r, f2));
        btn.cx = btn.x / getWidth();
        btn.cy = btn.y / getHeight();
        btn.moved = true;
        Btn btn2 = this.joy;
        if (btn == btn2) {
            this.joyR = btn2.r;
            float f3 = this.joy.x;
            this.joyX = f3;
            this.joyBaseX = f3;
            float f4 = this.joy.y;
            this.joyY = f4;
            this.joyBaseY = f4;
        }
    }

    private Btn pick(float f, float f2) {
        for (int size = this.buttons.size() - 1; size >= 0; size--) {
            Btn btn = this.buttons.get(size);
            if (btn.visible && btn.hit(f, f2)) {
                return btn;
            }
        }
        if (this.joy.hit(f, f2)) {
            return this.joy;
        }
        return null;
    }

    private void editTouch(MotionEvent motionEvent) {
        int i;
        int findPointerIndex;
        if (this.bar == null) {
            return;
        }
        if (this.sheet) {
            sheetTouch(motionEvent);
            return;
        }
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        int pointerId = motionEvent.getPointerId(actionIndex);
        if (actionMasked == 0) {
            editDown(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex), pointerId);
            return;
        }
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                if (this.sel == null || (i = this.dragPointer) == -1) {
                    return;
                }
                int findPointerIndex2 = motionEvent.findPointerIndex(i);
                int i2 = this.pinchPointer;
                int findPointerIndex3 = i2 != -1 ? motionEvent.findPointerIndex(i2) : -1;
                if (findPointerIndex2 < 0) {
                    return;
                }
                if (findPointerIndex3 >= 0) {
                    float hypot = (float) Math.hypot(motionEvent.getX(findPointerIndex2) - motionEvent.getX(findPointerIndex3), motionEvent.getY(findPointerIndex2) - motionEvent.getY(findPointerIndex3));
                    float f = this.pinchD0;
                    if (f > 1.0f) {
                        setSize(this.sel, (this.pinchSz0 * hypot) / f);
                    }
                    this.bar.update();
                } else {
                    moveSnapped(this.sel, motionEvent.getX(findPointerIndex2) - this.dragDX, motionEvent.getY(findPointerIndex2) - this.dragDY);
                }
                invalidate();
                return;
            }
            if (actionMasked != 3) {
                if (actionMasked != T_MENU) {
                    if (actionMasked != T_JOY) {
                        return;
                    }
                    if (pointerId == this.dragPointer || pointerId == this.pinchPointer) {
                        this.dragPointer = -1;
                        this.pinchPointer = -1;
                        return;
                    }
                    return;
                }
                int i3 = this.dragPointer;
                if (i3 == -1 || this.sel == null) {
                    editDown(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex), pointerId);
                    return;
                } else {
                    if (this.pinchPointer != -1 || (findPointerIndex = motionEvent.findPointerIndex(i3)) < 0) {
                        return;
                    }
                    this.pinchPointer = pointerId;
                    this.pinchD0 = (float) Math.hypot(motionEvent.getX(findPointerIndex) - motionEvent.getX(actionIndex), motionEvent.getY(findPointerIndex) - motionEvent.getY(actionIndex));
                    this.pinchSz0 = this.sel.sz;
                    return;
                }
            }
        }
        this.dragPointer = -1;
        this.pinchPointer = -1;
        this.guideY = -1.0f;
        this.guideX = -1.0f;
        invalidate();
    }

    private void editDown(float f, float f2, int i) {
        Btn pick = pick(f, f2);
        this.sel = pick;
        if (pick != null) {
            pushUndo();
        }
        this.pinchPointer = -1;
        Btn btn = this.sel;
        if (btn == null) {
            i = -1;
        }
        this.dragPointer = i;
        if (btn != null) {
            this.dragDX = f - btn.x;
            this.dragDY = f2 - this.sel.y;
            performHapticFeedback(1);
        }
        this.bar.update();
        invalidate();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        float f;
        int i2;
        boolean z;
        int round = Math.round((this.sch >= 2 ? (this.alpha * MIN_SZ) + MIN_SZ : this.alpha) * 255.0f);
        this.stroke.setStrokeWidth(this.unit * 0.004f);
        if (this.editing) {
            drawEdit(canvas, Math.max(round, 190));
            if (this.sheet) {
                drawSheet(canvas);
                return;
            }
            return;
        }
        if (this.live && !this.preview && !this.firstLoadDone) {
            drawFirstLoad(canvas);
        }
        if (!this.cutscene || this.uiMode) {
            if (this.uiMode) {
                if (this.uiRelative) {
                    drawPdaControls(canvas, round);
                }
                if (this.tac) {
                    drawTac(canvas, this.uiBack, Math.max(round, 170));
                } else {
                    drawButton(canvas, this.uiBack, Math.max(round, 170));
                }
                if (uiKeysShown()) {
                    placeUiKeys();
                    if (this.tac) {
                        drawTac(canvas, this.uiKeys, Math.max(round, 150));
                        return;
                    } else {
                        drawButton(canvas, this.uiKeys, Math.max(round, 150));
                        return;
                    }
                }
                return;
            }
            if (padMode() || this.loading) {
                if (this.loading) {
                    return;
                }
                drawWheel(canvas);
                return;
            }
            if (this.tac) {
                boolean z2 = (this.joyPointer == -1 && this.lookPointer == -1) ? false : true;
                Iterator<Btn> it = this.buttons.iterator();
                while (it.hasNext()) {
                    if (it.next().pointer != -1) {
                        z2 = true;
                    }
                }
                int round2 = z2 ? round : Math.round(round * idleFactor());
                float f2 = this.joyX;
                float f3 = this.joyY;
                float f4 = f2 - this.joyBaseX;
                float f5 = f3 - this.joyBaseY;
                float hypot = (float) Math.hypot(f4, f5);
                float f6 = this.joyR;
                if (hypot > f6) {
                    f2 = this.joyBaseX + ((f4 / hypot) * f6);
                    f3 = this.joyBaseY + ((f5 / hypot) * f6);
                }
                if (joyHidden()) {
                    i = round2;
                } else {
                    int round3 = Math.round(round2 * this.joy.op);
                    float f7 = this.joyBaseX;
                    float f8 = this.joyBaseY;
                    if (this.joyPointer != -1) {
                        f = f2;
                        i2 = round3;
                        z = true;
                    } else {
                        f = f2;
                        i2 = round3;
                        z = false;
                    }
                    drawTacJoy(canvas, i2, f7, f8, f, f3, z);
                    i = round2;
                    drawRunLock(canvas, i, f4, f5, hypot);
                }
                for (Btn btn : this.buttons) {
                    if (btn.visible && live(btn)) {
                        drawTac(canvas, btn, (btn.type == T_CONTEXT || appeared(btn) || (btn.type == T_FUEL && fuelPct() <= 20)) ? round : i);
                    }
                }
                if (this.sch == 4) {
                    drawRange(canvas, round);
                }
                if (this.sch == 3) {
                    drawTiltHint(canvas);
                }
                drawCurtain(canvas, round);
                drawWheel(canvas);
                return;
            }
            if (!joyHidden()) {
                int round4 = Math.round(round * this.joy.op);
                this.fill.setColor(16777215);
                this.fill.setAlpha(this.joyPointer != -1 ? round4 / 3 : round4 / T_JOY);
                canvas.drawCircle(this.joyBaseX, this.joyBaseY, this.joyR, this.fill);
                this.stroke.setColor(16777215);
                this.stroke.setAlpha(round4);
                canvas.drawCircle(this.joyBaseX, this.joyBaseY, this.joyR, this.stroke);
                float f9 = this.joyX;
                float f10 = this.joyY;
                float f11 = f9 - this.joyBaseX;
                float f12 = f10 - this.joyBaseY;
                float hypot2 = (float) Math.hypot(f11, f12);
                float f13 = this.joyR;
                if (hypot2 > f13) {
                    f9 = this.joyBaseX + ((f11 / hypot2) * f13);
                    f10 = this.joyBaseY + ((f12 / hypot2) * f13);
                }
                this.fill.setColor(14725168);
                this.fill.setAlpha(round4);
                canvas.drawCircle(f9, f10, this.joyR * 0.42f, this.fill);
                drawRunLock(canvas, round4, f11, f12, hypot2);
            }
            for (Btn btn2 : this.buttons) {
                if (btn2.visible && live(btn2)) {
                    drawButton(canvas, btn2, round);
                }
            }
            drawPopup(canvas, round);
        }
    }

    private void drawEditBack(Canvas canvas) {
        Bitmap bitmap = this.editBackdrop;
        if (bitmap != null && !bitmap.isRecycled()) {
            this.backRect.set(0.0f, 0.0f, getWidth(), getHeight());
            this.bmp.setAlpha(255);
            canvas.drawBitmap(this.editBackdrop, (Rect) null, this.backRect, this.bmp);
            this.fill.setColor(-16777216);
            this.fill.setAlpha(96);
            canvas.drawRect(this.backRect, this.fill);
        }
        if (this.sheet) {
            return;
        }
        float f = this.unit;
        float f2 = 0.055f * f;
        float max = Math.max(1.0f, f * 0.0017f);
        this.fill.setColor(-1251366);
        this.fill.setAlpha(50);
        float f3 = f2 / 2.0f;
        for (float f4 = f3; f4 < getHeight(); f4 += f2) {
            for (float f5 = f3; f5 < getWidth(); f5 += f2) {
                canvas.drawCircle(f5, f4, max, this.fill);
            }
        }
    }

    private void drawGuides(Canvas canvas) {
        if (this.guideX >= 0.0f || this.guideY >= 0.0f) {
            PathEffect pathEffect = this.stroke.getPathEffect();
            Paint paint = this.stroke;
            float f = this.unit;
            paint.setPathEffect(new DashPathEffect(new float[]{0.012f * f, f * 0.01f}, 0.0f));
            this.stroke.setStrokeWidth(Math.max(1.5f, this.unit * 0.0022f));
            this.stroke.setColor(ACC);
            this.stroke.setAlpha(200);
            float f2 = this.guideX;
            if (f2 >= 0.0f) {
                canvas.drawLine(f2, 0.0f, f2, getHeight(), this.stroke);
            }
            float f3 = this.guideY;
            if (f3 >= 0.0f) {
                canvas.drawLine(0.0f, f3, getWidth(), this.guideY, this.stroke);
            }
            this.stroke.setPathEffect(pathEffect);
            this.stroke.setStrokeWidth(this.unit * 0.004f);
        }
    }

    private void drawEdit(Canvas canvas, int i) {
        drawEditBack(canvas);
        drawGuides(canvas);
        if (this.tac) {
            drawTacJoy(canvas, Math.round(i * Math.max(IDLE_ALPHA, this.joy.op)), this.joy.x, this.joy.y, this.joy.x, this.joy.y, false);
            this.txt.setColor(CREAM);
            this.txt.setAlpha(255);
            this.txt.setTextSize(Math.max(this.unit * 0.022f, this.joy.r * 0.16f));
            canvas.drawText(Lang.t(this.joy.label), this.joy.x, this.joy.y + this.joy.r + (this.txt.getTextSize() * 1.2f), this.txt);
            for (Btn btn : this.buttons) {
                if (btn.visible) {
                    drawTac(canvas, btn, i);
                }
            }
            drawSelection(canvas);
            return;
        }
        this.fill.setColor(16777215);
        this.fill.setAlpha(i / 4);
        canvas.drawCircle(this.joy.x, this.joy.y, this.joy.r, this.fill);
        this.stroke.setColor(16777215);
        this.stroke.setAlpha(i);
        canvas.drawCircle(this.joy.x, this.joy.y, this.joy.r, this.stroke);
        this.fill.setColor(14725168);
        this.fill.setAlpha(i);
        canvas.drawCircle(this.joy.x, this.joy.y, this.joy.r * 0.42f, this.fill);
        this.txt.setColor(CREAM);
        this.txt.setTextSize(Math.max(this.unit * 0.022f, this.joy.r * 0.16f));
        canvas.drawText(Lang.t(this.joy.label), this.joy.x, this.joy.y + this.joy.r + (this.txt.getTextSize() * 1.2f), this.txt);
        for (Btn btn2 : this.buttons) {
            if (btn2.visible) {
                drawButton(canvas, btn2, i);
            }
        }
        drawSelection(canvas);
    }

    private void drawSelection(Canvas canvas) {
        Btn btn = this.sel;
        if (btn == null) {
            return;
        }
        float f = this.unit * 0.014f;
        float f2 = (((btn.type == T_CONTEXT || this.sel.pill) && this.sel.pillW > this.sel.r) ? this.sel.pillW : this.sel.r) + f;
        float f3 = this.sel.r + f;
        PathEffect pathEffect = this.stroke.getPathEffect();
        Paint paint = this.stroke;
        float f4 = this.unit;
        int i = 0;
        paint.setPathEffect(new DashPathEffect(new float[]{0.011f * f4, f4 * 0.008f}, 0.0f));
        this.stroke.setStrokeWidth(Math.max(1.5f, this.unit * 0.0028f));
        this.stroke.setColor(ACC);
        this.stroke.setAlpha(255);
        canvas.drawRect(this.sel.x - f2, this.sel.y - f3, this.sel.x + f2, this.sel.y + f3, this.stroke);
        this.stroke.setPathEffect(pathEffect);
        float f5 = this.unit * 0.009f;
        this.fill.setColor(ACC);
        this.fill.setAlpha(255);
        while (i < 4) {
            float f6 = i % 2 == 0 ? this.sel.x - f2 : this.sel.x + f2;
            float f7 = this.sel.y;
            float f8 = i < 2 ? f7 - f3 : f7 + f3;
            canvas.drawRect(f6 - f5, f8 - f5, f6 + f5, f8 + f5, this.fill);
            i++;
        }
        Btn btn2 = this.sel;
        Btn btn3 = this.joy;
        String str = btn2 == btn3 ? btn3.label : btn2.label;
        String str2 = str + " · " + Math.round(this.sel.sz * 100.0f) + "%";
        float f9 = this.unit * 0.02f;
        Typeface typeface = this.txt.getTypeface();
        this.txt.setTypeface(MONO);
        this.txt.setTextSize(f9);
        float measureText = (this.txt.measureText(str2) / 2.0f) + (RING_INNER * f9);
        float f10 = this.sel.y + f3 + (1.2f * f9);
        if (f10 + f9 > getHeight()) {
            f10 = (this.sel.y - f3) - (1.0f * f9);
        }
        float max = Math.max(measureText, Math.min(getWidth() - measureText, this.sel.x));
        float f11 = f9 * 0.3f;
        canvas.drawRoundRect(max - measureText, f10 - (0.85f * f9), max + measureText, f10 + (0.65f * f9), f11, f11, this.fill);
        this.txt.setColor(-15396085);
        this.txt.setAlpha(255);
        canvas.drawText(str2, max, f10 + (f9 * 0.25f), this.txt);
        this.txt.setTypeface(typeface);
        this.stroke.setStrokeWidth(this.unit * 0.004f);
    }

    private void drawButton(Canvas canvas, Btn btn, int i) {
        if (btn.type == T_FUEL) {
            drawFuel(canvas, btn, i);
            return;
        }
        int round = Math.round(i * (this.editing ? Math.max(IDLE_ALPHA, btn.op) : btn.op));
        int i2 = -1;
        boolean z = btn.on || btn.pointer != -1;
        int i3 = ((btn.items == null || btn.count != 0) && !(this.saw && reloadUseless(btn))) ? round : (round * 2) / T_MENU;
        drawFuelRing(canvas, btn, round);
        Bitmap bitmap = btn.icon;
        int i4 = CREAM;
        if (bitmap != null) {
            this.bmp.setAlpha(Math.min(255, z ? 255 : i3 + 50));
            float f = btn.r;
            if (z) {
                f *= 0.93f;
            }
            this.iconRect.set(btn.x - f, btn.y - f, btn.x + f, btn.y + f);
            canvas.drawBitmap(btn.icon, (Rect) null, this.iconRect, this.bmp);
            if (z) {
                this.stroke.setColor(14725168);
                this.stroke.setAlpha(255);
                this.stroke.setStrokeWidth(this.unit * 0.008f);
                canvas.drawCircle(btn.x, btn.y, btn.r, this.stroke);
                this.stroke.setStrokeWidth(this.unit * 0.004f);
            }
            if (!this.sheetDrawing && (this.editing || btn.showLabel)) {
                this.txt.setColor(CREAM);
                this.txt.setAlpha(Math.min(255, round + 80));
                this.txt.setTextSize(Math.max(this.unit * 0.02f, btn.r * 0.26f));
                canvas.drawText(Lang.t(btn.label), btn.x, btn.y + btn.r + (this.txt.getTextSize() * 1.1f), this.txt);
            }
        } else {
            this.fill.setColor(z ? 14725168 : 2106392);
            this.fill.setAlpha(z ? Math.min(255, i3 + 60) : i3);
            canvas.drawCircle(btn.x, btn.y, btn.r, this.fill);
            this.stroke.setColor(15262936);
            this.stroke.setAlpha(i3);
            canvas.drawCircle(btn.x, btn.y, btn.r, this.stroke);
            Paint paint = this.txt;
            if (z) {
                i4 = -15395313;
            }
            paint.setColor(i4);
            this.txt.setAlpha(Math.min(255, i3 + 80));
            this.txt.setTextSize(Math.max(this.unit * 0.022f, btn.r * (btn.label.length() > T_JOY ? 0.3f : 0.38f)));
            canvas.drawText(Lang.t(btn.label), btn.x, btn.y + (this.txt.getTextSize() * 0.35f), this.txt);
        }
        if (btn.items != null) {
            i2 = btn.count;
        } else if (btn.contents != null) {
            i2 = popupCount(btn);
        }
        if (i2 < 0 || this.editing) {
            return;
        }
        float max = Math.max(this.unit * 0.018f, btn.r * 0.36f);
        float f2 = btn.x + (btn.r * 0.72f);
        float f3 = btn.y + (btn.r * 0.72f);
        this.fill.setColor(i2 == 0 ? 5921360 : 14725168);
        this.fill.setAlpha(Math.min(255, round + 80));
        canvas.drawCircle(f2, f3, max, this.fill);
        this.txt.setColor(-15395313);
        this.txt.setTextSize(max * 1.15f);
        canvas.drawText(Lang.t(i2 > 99 ? "99" : String.valueOf(i2)), f2, f3 + (this.txt.getTextSize() * 0.36f), this.txt);
    }
}
