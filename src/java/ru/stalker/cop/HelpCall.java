package ru.stalker.cop;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.libtorrent4j.SessionHandle;
import ru.stalker.cop.ShopApi;

/* loaded from: classes.dex */
final class HelpCall extends View {
    private static final int ARRIVED = 5;
    private static final int ASK = 1;
    private static final int CALLING = 3;
    private static final int CAME = 4;
    private static final int CREAM = -1252408;
    private static final int DIM = -6646140;
    private static final int GOLD = -871885;
    private static final int GOLD_HI = -11414;
    private static final int GREEN = -8464041;
    private static final int IDLE = 0;
    private static final int IN_ASK = 2;
    private static final int IN_GOING = 3;
    private static final int IN_NONE = 0;
    private static final int IN_PILL = 4;
    private static final int IN_SHOW = 1;
    private static final Map<String, String> LEVELS = new HashMap();
    private static final int NOBODY = 6;
    private static final int OPENING = 2;
    private static final int PANEL_BOT = -166785526;
    private static final int PANEL_TOP = -165667305;
    static final String PREF = "help_call";
    static final String PREF_X = "help_call_x";
    static final String PREF_Y = "help_call_y";
    private static final int RED = -1756629;
    private static final int RED_HI = -42428;
    private static final int RED_LO = -7464170;
    private static final int STEEL = -12961748;
    private static final int TEXT = -1514280;
    private final Bitmap artBadge;
    private final Bitmap artGrip;
    private final Bitmap artRadar;
    private Bitmap avatarBmp;
    private int avatarFor;
    private final RectF bClose;
    private final RectF bPrimary;
    private final RectF bSecond;
    private final RectF bThird;
    private final float br;
    private boolean busy;
    private float bx;
    private float by;
    private boolean cameFailed;
    private float chipX;
    private final float d;
    private long downAt;
    private float downX;
    private float downY;
    private boolean dragging;
    private String error;
    private boolean expanded;
    private final Handler h;
    private int helpId;
    private String helperNick;
    private int helperPortrait;
    private final Host host;
    private long inAt;
    private String inError;
    private int inState;
    private JSONObject incoming;
    private final ExecutorService io;
    private long lastCallsPoll;
    private int lastGuests;
    private long lastIncomingAt;
    private String lastLevel;
    private String lastLevelTitle;
    private long lastPoll;
    private int left;
    private long leftAt;
    private int online;
    private final Paint p;
    private final RectF panel;
    private final Path path;
    private final SharedPreferences prefs;
    private boolean pressBtn;
    private int pressed;
    private final RectF r;
    private JSONObject room;
    private final RectF rr;
    private final Set<Integer> seen;
    private float startBX;
    private float startBY;
    private boolean started;
    private int state;
    private long stateAt;
    private final TextPaint tBig;
    private final TextPaint tBody;
    private final TextPaint tBtn;
    private final TextPaint tSmall;
    private final TextPaint tTitle;
    private final Runnable tick;
    private final Vibrator vib;
    private boolean wasVisible;

    interface Host {
        boolean allowed();

        int coopMode();

        void goHelp(JSONObject jSONObject);

        int guests();

        String level();

        void openSquad(JSONObject jSONObject);

        void quickSave();

        String roomId();

        String squadMode();

        boolean visibleNow();
    }

    HelpCall(Context context, Host host) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.io = Executors.newSingleThreadExecutor();
        this.p = new Paint(3);
        TextPaint textPaint = new TextPaint(1);
        this.tTitle = textPaint;
        TextPaint textPaint2 = new TextPaint(1);
        this.tBody = textPaint2;
        TextPaint textPaint3 = new TextPaint(1);
        this.tSmall = textPaint3;
        TextPaint textPaint4 = new TextPaint(1);
        this.tBtn = textPaint4;
        TextPaint textPaint5 = new TextPaint(1);
        this.tBig = textPaint5;
        this.r = new RectF();
        this.rr = new RectF();
        this.path = new Path();
        this.bx = -1.0f;
        this.by = -1.0f;
        this.state = 0;
        this.online = -1;
        this.helperNick = "";
        this.error = "";
        this.helperPortrait = 1;
        this.inState = 0;
        this.seen = new HashSet();
        this.inError = "";
        this.bPrimary = new RectF();
        this.bSecond = new RectF();
        this.bThird = new RectF();
        this.bClose = new RectF();
        this.panel = new RectF();
        this.pressed = -1;
        this.avatarFor = -1;
        this.lastPoll = -100000L;
        this.lastCallsPoll = -100000L;
        this.tick = new Runnable() { // from class: ru.stalker.cop.HelpCall.1
            @Override // java.lang.Runnable
            public void run() {
                if (HelpCall.this.started) {
                    HelpCall.this.step();
                    boolean isAnimating = HelpCall.this.isAnimating();
                    if (isAnimating) {
                        HelpCall.this.invalidate();
                    }
                    HelpCall.this.h.postDelayed(this, isAnimating ? 16L : 500L);
                }
            }
        };
        this.expanded = true;
        this.host = host;
        this.prefs = context.getSharedPreferences("launcher_cop", 4);
        this.vib = (Vibrator) context.getSystemService("vibrator");
        this.d = context.getResources().getDisplayMetrics().density * SocialApi.plaqueScale(context);
        this.br = dp(22.0f);
        textPaint.setTypeface(SettingsWidgets.COND);
        textPaint.setColor(CREAM);
        textPaint.setLetterSpacing(0.06f);
        textPaint5.setTypeface(SettingsWidgets.COND);
        textPaint5.setColor(CREAM);
        textPaint2.setTypeface(SettingsWidgets.COND_REG);
        textPaint2.setColor(TEXT);
        textPaint3.setTypeface(SettingsWidgets.COND);
        textPaint3.setColor(DIM);
        textPaint3.setLetterSpacing(0.08f);
        textPaint4.setTypeface(SettingsWidgets.COND);
        textPaint4.setColor(-1);
        textPaint4.setLetterSpacing(0.08f);
        textPaint4.setTextAlign(Paint.Align.CENTER);
        setWillNotDraw(false);
        this.artBadge = art(ru.stalker.soc.R.drawable.cop__help_badge);
        this.artRadar = art(ru.stalker.soc.R.drawable.cop__help_radar);
        this.artGrip = art(ru.stalker.soc.R.drawable.cop__help_grip);
    }

    private Bitmap art(int i) {
        try {
            return BitmapFactory.decodeResource(getResources(), i);
        } catch (Throwable unused) {
            return null;
        }
    }

    private float dp(float f) {
        return f * this.d;
    }

    static String errorText(ShopApi.Reply reply) {
        String optString;
        if (reply == null || reply.body == null) {
            return "Нет связи с сервером — проверьте интернет";
        }
        optString = reply.body.optString("error", "");
        optString.hashCode();
        switch (optString) {
            case "banned":
                return "Профиль заблокирован";
            case "":
                return "Нет связи с сервером — проверьте интернет";
            case "key":
                return "Профиль этого телефона не подтверждён — откройте «Сталкеры» в лаунчере";
            case "slow down":
                return "Слишком часто — подождите немного";
            case "no profile":
                return "Сначала заведите профиль в «Сталкерах» — по нему вас узнают другие сталкеры";
            default:
                return optString.matches(".*[А-Яа-яЁё].*") ? optString : "Сервер не принял запрос — попробуйте позже";
        }
    }

    static boolean enabled(Context context) {
        return context.getSharedPreferences("launcher_cop", 4).getBoolean(PREF, false);
    }

    void start() {
        if (this.started) {
            return;
        }
        this.started = true;
        this.h.post(this.tick);
    }

    void stop() {
        this.started = false;
        this.h.removeCallbacksAndMessages(null);
        this.io.shutdownNow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isAnimating() {
        if (!this.host.visibleNow()) {
            return false;
        }
        if (this.state == 0 && this.inState == 0) {
            return showButton() && SystemClock.uptimeMillis() - this.stateAt < 1200;
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void step() {
        int i;
        int i2;
        boolean visibleNow = this.host.visibleNow();
        if (visibleNow != this.wasVisible) {
            this.wasVisible = visibleNow;
            invalidate();
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        int coopMode = this.host.coopMode();
        int i3 = this.state;
        if ((i3 == 3 || i3 == 4) && uptimeMillis - this.lastPoll > 4000) {
            this.lastPoll = uptimeMillis;
            pollMine();
        }
        int guests = this.host.guests();
        if (guests > this.lastGuests && ((i2 = this.state) == 3 || i2 == 4)) {
            setState(ARRIVED);
            buzz(new long[]{0, 60, 80, 60, 80, 140});
            this.h.postDelayed(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    HelpCall.this.m2181lambda$step$0$rustalkercopHelpCall();
                }
            }, 7000L);
        }
        this.lastGuests = guests;
        if (this.state == 4 && uptimeMillis - this.stateAt > 180000) {
            this.cameFailed = true;
            setState(NOBODY);
            buzz(new long[]{0, 60});
        }
        if (this.state == 3 && (i = this.left) > 0 && i - ((int) ((uptimeMillis - this.leftAt) / 1000)) <= 0 && uptimeMillis - this.lastPoll > 1500) {
            this.lastPoll = uptimeMillis;
            pollMine();
        }
        if (visibleNow && this.host.allowed() && ((coopMode == 0 || (coopMode == 1 && guests == 0)) && this.state == 0 && this.inState == 0 && uptimeMillis - this.lastCallsPoll > 15000 && !SocialApi.quiet(getContext()))) {
            this.lastCallsPoll = uptimeMillis;
            pollCalls();
        }
        if (this.inState != 1 || uptimeMillis - this.inAt <= 30000) {
            return;
        }
        setIn(4);
    }

    /* renamed from: lambda$step$0$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2181lambda$step$0$rustalkercopHelpCall() {
        if (this.state == ARRIVED) {
            setState(0);
        }
    }

    private void setState(int i) {
        this.state = i;
        this.stateAt = SystemClock.uptimeMillis();
        this.pressed = -1;
        if (i != 1 && i != NOBODY) {
            this.error = "";
        }
        invalidate();
    }

    private void setIn(int i) {
        this.inState = i;
        this.inAt = SystemClock.uptimeMillis();
        this.pressed = -1;
        if (i != 2) {
            this.inError = "";
        }
        invalidate();
    }

    private void buzz(long[] jArr) {
        if (this.vib == null || !this.prefs.getBoolean("vibro", true)) {
            return;
        }
        try {
            this.vib.vibrate(VibrationEffect.createWaveform(jArr, -1));
        } catch (Exception unused) {
        }
    }

    private boolean showButton() {
        int coopMode;
        if (this.host.allowed() && this.inState == 0 && (coopMode = this.host.coopMode()) != 2 && coopMode != 3) {
            return coopMode != 1 || this.host.guests() < 2;
        }
        return false;
    }

    private void pollMine() {
        if (this.busy) {
            return;
        }
        this.busy = true;
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2180lambda$pollMine$2$rustalkercopHelpCall();
            }
        });
    }

    /* renamed from: lambda$pollMine$2$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2180lambda$pollMine$2$rustalkercopHelpCall() {
        final JSONObject jSONObject;
        ShopApi.Reply reply;
        final JSONObject jSONObject2 = null;
        try {
            reply = SocialApi.get("help?me=" + SocialApi.id(getContext()) + "&g=cop");
        } catch (Exception unused) {
        }
        if (reply != null && reply.ok()) {
            jSONObject = reply.body;
            try {
                jSONObject2 = reply.body.optJSONObject("mine");
            } catch (Exception unused2) {
            }
            this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    HelpCall.this.m2179lambda$pollMine$1$rustalkercopHelpCall(jSONObject, jSONObject2);
                }
            });
        }
        jSONObject = null;
        this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2179lambda$pollMine$1$rustalkercopHelpCall(jSONObject, jSONObject2);
            }
        });
    }

    /* renamed from: lambda$pollMine$1$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2179lambda$pollMine$1$rustalkercopHelpCall(JSONObject jSONObject, JSONObject jSONObject2) {
        this.busy = false;
        if (jSONObject != null && jSONObject.has("online")) {
            this.online = jSONObject.optInt("online", this.online);
        }
        if (jSONObject2 == null || jSONObject2.optInt("id") != this.helpId) {
            return;
        }
        applyMine(jSONObject2);
    }

    private void applyMine(JSONObject jSONObject) {
        this.online = jSONObject.optInt("online", this.online);
        this.left = jSONObject.optInt("left");
        this.leftAt = SystemClock.uptimeMillis();
        String optString = jSONObject.optString("state");
        JSONObject optJSONObject = jSONObject.optJSONObject("helper");
        if ("came".equals(optString) && this.state == 3) {
            this.helperNick = optJSONObject != null ? optJSONObject.optString("nick") : "Сталкер";
            this.helperPortrait = optJSONObject != null ? optJSONObject.optInt("portrait", 1) : 1;
            setState(4);
            buzz(new long[]{0, 40, 60, 40});
            return;
        }
        if (("expired".equals(optString) || "canceled".equals(optString)) && this.state == 3) {
            setState("expired".equals(optString) ? NOBODY : 0);
        }
    }

    private void pollCalls() {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2178lambda$pollCalls$4$rustalkercopHelpCall();
            }
        });
    }

    /* renamed from: lambda$pollCalls$4$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2178lambda$pollCalls$4$rustalkercopHelpCall() {
        final JSONArray jSONArray = null;
        final int i = -1;
        try {
            ShopApi.Reply reply = SocialApi.get("help?me=" + SocialApi.id(getContext()) + "&g=cop");
            if (reply != null && reply.ok()) {
                jSONArray = reply.body.optJSONArray("calls");
                i = reply.body.optInt("online", -1);
            }
        } catch (Exception unused) {
        }
        this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2177lambda$pollCalls$3$rustalkercopHelpCall(i, jSONArray);
            }
        });
    }

    /* renamed from: lambda$pollCalls$3$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2177lambda$pollCalls$3$rustalkercopHelpCall(int i, JSONArray jSONArray) {
        if (i >= 0) {
            this.online = i;
        }
        if (jSONArray != null && this.inState == 0 && this.state == 0) {
            if (this.lastIncomingAt == 0 || SystemClock.uptimeMillis() - this.lastIncomingAt >= 600000) {
                for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                    JSONObject optJSONObject = jSONArray.optJSONObject(i2);
                    if (optJSONObject != null && !this.seen.contains(Integer.valueOf(optJSONObject.optInt("id")))) {
                        this.seen.add(Integer.valueOf(optJSONObject.optInt("id")));
                        this.incoming = optJSONObject;
                        try {
                            optJSONObject.put("_at", SystemClock.uptimeMillis());
                        } catch (JSONException unused) {
                        }
                        this.lastIncomingAt = SystemClock.uptimeMillis();
                        setIn(4);
                        buzz(new long[]{0, 60});
                        return;
                    }
                }
            }
        }
    }

    private void call() {
        this.cameFailed = false;
        setState(2);
        final String level = this.host.level();
        final String squadMode = this.host.squadMode();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2172lambda$call$7$rustalkercopHelpCall(squadMode, level);
            }
        });
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x007a A[Catch: Exception -> 0x00cb, InterruptedException -> 0x00d7, TryCatch #2 {InterruptedException -> 0x00d7, Exception -> 0x00cb, blocks: (B:3:0x0001, B:5:0x000c, B:9:0x001a, B:12:0x0026, B:14:0x003f, B:15:0x0045, B:17:0x0054, B:19:0x005a, B:21:0x0066, B:23:0x007a, B:26:0x0083, B:28:0x0093, B:29:0x0098, B:31:0x00a6, B:41:0x00ad, B:36:0x00b7, B:38:0x00bd, B:39:0x00c6, B:48:0x006b), top: B:2:0x0001 }] */
    /* renamed from: lambda$call$7$ru-stalker-cop-HelpCall, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2172lambda$call$7$rustalkercopHelpCall(java.lang.String r15, java.lang.String r16) {
        /*
            r14 = this;
            r0 = 0
            org.json.JSONObject r1 = r14.room     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            ru.stalker.cop.HelpCall$Host r2 = r14.host     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            int r2 = r2.coopMode()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r3 = 1
            if (r2 != r3) goto L13
            ru.stalker.cop.HelpCall$Host r2 = r14.host     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            java.lang.String r2 = r2.roomId()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            goto L14
        L13:
            r2 = r0
        L14:
            java.lang.String r3 = "id"
            if (r1 != 0) goto L23
            if (r2 == 0) goto L23
            org.json.JSONObject r1 = new org.json.JSONObject     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r1.<init>()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            org.json.JSONObject r1 = r1.put(r3, r2)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
        L23:
            r2 = 0
            if (r1 != 0) goto L77
            java.lang.String r1 = "coop"
            java.lang.String r4 = "action"
            java.lang.String r5 = "create"
            java.lang.String r6 = "open"
            java.lang.Boolean r7 = java.lang.Boolean.valueOf(r2)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            java.lang.String r8 = "mode"
            java.lang.String r10 = "proto"
            r9 = 2
            java.lang.Integer r11 = java.lang.Integer.valueOf(r9)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            java.lang.String r12 = "level"
            if (r16 != 0) goto L43
            java.lang.Object r9 = org.json.JSONObject.NULL     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r13 = r9
            goto L45
        L43:
            r13 = r16
        L45:
            r9 = r15
            java.lang.Object[] r15 = new java.lang.Object[]{r4, r5, r6, r7, r8, r9, r10, r11, r12, r13}     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            org.json.JSONObject r15 = ru.stalker.cop.SocialApi.body(r15)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            ru.stalker.cop.ShopApi$Reply r15 = ru.stalker.cop.SocialApi.post(r1, r15)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            if (r15 == 0) goto L63
            boolean r1 = r15.ok()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            if (r1 == 0) goto L63
            org.json.JSONObject r1 = r15.body     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            java.lang.String r4 = "room"
            org.json.JSONObject r1 = r1.optJSONObject(r4)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            goto L64
        L63:
            r1 = r0
        L64:
            if (r1 != 0) goto L6b
            java.lang.String r15 = errorText(r15)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            goto L78
        L6b:
            android.os.Handler r15 = r14.h     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            ru.stalker.cop.HelpCall$$ExternalSyntheticLambda8 r4 = new ru.stalker.cop.HelpCall$$ExternalSyntheticLambda8     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r4.<init>()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r15.post(r4)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r14.room = r1     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
        L77:
            r15 = r0
        L78:
            if (r15 != 0) goto Lcd
            r4 = 2500(0x9c4, double:1.235E-320)
            java.lang.Thread.sleep(r4)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            r4 = r0
        L80:
            r5 = 6
            if (r2 >= r5) goto Lb5
            java.lang.String r4 = "help"
            java.lang.String r5 = "action"
            java.lang.String r6 = "call"
            java.lang.String r7 = "room"
            java.lang.String r8 = r1.optString(r3)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            java.lang.String r9 = "level"
            if (r16 != 0) goto L96
            java.lang.Object r10 = org.json.JSONObject.NULL     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            goto L98
        L96:
            r10 = r16
        L98:
            java.lang.Object[] r5 = new java.lang.Object[]{r5, r6, r7, r8, r9, r10}     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            org.json.JSONObject r5 = ru.stalker.cop.SocialApi.body(r5)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            ru.stalker.cop.ShopApi$Reply r4 = ru.stalker.cop.SocialApi.post(r4, r5)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            if (r4 == 0) goto Lad
            boolean r5 = r4.ok()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            if (r5 == 0) goto Lad
            goto Lb5
        Lad:
            r5 = 1500(0x5dc, double:7.41E-321)
            java.lang.Thread.sleep(r5)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            int r2 = r2 + 1
            goto L80
        Lb5:
            if (r4 == 0) goto Lc6
            boolean r1 = r4.ok()     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            if (r1 == 0) goto Lc6
            org.json.JSONObject r1 = r4.body     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            java.lang.String r2 = "mine"
            org.json.JSONObject r0 = r1.optJSONObject(r2)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            goto Lcd
        Lc6:
            java.lang.String r15 = errorText(r4)     // Catch: java.lang.Exception -> Lcb java.lang.InterruptedException -> Ld7
            goto Lcd
        Lcb:
            java.lang.String r15 = "Нет связи с сервером"
        Lcd:
            android.os.Handler r1 = r14.h
            ru.stalker.cop.HelpCall$$ExternalSyntheticLambda9 r2 = new ru.stalker.cop.HelpCall$$ExternalSyntheticLambda9
            r2.<init>()
            r1.post(r2)
        Ld7:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.HelpCall.m2172lambda$call$7$rustalkercopHelpCall(java.lang.String, java.lang.String):void");
    }

    /* renamed from: lambda$call$5$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2170lambda$call$5$rustalkercopHelpCall(JSONObject jSONObject) {
        this.host.openSquad(jSONObject);
    }

    /* renamed from: lambda$call$6$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2171lambda$call$6$rustalkercopHelpCall(String str, JSONObject jSONObject) {
        if (str != null || jSONObject == null) {
            if (str == null) {
                str = "Не удалось подать сигнал";
            }
            this.error = str;
            setState(1);
            return;
        }
        this.helpId = jSONObject.optInt("id");
        this.online = jSONObject.optInt("online", this.online);
        this.left = jSONObject.optInt("left", 300);
        this.leftAt = SystemClock.uptimeMillis();
        this.lastPoll = SystemClock.uptimeMillis();
        this.lastGuests = this.host.guests();
        this.expanded = true;
        setState(3);
        buzz(new long[]{0, 30, 50, 30});
    }

    private void cancelCall() {
        setState(0);
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                SocialApi.post("help", SocialApi.body("action", "cancel"));
            }
        });
    }

    private void skipIncoming() {
        final JSONObject jSONObject = this.incoming;
        setIn(0);
        if (jSONObject == null) {
            return;
        }
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                SocialApi.post("help", SocialApi.body("action", "skip", "help", Integer.valueOf(jSONObject.optInt("id"))));
            }
        });
    }

    private void answer(final boolean z) {
        final JSONObject jSONObject = this.incoming;
        if (jSONObject == null) {
            return;
        }
        if (z) {
            this.host.quickSave();
        }
        setIn(3);
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2169lambda$answer$11$rustalkercopHelpCall(z, jSONObject);
            }
        });
    }

    /* renamed from: lambda$answer$11$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2169lambda$answer$11$rustalkercopHelpCall(boolean z, JSONObject jSONObject) {
        String errorText;
        final JSONObject optJSONObject;
        final String str = null;
        if (z) {
            try {
                Thread.sleep(1800L);
            } catch (InterruptedException unused) {
                return;
            } catch (Exception unused2) {
                errorText = "Нет связи с сервером";
            }
        }
        ShopApi.Reply post = SocialApi.post("help", SocialApi.body("action", "answer", "help", Integer.valueOf(jSONObject.optInt("id"))));
        if (post == null || !post.ok()) {
            errorText = errorText(post);
            str = errorText;
            optJSONObject = null;
            this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    HelpCall.this.m2168lambda$answer$10$rustalkercopHelpCall(optJSONObject, str);
                }
            });
        }
        optJSONObject = post.body.optJSONObject("room");
        this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                HelpCall.this.m2168lambda$answer$10$rustalkercopHelpCall(optJSONObject, str);
            }
        });
    }

    /* renamed from: lambda$answer$10$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2168lambda$answer$10$rustalkercopHelpCall(JSONObject jSONObject, String str) {
        if (jSONObject != null) {
            this.host.goHelp(jSONObject);
            return;
        }
        if (str == null) {
            str = "Отряд уже распущен";
        }
        this.inError = str;
        setIn(2);
    }

    private boolean modal() {
        int i;
        int i2 = this.state;
        return i2 == 1 || i2 == 2 || i2 == NOBODY || (i = this.inState) == 2 || i == 3;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int i;
        int i2;
        if (!this.host.visibleNow()) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        int i3 = this.state;
        boolean z = i3 == 3 || i3 == 4 || i3 == ARRIVED || (i2 = this.inState) == 1 || i2 == 4;
        if (actionMasked == 0) {
            int hit = hit(x, y);
            this.pressed = hit;
            if (hit >= 0) {
                invalidate();
                return true;
            }
            boolean z2 = this.expanded && ((i = this.state) == 3 || i == 4);
            if (showButton() && !modal() && !z2 && Math.hypot(x - this.bx, y - this.by) < this.br * 1.35f) {
                this.pressBtn = true;
                this.dragging = false;
                this.downX = x;
                this.downY = y;
                this.startBX = this.bx;
                this.startBY = this.by;
                this.downAt = SystemClock.uptimeMillis();
                invalidate();
                return true;
            }
            if (!modal()) {
                return z && this.panel.contains(x, y);
            }
            if (!this.panel.contains(x, y)) {
                int i4 = this.state;
                if (i4 == 1 || i4 == NOBODY) {
                    setState(0);
                } else if (this.inState == 2) {
                    setIn(1);
                }
            }
            return true;
        }
        if (!this.pressBtn) {
            int i5 = this.pressed;
            if (i5 < 0) {
                return modal();
            }
            if (actionMasked == 1) {
                this.pressed = -1;
                if (hit(x, y) == i5) {
                    performHapticFeedback(1);
                    onPress(i5);
                }
                invalidate();
            } else if (actionMasked == 3) {
                this.pressed = -1;
                invalidate();
            }
            return true;
        }
        if (actionMasked == 2) {
            if (!this.dragging && ((Math.abs(x - this.downX) > dp(10.0f) || Math.abs(y - this.downY) > dp(10.0f)) && SystemClock.uptimeMillis() - this.downAt > 140)) {
                this.dragging = true;
            }
            if (this.dragging) {
                this.bx = clamp((this.startBX + x) - this.downX, this.br + dp(4.0f), (getWidth() - this.br) - dp(4.0f));
                this.by = clamp((this.startBY + y) - this.downY, this.br + dp(4.0f), (getHeight() - this.br) - dp(18.0f));
                invalidate();
            }
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.pressBtn = false;
            if (this.dragging) {
                this.prefs.edit().putFloat(PREF_X, this.bx / getWidth()).putFloat(PREF_Y, this.by / getHeight()).apply();
            } else if (actionMasked == 1) {
                performHapticFeedback(1);
                onButton();
            }
            this.dragging = false;
            invalidate();
        }
        return true;
    }

    private static float clamp(float f, float f2, float f3) {
        return Math.max(f2, Math.min(f3, f));
    }

    private int hit(float f, float f2) {
        int i;
        int i2;
        if (!modal() && (i = this.state) != 3 && i != 4 && i != ARRIVED && (i2 = this.inState) != 1 && i2 != 4) {
            return -1;
        }
        if (this.bPrimary.width() > 0.0f && this.bPrimary.contains(f, f2)) {
            return 0;
        }
        if (this.bSecond.width() > 0.0f && this.bSecond.contains(f, f2)) {
            return 1;
        }
        if (this.bThird.width() <= 0.0f || !this.bThird.contains(f, f2)) {
            return (this.bClose.width() <= 0.0f || !this.bClose.contains(f, f2)) ? -1 : 3;
        }
        return 2;
    }

    private void onButton() {
        int i = this.state;
        if (i == 0 || i == ARRIVED) {
            this.error = "";
            setState(1);
            this.lastCallsPoll = 0L;
            this.io.execute(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    HelpCall.this.m2176lambda$onButton$14$rustalkercopHelpCall();
                }
            });
            return;
        }
        if (i == 3 || i == 4) {
            this.expanded = !this.expanded;
            this.stateAt = SystemClock.uptimeMillis();
            invalidate();
        } else if (i == NOBODY) {
            setState(1);
        }
    }

    /* renamed from: lambda$onButton$14$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2176lambda$onButton$14$rustalkercopHelpCall() {
        try {
            ShopApi.Reply reply = SocialApi.get("help?me=" + SocialApi.id(getContext()) + "&g=cop");
            if (reply != null && !reply.ok() && reply.code != 429) {
                final String errorText = errorText(reply);
                this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        HelpCall.this.m2174lambda$onButton$12$rustalkercopHelpCall(errorText);
                    }
                });
            }
            if (reply != null && reply.ok() && reply.body.has("online")) {
                final int optInt = reply.body.optInt("online");
                this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        HelpCall.this.m2175lambda$onButton$13$rustalkercopHelpCall(optInt);
                    }
                });
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$onButton$12$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2174lambda$onButton$12$rustalkercopHelpCall(String str) {
        if (this.state == 1) {
            this.error = str;
        }
        invalidate();
    }

    /* renamed from: lambda$onButton$13$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2175lambda$onButton$13$rustalkercopHelpCall(int i) {
        this.online = i;
        invalidate();
    }

    private void onPress(int i) {
        int i2 = this.inState;
        if (i2 == 4) {
            if (i == 3) {
                skipIncoming();
                return;
            } else {
                setIn(1);
                return;
            }
        }
        if (i2 == 1) {
            if (i == 0) {
                setIn(2);
                return;
            } else {
                if (i == 1 || i == 3) {
                    skipIncoming();
                    return;
                }
                return;
            }
        }
        if (i2 == 2) {
            if (i == 0) {
                answer(true);
                return;
            } else if (i == 1) {
                answer(false);
                return;
            } else {
                setIn(1);
                return;
            }
        }
        int i3 = this.state;
        if (i3 == 1) {
            if (i == 0) {
                call();
                return;
            } else {
                setState(0);
                return;
            }
        }
        if (i3 == 3) {
            if (i == 0 || i == 3) {
                this.expanded = false;
            } else if (i == 1) {
                cancelCall();
            }
            invalidate();
            return;
        }
        if (i3 == 4 || i3 == ARRIVED) {
            this.expanded = false;
            if (i3 == ARRIVED) {
                setState(0);
            }
            invalidate();
            return;
        }
        if (i3 != NOBODY) {
            return;
        }
        if (i == 0) {
            call();
        } else {
            setState(0);
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        float max;
        super.onSizeChanged(i, i2, i3, i4);
        float f = this.prefs.getFloat(PREF_X, -1.0f);
        float f2 = this.prefs.getFloat(PREF_Y, -1.0f);
        float f3 = i;
        this.bx = f > 0.0f ? clamp(f * f3, this.br + dp(4.0f), (f3 - this.br) - dp(4.0f)) : f3 * 0.78f;
        if (f2 > 0.0f) {
            float f4 = i2;
            max = clamp(f2 * f4, this.br + dp(4.0f), (f4 - this.br) - dp(18.0f));
        } else {
            max = Math.max(this.br + dp(6.0f), i2 * 0.075f);
        }
        this.by = max;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        int i2;
        this.bPrimary.setEmpty();
        this.bSecond.setEmpty();
        this.bThird.setEmpty();
        this.bClose.setEmpty();
        this.panel.setEmpty();
        if (this.host.visibleNow()) {
            long uptimeMillis = SystemClock.uptimeMillis();
            boolean z = (this.expanded && ((i2 = this.state) == 3 || i2 == 4)) || this.state == ARRIVED;
            if (showButton() && (i = this.state) != 1 && i != 2 && i != NOBODY && !z) {
                drawButton(canvas, uptimeMillis);
            }
            if (this.inState != 0) {
                drawIncoming(canvas, uptimeMillis);
            }
            switch (this.state) {
                case 1:
                case 2:
                case NOBODY /* 6 */:
                    drawAsk(canvas, uptimeMillis);
                    break;
                case 3:
                    if (this.expanded) {
                        drawCalling(canvas, uptimeMillis);
                        break;
                    }
                    break;
                case SessionHandle.DHT_ANNOUNCE_SSL_TORRENT /* 4 */:
                    if (this.expanded) {
                        drawCame(canvas, uptimeMillis);
                        break;
                    }
                    break;
                case ARRIVED /* 5 */:
                    drawArrived(canvas, uptimeMillis);
                    break;
            }
        }
    }

    private void drawButton(Canvas canvas, long j) {
        int i = this.state;
        boolean z = i == 3 || i == 4;
        float f = this.br * ((!this.pressBtn || this.dragging) ? 1.0f : 0.92f);
        int i2 = i == 4 ? GREEN : RED_HI;
        if (z) {
            float f2 = (j % 1600) / 1600.0f;
            this.p.setStyle(Paint.Style.STROKE);
            float f3 = 1.0f - f2;
            this.p.setStrokeWidth(dp(1.5f) * f3);
            this.p.setColor(SettingsWidgets.alpha(i2, f3 * 0.6f));
            canvas.drawCircle(this.bx, this.by, ((f2 * 0.7f) + 1.08f) * f, this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
        this.p.setColor(-1);
        float f4 = f * 1.35f;
        this.p.setShader(new RadialGradient(this.bx, this.by + dp(2.0f), f4, -1728053248, 0, Shader.TileMode.CLAMP));
        canvas.drawCircle(this.bx, this.by + dp(2.0f), f4, this.p);
        this.p.setShader(null);
        drawArt(canvas, this.artBadge, this.bx, this.by, f, 255);
        if (z) {
            float max = this.state == 3 ? Math.max(0.0f, leftNow() / 300.0f) : 1.0f;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(2.0f));
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setColor(i2);
            this.r.set((this.bx - f) - dp(2.5f), (this.by - f) - dp(2.5f), this.bx + f + dp(2.5f), this.by + f + dp(2.5f));
            canvas.drawArc(this.r, -90.0f, max * 360.0f, false, this.p);
            this.p.setStrokeCap(Paint.Cap.BUTT);
            this.p.setStyle(Paint.Style.FILL);
            String mmss = this.state == 3 ? mmss(leftNow()) : "ИДЁТ";
            this.tSmall.setTextSize(dp(9.5f));
            float measureText = (this.tSmall.measureText(mmss) + dp(10.0f)) / 2.0f;
            this.r.set(this.bx - measureText, this.by + f + dp(4.0f), this.bx + measureText, this.by + f + dp(17.0f));
            this.p.setColor(-871494390);
            canvas.drawRoundRect(this.r, dp(6.5f), dp(6.5f), this.p);
            this.tSmall.setTextAlign(Paint.Align.CENTER);
            this.tSmall.setColor(i2);
            canvas.drawText(mmss, this.bx, this.r.bottom - dp(3.5f), this.tSmall);
            this.tSmall.setTextAlign(Paint.Align.LEFT);
            this.tSmall.setColor(DIM);
        }
    }

    private void drawArt(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, int i) {
        if (bitmap == null) {
            return;
        }
        this.rr.set(f - f3, f2 - f3, f + f3, f2 + f3);
        this.p.setAlpha(i);
        canvas.drawBitmap(bitmap, (Rect) null, this.rr, this.p);
        this.p.setAlpha(255);
    }

    private int leftNow() {
        return Math.max(0, this.left - ((int) ((SystemClock.uptimeMillis() - this.leftAt) / 1000)));
    }

    private static String mmss(int i) {
        return String.format(Locale.ROOT, "%d:%02d", Integer.valueOf(i / 60), Integer.valueOf(i % 60));
    }

    private void drawPanel(Canvas canvas, RectF rectF, float f, int i) {
        float dp = dp(14.0f);
        this.p.setColor(SettingsWidgets.alpha(-16777216, 0.55f * f));
        canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.p);
        this.p.setColor(-1);
        this.p.setShader(new RadialGradient(rectF.centerX(), rectF.centerY(), Math.max(rectF.width(), rectF.height()) * 0.9f, SettingsWidgets.alpha(i, 0.22f * f), 0, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.p);
        this.p.setShader(null);
        canvas.save();
        float f2 = (0.06f * f) + 0.94f;
        canvas.scale(f2, f2, rectF.centerX(), rectF.centerY());
        this.p.setColor(SettingsWidgets.alpha(-16777216, 0.6f * f));
        this.r.set(rectF.left + dp(2.0f), rectF.top + dp(6.0f), rectF.right - dp(2.0f), rectF.bottom + dp(8.0f));
        canvas.drawRoundRect(this.r, dp, dp, this.p);
        this.p.setColor(-1);
        this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, PANEL_TOP, PANEL_BOT, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        this.p.setShader(null);
        this.p.setColor(150994943);
        float dp2 = rectF.top + dp(6.0f);
        while (dp2 < rectF.bottom - dp(4.0f)) {
            canvas.drawRect(rectF.left + dp(10.0f), dp2, rectF.right - dp(10.0f), 1.0f + dp2, this.p);
            dp2 += dp(5.0f);
        }
        canvas.save();
        canvas.clipRect(rectF.left, rectF.top, rectF.right, rectF.top + dp(4.0f));
        this.p.setColor(-1);
        this.p.setShader(new LinearGradient(rectF.left, 0.0f, rectF.right, 0.0f, new int[]{SettingsWidgets.alpha(i, 0.0f), i, SettingsWidgets.alpha(i, 0.0f)}, (float[]) null, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        this.p.setShader(null);
        canvas.restore();
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.0f));
        this.p.setColor(SettingsWidgets.alpha(STEEL, 1.0f));
        this.r.set(rectF.left + dp(0.5f), rectF.top + dp(0.5f), rectF.right - dp(0.5f), rectF.bottom - dp(0.5f));
        canvas.drawRoundRect(this.r, dp, dp, this.p);
        this.p.setStyle(Paint.Style.FILL);
        canvas.restore();
    }

    private float appear(long j, long j2) {
        float min = 1.0f - Math.min(1.0f, (SystemClock.uptimeMillis() - j) / j2);
        return 1.0f - ((min * min) * min);
    }

    private void drawBtn(Canvas canvas, RectF rectF, String str, boolean z, boolean z2, int i) {
        float dp = dp(9.0f);
        canvas.save();
        if (z2) {
            canvas.scale(0.97f, 0.97f, rectF.centerX(), rectF.centerY());
        }
        if (z) {
            this.p.setColor(-1);
            this.p.setShader(new RadialGradient(rectF.centerX(), rectF.bottom, rectF.width() * 0.7f, SettingsWidgets.alpha(i, 0.35f), 0, Shader.TileMode.CLAMP));
            this.r.set(rectF.left - dp(8.0f), rectF.top - dp(4.0f), rectF.right + dp(8.0f), rectF.bottom + dp(10.0f));
            canvas.drawRect(this.r, this.p);
            int i2 = i == GREEN ? -6557842 : i == GOLD ? GOLD_HI : RED_HI;
            int i3 = i == GREEN ? -12678614 : i == GOLD ? -5234406 : RED_LO;
            this.p.setColor(-1);
            this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, i2, i3, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, dp, dp, this.p);
            this.p.setColor(-1);
            this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.centerY(), 1090519039, 16777215, Shader.TileMode.CLAMP));
            this.r.set(rectF.left + dp(2.0f), rectF.top + dp(1.5f), rectF.right - dp(2.0f), rectF.centerY());
            canvas.drawRoundRect(this.r, dp, dp, this.p);
            this.p.setShader(null);
            this.tBtn.setColor((i == GREEN || i == GOLD) ? -15461618 : -1);
            this.tBtn.setShadowLayer((i == GREEN || i == GOLD) ? 0.0f : dp(2.0f), 0.0f, dp(1.0f), Integer.MIN_VALUE);
        } else {
            this.p.setColor(z2 ? -13882846 : -14803689);
            canvas.drawRoundRect(rectF, dp, dp, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(1.0f));
            this.p.setColor(-11909318);
            this.r.set(rectF.left + dp(0.5f), rectF.top + dp(0.5f), rectF.right - dp(0.5f), rectF.bottom - dp(0.5f));
            canvas.drawRoundRect(this.r, dp, dp, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tBtn.setColor(CREAM);
            this.tBtn.clearShadowLayer();
        }
        this.tBtn.setTextSize(Math.min(dp(15.0f), rectF.height() * 0.36f));
        canvas.drawText(TextUtils.ellipsize(str, this.tBtn, rectF.width() - dp(12.0f), TextUtils.TruncateAt.END).toString(), rectF.centerX(), rectF.centerY() - ((this.tBtn.ascent() + this.tBtn.descent()) / 2.0f), this.tBtn);
        this.tBtn.clearShadowLayer();
        canvas.restore();
    }

    private float drawText(Canvas canvas, String str, TextPaint textPaint, float f, float f2, float f3, Layout.Alignment alignment, int i) {
        StaticLayout build = StaticLayout.Builder.obtain(str, 0, str.length(), textPaint, Math.max(1, (int) f3)).setAlignment(alignment).setLineSpacing(0.0f, 1.08f).setMaxLines(i).setEllipsize(TextUtils.TruncateAt.END).build();
        canvas.save();
        canvas.translate(f, f2);
        build.draw(canvas);
        canvas.restore();
        return build.getHeight();
    }

    private RectF centerBox(float f, float f2) {
        float min = Math.min(f, getWidth() - dp(32.0f));
        float min2 = Math.min(f2, getHeight() - dp(24.0f));
        float width = (getWidth() - min) / 2.0f;
        float height = (getHeight() - min2) / 2.0f;
        return new RectF(width, height, min + width, min2 + height);
    }

    private void drawRadarArt(Canvas canvas, float f, float f2, float f3, long j) {
        float sin = (((float) Math.sin(j / 420.0d)) * 0.5f) + 0.5f;
        this.p.setColor(-1);
        float f4 = f3 * 1.45f;
        this.p.setShader(new RadialGradient(f, f2, f4, SettingsWidgets.alpha(RED, (sin * 0.14f) + 0.18f), 0, Shader.TileMode.CLAMP));
        canvas.drawCircle(f, f2, f4, this.p);
        this.p.setShader(null);
        drawArt(canvas, this.artRadar, f, f2, f3, 255);
    }

    private void drawAsk(Canvas canvas, long j) {
        float dp;
        String str;
        String str2;
        String str3;
        float f;
        float appear = appear(this.stateAt, 260L);
        int i = this.state;
        boolean z = i == NOBODY;
        boolean z2 = i == 2;
        boolean z3 = getWidth() > getHeight();
        RectF centerBox = centerBox(dp(z3 ? 560.0f : 400.0f), dp(z3 ? 300.0f : 460.0f));
        boolean z4 = centerBox.height() < dp(260.0f);
        this.panel.set(centerBox);
        drawPanel(canvas, centerBox, appear, RED);
        canvas.save();
        float f2 = (appear * 0.06f) + 0.94f;
        canvas.scale(f2, f2, centerBox.centerX(), centerBox.centerY());
        float dp2 = z4 ? dp(14.0f) : dp(20.0f);
        if (z3) {
            dp = Math.min(dp(84.0f), centerBox.height() * (z4 ? 0.26f : 0.32f));
        } else {
            dp = dp(64.0f);
        }
        float f3 = dp;
        float centerX = z3 ? centerBox.left + dp2 + f3 : centerBox.centerX();
        float f4 = centerBox.top + dp2;
        if (z3) {
            f4 += dp(14.0f);
        }
        float f5 = f4 + f3;
        drawRadarArt(canvas, centerX, f5, f3, j);
        float dp3 = z3 ? centerX + f3 + dp(22.0f) : centerBox.left + dp2;
        float f6 = (centerBox.right - dp2) - dp3;
        float dp4 = z3 ? centerBox.top + dp2 : f5 + f3 + dp(14.0f);
        this.tSmall.setTextSize(dp(11.0f));
        this.tSmall.setColor(RED_HI);
        canvas.drawText(z ? "СИГНАЛ ПОГАС" : "СИГНАЛ ТРЕВОГИ", dp3, dp(11.0f) + dp4, this.tSmall);
        this.tTitle.setTextSize(dp(z4 ? 20.0f : z3 ? 26.0f : 24.0f));
        if (z) {
            str = this.cameFailed ? "Подмога не дошла" : "Никто не успел";
        } else {
            str = "Вызвать подмогу";
        }
        canvas.drawText(str, dp3, dp(z4 ? 34.0f : 40.0f) + dp4, this.tTitle);
        this.tBody.setTextSize(dp(z4 ? 12.0f : 13.5f));
        this.tBody.setColor(TEXT);
        if (z && this.cameFailed) {
            str2 = "Сталкер откликнулся, но так и не вошёл в вашу Зону. Подайте сигнал ещё раз — придёт другой.";
        } else if (z) {
            str2 = "За пять минут никто не откликнулся. Подайте сигнал ещё раз — сталкеры заходят в Зону постоянно.";
        } else {
            str2 = "Сигнал увидят сталкеры в сети. Первый, кто откликнется, придёт к вам в отряд живым бойцом — в ваш мир и сюжет.";
        }
        float dp5 = z4 ? dp(40.0f) : dp(48.0f);
        float f7 = (centerBox.bottom - dp2) - dp5;
        float f8 = dp3;
        float dp6 = dp4 + dp(z4 ? 50.0f : 60.0f) + drawText(canvas, str2, this.tBody, f8, dp(z4 ? 44.0f : 52.0f) + dp4, f6, Layout.Alignment.ALIGN_NORMAL, Math.max(1, Math.min(4, (int) (((f7 - dp(z4 ? 34.0f : 40.0f)) - (dp(z4 ? 44.0f : 52.0f) + dp4)) / (this.tBody.getFontSpacing() * 1.08f)))));
        String levelTitle = levelTitle(this.host.level());
        int i2 = this.online;
        if (i2 < 0) {
            str3 = "Ищем сталкеров…";
        } else if (i2 == 0) {
            str3 = "Сейчас в сети тихо";
        } else {
            str3 = "В сети: " + i2 + " " + plural(i2, "сталкер", "сталкера", "сталкеров");
        }
        float chip = chip(canvas, f8, dp6, str3, this.online > 0 ? GREEN : DIM, j);
        if (levelTitle != null) {
            chipRight(canvas, chip, levelTitle);
        }
        if (this.error.isEmpty()) {
            f = f6;
        } else {
            this.tBody.setColor(RED_HI);
            this.tBody.setTextSize(dp(12.5f));
            f = f6;
            drawText(canvas, this.error, this.tBody, f8, chip + dp(30.0f), f, Layout.Alignment.ALIGN_NORMAL, 2);
            this.tBody.setColor(TEXT);
        }
        float dp7 = dp(10.0f);
        float f9 = f7 + dp5;
        this.bSecond.set((centerBox.right - dp2) - Math.min(dp(130.0f), f * 0.34f), f7, centerBox.right - dp2, f9);
        this.bPrimary.set(f8, f7, this.bSecond.left - dp7, f9);
        if (z2) {
            drawBtn(canvas, this.bPrimary, "ОТКРЫВАЕМ ОТРЯД" + dots(j), true, false, RED);
            this.bPrimary.setEmpty();
            drawBtn(canvas, this.bSecond, "ОТМЕНА", false, this.pressed == 1, 0);
        } else {
            drawBtn(canvas, this.bPrimary, z ? "ПОДАТЬ СНОВА" : "ПОДАТЬ СИГНАЛ", true, this.pressed == 0, RED);
            drawBtn(canvas, this.bSecond, z ? "ЗАКРЫТЬ" : "ОТМЕНА", false, this.pressed == 1, 0);
        }
        canvas.restore();
    }

    static {
        String[] strArr = {"l01_escape", "Кордон", "l02_garbage", "Свалка", "l03_agroprom", "Агропром", "l03u_agr_underground", "Подземелья Агропрома", "l04_darkvalley", "Тёмная долина", "l04u_labx18", "Лаборатория X-18", "l05_bar", "Бар", "l06_rostok", "Дикая территория", "l07_military", "Армейские склады", "l08_yantar", "Янтарь", "l08u_brainlab", "Лаборатория X-16", "l10_radar", "Радар", "l10u_bunker", "Лаборатория X-10", "l11_pripyat", "Припять", "l12_stancia", "ЧАЭС", "l12_stancia_2", "ЧАЭС", "l12u_sarcofag", "Саркофаг", "l12u_control_monolith", "Монолит", "zaton", "Затон", "jupiter", "Юпитер", "jupiter_underground", "Путепровод «Припять-1»", "pripyat", "Припять", "labx8", "Лаборатория X-8", "marsh", "Болота", "escape", "Кордон", "garbage", "Свалка", "agroprom", "Агропром", "agroprom_underground", "Подземелья Агропрома", "darkvalley", "Тёмная долина", "yantar", "Янтарь", "red_forest", "Рыжий лес", "military", "Армейские склады", "limansk", "Лиманск", "hospital", "Госпиталь", "stancia_2", "ЧАЭС"};
        int i = 0;
        while (true) {
            int i2 = i + 1;
            if (i2 >= 70) {
                return;
            }
            LEVELS.put(strArr[i], strArr[i2]);
            i += 2;
        }
    }

    private String levelTitle(String str) {
        if (str == null) {
            return null;
        }
        if (str.equals(this.lastLevel)) {
            return this.lastLevelTitle;
        }
        this.lastLevel = str;
        String str2 = LEVELS.get(str);
        this.lastLevelTitle = str2;
        return str2;
    }

    private float chip(Canvas canvas, float f, float f2, String str, int i, long j) {
        this.tSmall.setTextSize(dp(12.0f));
        this.tSmall.setColor(CREAM);
        this.r.set(f, f2, this.tSmall.measureText(str) + dp(30.0f) + f, dp(26.0f) + f2);
        this.p.setColor(1711276032);
        canvas.drawRoundRect(this.r, dp(13.0f), dp(13.0f), this.p);
        this.p.setColor(SettingsWidgets.alpha(i, (((float) Math.sin(j / 300.0d)) * 0.4f) + 0.6f));
        canvas.drawCircle(dp(13.0f) + f, dp(13.0f) + f2, dp(4.0f), this.p);
        canvas.drawText(str, f + dp(23.0f), dp(17.5f) + f2, this.tSmall);
        this.chipX = this.r.right + dp(8.0f);
        return f2;
    }

    private void chipRight(Canvas canvas, float f, String str) {
        this.tSmall.setTextSize(dp(12.0f));
        this.tSmall.setColor(CREAM);
        float measureText = this.tSmall.measureText(str) + dp(20.0f);
        if (this.chipX + measureText > getWidth() - dp(40.0f)) {
            return;
        }
        RectF rectF = this.r;
        float f2 = this.chipX;
        rectF.set(f2, f, measureText + f2, dp(26.0f) + f);
        this.p.setColor(1711276032);
        canvas.drawRoundRect(this.r, dp(13.0f), dp(13.0f), this.p);
        canvas.drawText(str, this.chipX + dp(10.0f), f + dp(17.5f), this.tSmall);
    }

    private static String plural(int i, String str, String str2, String str3) {
        int i2 = i % 100;
        int i3 = i % 10;
        if (i2 < 11 || i2 > 14) {
            if (i3 == 1) {
                return str;
            }
            if (i3 >= 2 && i3 <= 4) {
                return str2;
            }
        }
        return str3;
    }

    private static String dots(long j) {
        int i = (int) ((j / 400) % 4);
        if (i == 0) {
            return "";
        }
        return i == 1 ? "." : i == 2 ? ".." : "...";
    }

    private void drawCalling(Canvas canvas, long j) {
        String str;
        float appear = appear(this.stateAt, 320L);
        float min = Math.min(dp(380.0f), getWidth() - dp(32.0f));
        float dp = dp(104.0f);
        float width = (getWidth() - min) / 2.0f;
        float dp2 = dp(10.0f) - ((1.0f - appear) * dp(40.0f));
        RectF rectF = new RectF(width, dp2, min + width, dp + dp2);
        this.panel.set(rectF);
        drawCard(canvas, rectF, RED, appear);
        float dp3 = dp(36.0f);
        drawRadarArt(canvas, rectF.left + dp(14.0f) + dp3, rectF.centerY(), dp3, j);
        float dp4 = rectF.left + dp(14.0f) + (dp3 * 2.0f) + dp(14.0f);
        this.tSmall.setTextSize(dp(10.5f));
        this.tSmall.setColor(RED_HI);
        canvas.drawText("СИГНАЛ ПОДАН", dp4, rectF.top + dp(22.0f), this.tSmall);
        this.tBig.setTextSize(dp(26.0f));
        this.tBig.setColor(CREAM);
        String mmss = mmss(leftNow());
        canvas.drawText(mmss, dp4, rectF.top + dp(52.0f), this.tBig);
        float measureText = this.tBig.measureText(mmss);
        this.tSmall.setColor(DIM);
        this.tSmall.setTextSize(dp(11.0f));
        int i = this.online;
        if (i > 0) {
            str = "видят " + i + " " + plural(i, "сталкер", "сталкера", "сталкеров");
        } else {
            str = "ждём отклика";
        }
        canvas.drawText(str, measureText + dp4 + dp(10.0f), rectF.top + dp(50.0f), this.tSmall);
        this.bPrimary.set(dp4, (rectF.bottom - dp(12.0f)) - dp(32.0f), ((((rectF.right - dp(14.0f)) - dp4) - dp(8.0f)) / 2.0f) + dp4, rectF.bottom - dp(12.0f));
        this.bSecond.set(this.bPrimary.right + dp(8.0f), this.bPrimary.top, rectF.right - dp(14.0f), this.bPrimary.bottom);
        drawBtn(canvas, this.bPrimary, "СВЕРНУТЬ", false, this.pressed == 0, 0);
        drawBtn(canvas, this.bSecond, "ПОГАСИТЬ", false, this.pressed == 1, 0);
    }

    private void drawCard(Canvas canvas, RectF rectF, int i, float f) {
        float dp = dp(12.0f);
        this.p.setColor(SettingsWidgets.alpha(-16777216, f * 0.5f));
        this.r.set(rectF.left + dp(2.0f), rectF.top + dp(4.0f), rectF.right - dp(2.0f), rectF.bottom + dp(6.0f));
        canvas.drawRoundRect(this.r, dp, dp, this.p);
        this.p.setColor(-1);
        this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, PANEL_TOP, PANEL_BOT, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        this.p.setColor(-1);
        this.p.setShader(new RadialGradient(rectF.left + dp(50.0f), rectF.centerY(), rectF.width() * 0.6f, SettingsWidgets.alpha(i, 0.16f), 0, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        this.p.setShader(null);
        canvas.save();
        canvas.clipRect(rectF.left, rectF.top, rectF.left + dp(4.0f), rectF.bottom);
        this.p.setColor(i);
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        canvas.restore();
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.0f));
        this.p.setColor(STEEL);
        this.r.set(rectF.left + dp(0.5f), rectF.top + dp(0.5f), rectF.right - dp(0.5f), rectF.bottom - dp(0.5f));
        canvas.drawRoundRect(this.r, dp, dp, this.p);
        this.p.setStyle(Paint.Style.FILL);
    }

    private Bitmap avatar(int i) {
        if (this.avatarBmp == null || this.avatarFor != i) {
            try {
                this.avatarBmp = SocialArt.avatar(getContext(), i);
            } catch (Throwable unused) {
                this.avatarBmp = null;
            }
            this.avatarFor = i;
        }
        return this.avatarBmp;
    }

    private void drawFace(Canvas canvas, float f, float f2, float f3, int i, int i2, long j) {
        Bitmap avatar = avatar(i);
        this.p.setColor(-15856374);
        canvas.drawCircle(f, f2, f3, this.p);
        if (avatar != null) {
            BitmapShader bitmapShader = new BitmapShader(avatar, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix matrix = new Matrix();
            float min = (f3 * 2.0f) / Math.min(avatar.getWidth(), avatar.getHeight());
            matrix.setScale(min, min);
            matrix.postTranslate(f - ((avatar.getWidth() * min) / 2.0f), f2 - ((avatar.getHeight() * min) / 2.0f));
            bitmapShader.setLocalMatrix(matrix);
            this.p.setShader(bitmapShader);
            canvas.drawCircle(f, f2, f3 - dp(1.5f), this.p);
            this.p.setShader(null);
        }
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(2.2f));
        this.p.setColor(i2);
        canvas.drawCircle(f, f2, f3, this.p);
        float f4 = (j % 1500) / 1500.0f;
        float f5 = 1.0f - f4;
        this.p.setStrokeWidth(dp(2.0f) * f5);
        this.p.setColor(SettingsWidgets.alpha(i2, f5 * 0.7f));
        canvas.drawCircle(f, f2, f3 * ((f4 * 0.45f) + 1.0f), this.p);
        this.p.setStyle(Paint.Style.FILL);
    }

    private void drawCame(Canvas canvas, long j) {
        float appear = appear(this.stateAt, 360L);
        float min = Math.min(dp(400.0f), getWidth() - dp(32.0f));
        float dp = dp(100.0f);
        float width = (getWidth() - min) / 2.0f;
        float dp2 = dp(10.0f) - ((1.0f - appear) * dp(40.0f));
        RectF rectF = new RectF(width, dp2, min + width, dp + dp2);
        this.panel.set(rectF);
        drawCard(canvas, rectF, GREEN, appear);
        float dp3 = dp(32.0f);
        drawFace(canvas, rectF.left + dp(16.0f) + dp3, rectF.centerY(), dp3, this.helperPortrait, GREEN, j);
        drawArt(canvas, this.artGrip, rectF.left + dp(16.0f) + (dp3 * 1.74f), (0.74f * dp3) + rectF.centerY(), dp(14.0f), 255);
        float dp4 = rectF.left + dp(16.0f) + (dp3 * 2.0f) + dp(16.0f);
        float dp5 = (rectF.right - dp(44.0f)) - dp4;
        this.tSmall.setTextSize(dp(10.5f));
        this.tSmall.setColor(GREEN);
        canvas.drawText("ПОДМОГА ИДЁТ" + dots(j), dp4, rectF.top + dp(24.0f), this.tSmall);
        this.tBig.setTextSize(dp(22.0f));
        this.tBig.setColor(CREAM);
        canvas.drawText(TextUtils.ellipsize(this.helperNick, this.tBig, dp5, TextUtils.TruncateAt.END).toString(), dp4, rectF.top + dp(52.0f), this.tBig);
        this.tBody.setTextSize(dp(12.5f));
        this.tBody.setColor(DIM);
        drawText(canvas, "Откликнулся и загружает Зону — держитесь, он скоро будет рядом.", this.tBody, dp4, dp(60.0f) + rectF.top, dp5, Layout.Alignment.ALIGN_NORMAL, 2);
        this.tBody.setColor(TEXT);
        closeX(canvas, rectF);
    }

    private void closeX(Canvas canvas, RectF rectF) {
        float dp = rectF.right - dp(20.0f);
        float dp2 = rectF.top + dp(20.0f);
        float dp3 = dp(5.0f);
        this.bClose.set(dp - dp(18.0f), dp2 - dp(18.0f), dp(18.0f) + dp, dp(18.0f) + dp2);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.8f));
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setColor(this.pressed == 3 ? CREAM : DIM);
        float f = dp - dp3;
        float f2 = dp2 - dp3;
        float f3 = dp + dp3;
        float f4 = dp2 + dp3;
        canvas.drawLine(f, f2, f3, f4, this.p);
        canvas.drawLine(f3, f2, f, f4, this.p);
        this.p.setStrokeCap(Paint.Cap.BUTT);
        this.p.setStyle(Paint.Style.FILL);
    }

    private void drawArrived(Canvas canvas, long j) {
        float appear = appear(this.stateAt, 420L);
        float max = Math.max(0.0f, ((j - this.stateAt) - 6200) / 800.0f);
        if (max >= 1.0f) {
            return;
        }
        float min = Math.min(dp(420.0f), getWidth() - dp(32.0f));
        float dp = dp(88.0f);
        float width = (getWidth() - min) / 2.0f;
        float dp2 = (dp(10.0f) - ((1.0f - appear) * dp(40.0f))) - (dp(50.0f) * max);
        RectF rectF = new RectF(width, dp2, min + width, dp + dp2);
        this.panel.set(rectF);
        drawCard(canvas, rectF, GREEN, appear * (1.0f - max));
        float dp3 = dp(28.0f);
        drawFace(canvas, rectF.left + dp(16.0f) + dp3, rectF.centerY(), dp3, this.helperPortrait, GREEN, j);
        drawArt(canvas, this.artGrip, rectF.left + dp(16.0f) + (dp3 * 1.74f), (0.74f * dp3) + rectF.centerY(), dp(13.0f), 255);
        float dp4 = rectF.left + dp(16.0f) + (dp3 * 2.0f) + dp(16.0f);
        this.tSmall.setTextSize(dp(10.5f));
        this.tSmall.setColor(GREEN);
        canvas.drawText("ОТРЯД В СБОРЕ", dp4, rectF.top + dp(30.0f), this.tSmall);
        this.tBig.setTextSize(dp(22.0f));
        this.tBig.setColor(CREAM);
        canvas.drawText(TextUtils.ellipsize((this.helperNick.isEmpty() ? "Подмога" : this.helperNick) + " в Зоне", this.tBig, (rectF.right - dp(44.0f)) - dp4, TextUtils.TruncateAt.END).toString(), dp4, rectF.top + dp(60.0f), this.tBig);
        closeX(canvas, rectF);
    }

    private void drawIncoming(Canvas canvas, long j) {
        String str;
        String str2;
        int i;
        JSONObject jSONObject = this.incoming;
        if (jSONObject == null) {
            return;
        }
        String optString = jSONObject.optString("host_nick", "");
        JSONObject optJSONObject = jSONObject.optJSONObject("host");
        if (optJSONObject != null) {
            optString = optJSONObject.optString("nick", optString);
        }
        String str3 = optString;
        int optInt = optJSONObject != null ? optJSONObject.optInt("portrait", 1) : 1;
        String optString2 = jSONObject.optString("levelName", "");
        if (optString2.isEmpty() || "null".equals(optString2)) {
            optString2 = "Зона";
        }
        String str4 = optString2;
        int max = Math.max(0, jSONObject.optInt("left", 300) - ((int) ((SystemClock.uptimeMillis() - jSONObject.optLong("_at", this.inAt)) / 1000)));
        if (max == 0 && ((i = this.inState) == 1 || i == 4)) {
            this.h.post(new Runnable() { // from class: ru.stalker.cop.HelpCall$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    HelpCall.this.m2173lambda$drawIncoming$15$rustalkercopHelpCall();
                }
            });
            return;
        }
        int i2 = this.inState;
        if (i2 == 4) {
            float appear = appear(this.inAt, 300L);
            this.tSmall.setTextSize(dp(11.5f));
            String str5 = String.valueOf(TextUtils.ellipsize(str3, this.tSmall, dp(150.0f), TextUtils.TruncateAt.END)) + "  ·  " + mmss(max);
            float measureText = this.tSmall.measureText("ПОДМОГА  ") + this.tSmall.measureText(str5);
            float dp = dp(34.0f);
            float dp2 = dp(14.0f) + dp + dp(6.0f) + measureText + dp(34.0f);
            float width = (getWidth() - dp2) / 2.0f;
            float dp3 = dp(8.0f) - ((1.0f - appear) * dp(30.0f));
            RectF rectF = new RectF(width, dp3, dp2 + width, dp3 + dp);
            this.panel.set(rectF);
            this.bPrimary.set(rectF);
            this.p.setColor(SettingsWidgets.alpha(-16777216, 0.45f));
            this.r.set(rectF.left + dp(1.0f), rectF.top + dp(3.0f), rectF.right - dp(1.0f), rectF.bottom + dp(4.0f));
            float f = dp / 2.0f;
            canvas.drawRoundRect(this.r, f, f, this.p);
            this.p.setColor(-1);
            this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, PANEL_TOP, PANEL_BOT, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, f, f, this.p);
            this.p.setShader(null);
            float sin = (((float) Math.sin(j / 260.0d)) * 0.5f) + 0.5f;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(1.2f));
            this.p.setColor(SettingsWidgets.alpha(RED_HI, (sin * 0.45f) + 0.45f));
            this.r.set(rectF.left + dp(0.6f), rectF.top + dp(0.6f), rectF.right - dp(0.6f), rectF.bottom - dp(0.6f));
            canvas.drawRoundRect(this.r, f, f, this.p);
            this.p.setStyle(Paint.Style.FILL);
            drawArt(canvas, this.artBadge, ((rectF.left + dp(4.0f)) + f) - dp(2.0f), rectF.centerY(), f - dp(3.0f), 255);
            float dp4 = rectF.left + dp(6.0f) + dp;
            float centerY = rectF.centerY() - ((this.tSmall.ascent() + this.tSmall.descent()) / 2.0f);
            this.tSmall.setColor(RED_HI);
            canvas.drawText("ПОДМОГА  ", dp4, centerY, this.tSmall);
            this.tSmall.setColor(CREAM);
            canvas.drawText(str5, dp4 + this.tSmall.measureText("ПОДМОГА  "), centerY, this.tSmall);
            this.tSmall.setColor(DIM);
            float dp5 = rectF.right - dp(17.0f);
            float centerY2 = rectF.centerY();
            float dp6 = dp(4.0f);
            this.bClose.set(dp5 - dp(15.0f), rectF.top - dp(4.0f), dp(15.0f) + dp5, rectF.bottom + dp(4.0f));
            this.bPrimary.right = this.bClose.left;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(1.6f));
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setColor(this.pressed == 3 ? CREAM : DIM);
            float f2 = dp5 - dp6;
            float f3 = centerY2 - dp6;
            float f4 = dp5 + dp6;
            float f5 = centerY2 + dp6;
            canvas.drawLine(f2, f3, f4, f5, this.p);
            canvas.drawLine(f4, f3, f2, f5, this.p);
            this.p.setStrokeCap(Paint.Cap.BUTT);
            this.p.setStyle(Paint.Style.FILL);
            return;
        }
        if (i2 == 1) {
            int i3 = optInt;
            float appear2 = appear(this.inAt, 380L);
            float min = Math.min(dp(440.0f), getWidth() - dp(32.0f));
            float dp7 = dp(130.0f);
            float width2 = (getWidth() - min) / 2.0f;
            float dp8 = dp(10.0f) - ((1.0f - appear2) * dp(60.0f));
            RectF rectF2 = new RectF(width2, dp8, min + width2, dp7 + dp8);
            this.panel.set(rectF2);
            float max2 = Math.max(0.0f, 1.0f - ((j - this.inAt) / 2600.0f)) * ((((float) Math.sin(j / 110.0d)) * 0.5f) + 0.5f);
            if (max2 > 0.01f) {
                edgeGlow(canvas, RED, max2 * 0.45f);
            }
            drawCard(canvas, rectF2, RED, appear2);
            float dp9 = dp(32.0f);
            float dp10 = rectF2.left + dp(16.0f) + dp9;
            float dp11 = rectF2.top + dp(16.0f) + dp9;
            drawFace(canvas, dp10, dp11, dp9, i3, RED_HI, j);
            float f6 = 0.74f * dp9;
            drawArt(canvas, this.artBadge, dp10 + f6, f6 + dp11, dp(13.0f), 255);
            float dp12 = rectF2.left + dp(16.0f) + (dp9 * 2.0f) + dp(16.0f);
            float dp13 = (rectF2.right - dp(40.0f)) - dp12;
            this.tSmall.setTextSize(dp(10.5f));
            this.tSmall.setColor(RED_HI);
            canvas.drawText("СТАЛКЕР ПРОСИТ ПОДМОГИ", dp12, rectF2.top + dp(24.0f), this.tSmall);
            this.tBig.setTextSize(dp(21.0f));
            this.tBig.setColor(CREAM);
            canvas.drawText(TextUtils.ellipsize(str3, this.tBig, dp13, TextUtils.TruncateAt.END).toString(), dp12, rectF2.top + dp(50.0f), this.tBig);
            this.tSmall.setColor(DIM);
            this.tSmall.setTextSize(dp(11.5f));
            canvas.drawText(TextUtils.ellipsize(str4 + "  ·  сигнал ещё " + mmss(max), this.tSmall, dp13, TextUtils.TruncateAt.END).toString(), dp12, rectF2.top + dp(69.0f), this.tSmall);
            float dp14 = dp(34.0f);
            float dp15 = dp(8.0f);
            this.bSecond.set((rectF2.right - dp(14.0f)) - Math.min(dp(110.0f), ((rectF2.right - dp(14.0f)) - dp12) * 0.38f), (rectF2.bottom - dp(12.0f)) - dp14, rectF2.right - dp(14.0f), rectF2.bottom - dp(12.0f));
            this.bPrimary.set(dp12, this.bSecond.top, this.bSecond.left - dp15, this.bSecond.bottom);
            drawBtn(canvas, this.bPrimary, "ИДУ НА ПОМОЩЬ", true, this.pressed == 0, RED);
            drawBtn(canvas, this.bSecond, "НЕ СЕЙЧАС", false, this.pressed == 1, 0);
            float max3 = Math.max(0.0f, 1.0f - ((j - this.inAt) / 30000.0f));
            this.p.setColor(SettingsWidgets.alpha(RED_HI, 0.8f));
            canvas.drawRect(rectF2.left + dp(12.0f), rectF2.bottom - dp(3.0f), rectF2.left + dp(12.0f) + ((rectF2.width() - dp(24.0f)) * max3), rectF2.bottom - dp(1.5f), this.p);
            closeX(canvas, rectF2);
            return;
        }
        float appear3 = appear(this.inAt, 260L);
        boolean z = getWidth() > getHeight();
        RectF centerBox = centerBox(dp(z ? 520.0f : 400.0f), dp(z ? 218.0f : 330.0f));
        boolean z2 = centerBox.height() < dp(200.0f) || centerBox.width() < dp(440.0f);
        this.panel.set(centerBox);
        drawPanel(canvas, centerBox, appear3, RED);
        canvas.save();
        float f7 = (appear3 * 0.06f) + 0.94f;
        canvas.scale(f7, f7, centerBox.centerX(), centerBox.centerY());
        float dp16 = z2 ? dp(14.0f) : dp(20.0f);
        float dp17 = dp(z2 ? 28.0f : 40.0f);
        float f8 = centerBox.left + dp16 + dp17;
        drawFace(canvas, f8, dp(z2 ? 2.0f : 6.0f) + centerBox.top + dp16 + dp17, dp17, optInt, RED_HI, j);
        float dp18 = f8 + dp17 + dp(z2 ? 14.0f : 18.0f);
        float f9 = (centerBox.right - dp16) - dp18;
        this.tSmall.setTextSize(dp(z2 ? 10.0f : 11.0f));
        this.tSmall.setColor(RED_HI);
        if (this.inState == 3) {
            str = "ВСТУПАЕМ В ОТРЯД" + dots(j);
        } else {
            str = "НА ПОМОЩЬ К";
        }
        canvas.drawText(str, dp18, centerBox.top + dp16 + dp(11.0f), this.tSmall);
        this.tTitle.setTextSize(dp(z2 ? 19.0f : 24.0f));
        canvas.drawText(TextUtils.ellipsize(str3, this.tTitle, f9, TextUtils.TruncateAt.END).toString(), dp18, centerBox.top + dp16 + dp(z2 ? 34.0f : 42.0f), this.tTitle);
        float dp19 = dp(z2 ? 38.0f : 46.0f);
        float dp20 = dp(z2 ? 8.0f : 10.0f);
        float f10 = (centerBox.bottom - dp16) - dp19;
        this.tBody.setTextSize(dp(z2 ? 12.0f : 13.5f));
        this.tBody.setColor(TEXT);
        if (this.inState == 3) {
            str2 = "Игра закроется и сразу запустится в Зоне сталкера «" + str3 + "». Ваше сохранение останется на месте.";
        } else if (z2) {
            str2 = "Игра закроется, вы войдёте в его Зону — " + str4 + ". Сохраниться?";
        } else {
            str2 = "Ваша игра закроется, и вы войдёте в Зону сталкера «" + str3 + "» — " + str4 + ". Сохраниться перед уходом?";
        }
        float dp21 = centerBox.top + dp16 + dp(z2 ? 42.0f : 52.0f);
        float fontSpacing = this.tBody.getFontSpacing() * 1.08f;
        float drawText = drawText(canvas, str2, this.tBody, dp18, dp21, f9, Layout.Alignment.ALIGN_NORMAL, Math.max(1, Math.min(4, Math.max(1, (int) (((f10 - dp(8.0f)) - dp21) / fontSpacing)) - ((this.inError.isEmpty() ? 0.0f : (fontSpacing * 2.0f) + dp(4.0f)) > 0.0f ? 2 : 0))));
        if (!this.inError.isEmpty()) {
            this.tBody.setColor(RED_HI);
            drawText(canvas, this.inError, this.tBody, dp18, dp21 + drawText + dp(4.0f), f9, Layout.Alignment.ALIGN_NORMAL, 2);
            this.tBody.setColor(TEXT);
        }
        if (this.inState == 3) {
            drawBtn(canvas, new RectF(centerBox.left + dp16, f10, centerBox.right - dp16, f10 + dp19), "ЗАГРУЖАЕМ ЗОНУ" + dots(j), true, false, RED);
        } else {
            float f11 = (centerBox.right - centerBox.left) - (dp16 * 2.0f);
            float min2 = Math.min(dp(110.0f), 0.24f * f11);
            float f12 = ((f11 - min2) - (dp20 * 2.0f)) * 0.55f;
            float f13 = f10 + dp19;
            this.bPrimary.set(centerBox.left + dp16, f10, centerBox.left + dp16 + f12, f13);
            this.bSecond.set(this.bPrimary.right + dp20, f10, ((centerBox.right - dp16) - min2) - dp20, f13);
            this.bThird.set((centerBox.right - dp16) - min2, f10, centerBox.right - dp16, f13);
            boolean z3 = f12 < dp(170.0f);
            drawBtn(canvas, this.bPrimary, z3 ? "СОХРАНИТЬ" : "СОХРАНИТЬ И ИДТИ", true, this.pressed == 0, RED);
            drawBtn(canvas, this.bSecond, z3 ? "СРАЗУ" : "ИДТИ СРАЗУ", false, this.pressed == 1, 0);
            drawBtn(canvas, this.bThird, "НАЗАД", false, this.pressed == 2, 0);
        }
        canvas.restore();
    }

    /* renamed from: lambda$drawIncoming$15$ru-stalker-cop-HelpCall, reason: not valid java name */
    /* synthetic */ void m2173lambda$drawIncoming$15$rustalkercopHelpCall() {
        setIn(0);
    }

    private void edgeGlow(Canvas canvas, int i, float f) {
        int width = getWidth();
        int height = getHeight();
        float dp = dp(70.0f);
        int alpha = SettingsWidgets.alpha(i, f);
        this.p.setColor(-1);
        this.p.setShader(new LinearGradient(0.0f, 0.0f, dp, 0.0f, alpha, 0, Shader.TileMode.CLAMP));
        float f2 = height;
        canvas.drawRect(0.0f, 0.0f, dp, f2, this.p);
        this.p.setColor(-1);
        float f3 = width;
        float f4 = f3 - dp;
        this.p.setShader(new LinearGradient(f3, 0.0f, f4, 0.0f, alpha, 0, Shader.TileMode.CLAMP));
        canvas.drawRect(f4, 0.0f, f3, f2, this.p);
        this.p.setColor(-1);
        this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, dp, alpha, 0, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, f3, dp, this.p);
        this.p.setColor(-1);
        float f5 = f2 - dp;
        this.p.setShader(new LinearGradient(0.0f, f2, 0.0f, f5, alpha, 0, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, f5, f3, f2, this.p);
        this.p.setShader(null);
    }
}
