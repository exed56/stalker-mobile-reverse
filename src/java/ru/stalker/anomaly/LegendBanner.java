package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Toast;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONObject;
import ru.stalker.anomaly.Legends;
import ru.stalker.anomaly.ShopPage;

/* loaded from: classes.dex */
final class LegendBanner extends View {
    private static final int ASH = -6051925;
    static final int ESCAPE = 2;
    private static final int GOLD = -871885;
    private static final int GOLD_HI = -11414;
    static final int HUNT = 0;
    private static final long HUNT_SEC = 3600;
    private static final long IN = 420;
    static final int KILL = 1;
    private static final long OUT = 460;
    private static final long PUBLIC_SHOW = 10000;
    private static final int RED = -1756629;
    private static final int RED_HI = -42428;
    private static final String SEEN = "legend_seen";
    private static final String SEEN_SOON = "legend_soon_seen";
    static final int WON = 3;
    private final ShopPage.TokenDrawable coin;
    private Big cur;
    private float eAngle;
    private long eBorn;
    private int eDist;
    private String eKey;
    private String eKind;
    private int eState;
    private boolean engineRead;
    private final Legends.Faces faces;
    private final ColorMatrixColorFilter grey;
    private final RectF hideBtn;
    private boolean hideShown;
    private final Paint p;
    private final Path path;
    private long pillAt;
    private boolean pillHidden;
    private boolean pillShown;
    private float plaqueScale;
    private final SharedPreferences prefs;
    private long pubAt;
    private String pubKey;
    private boolean publicOn;
    private final ArrayDeque<Big> queue;
    private final RectF r;
    private final Runnable redraw;
    private int reward;
    private final RectF rr;
    private float shownAngle;
    private long shownAt;
    private String soonKind;
    private boolean test;
    private final Vibrator vib;
    private boolean vibro;
    private JSONObject view;

    private static final class Big {
        Bitmap face;
        String head;
        final int kind;
        final boolean me;
        String monster;
        int reward;
        String sub;
        final String title;

        Big(int i, boolean z, String str, String str2, int i2) {
            this.kind = i;
            this.me = z;
            this.title = str;
            this.sub = str2;
            this.reward = i2;
        }

        Big(int i, boolean z, String str, String str2, int i2, String str3) {
            this(i, z, str, str2, i2);
            this.monster = Legends.norm(str3);
        }
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-LegendBanner, reason: not valid java name */
    /* synthetic */ void m466lambda$new$0$rustalkeranomalyLegendBanner() {
        invalidate(0, 0, getWidth(), Math.round(dp(64.0f)));
    }

    LegendBanner(Context context) {
        super(context);
        this.queue = new ArrayDeque<>();
        this.p = new Paint(3);
        this.r = new RectF();
        this.rr = new RectF();
        this.path = new Path();
        this.coin = new ShopPage.TokenDrawable();
        this.redraw = new Runnable() { // from class: ru.stalker.anomaly.LegendBanner$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                LegendBanner.this.m466lambda$new$0$rustalkeranomalyLegendBanner();
            }
        };
        this.eKey = "";
        this.eKind = "bloodsucker";
        this.eDist = -1;
        this.reward = 1000;
        this.publicOn = true;
        this.vibro = true;
        this.soonKind = "bloodsucker";
        this.plaqueScale = 1.0f;
        this.hideBtn = new RectF();
        this.plaqueScale = SocialApi.plaqueScale(context);
        setClickable(false);
        setFocusable(false);
        this.prefs = context.getSharedPreferences("launcher_anomaly", 4);
        this.faces = new Legends.Faces(context);
        ColorMatrix colorMatrix = new ColorMatrix();
        colorMatrix.setSaturation(0.0f);
        this.grey = new ColorMatrixColorFilter(colorMatrix);
        this.vib = (Vibrator) context.getSystemService("vibrator");
    }

    private static String tr(String str) {
        return Lang.t(str);
    }

    void setPublic(boolean z) {
        boolean z2 = z && SocialApi.plaquesOn(getContext());
        if (z2 == this.publicOn) {
            return;
        }
        this.publicOn = z2;
        kick();
    }

    void setVibro(boolean z) {
        this.vibro = z;
    }

    void hidePill(boolean z) {
        if (z == this.pillHidden) {
            return;
        }
        this.pillHidden = z;
        kick();
    }

    int engineState() {
        return this.eState;
    }

    void engine(String str, int i, int i2, int i3, long j, String str2) {
        String str3;
        boolean z = this.engineRead;
        boolean equals = str.equals(this.eKey);
        int i4 = !equals ? 0 : this.eState;
        this.engineRead = true;
        this.eKey = str;
        this.eKind = Legends.norm(str2);
        this.eState = i;
        this.eDist = i2;
        float f = i3;
        this.eAngle = f;
        this.eBorn = j;
        if (!equals) {
            this.shownAngle = f;
        }
        long currentTimeMillis = (System.currentTimeMillis() / 1000) - j;
        String tr = tr(Legends.up(this.eKind));
        int myVictims = myVictims();
        if (i == 1 && ((!equals && z) || (!z && currentTimeMillis < 120))) {
            if (myVictims > 0) {
                str3 = tr(Legends.victims(myVictims));
            } else {
                str3 = tr("Убейте его за час") + (this.test ? "" : tr(" — награда на баланс магазина"));
            }
            push(new Big(0, true, tr("ЛЕГЕНДАРНЫЙ ") + tr + tr(" ОХОТИТСЯ НА ВАС"), tr(Legends.sign(this.eKind)) + ". " + str3, this.test ? 0 : this.reward));
            buzz(0);
        } else if (i4 == 1 && i == 2) {
            push(new Big(1, true, tr("ЛЕГЕНДА ПОВЕРЖЕНА"), tr(this.test ? "Пробная легенда — без награды" : "Награда идёт на баланс магазина…"), this.test ? 0 : this.reward));
            buzz(1);
        } else if (i4 == 1 && i == 3) {
            push(new Big(2, true, tr + tr(" УШЁЛ"), tr("Легенда не далась — бродит по Зоне и ищет новую цель"), 0));
        } else if (i4 == 1 && i == 4) {
            push(new Big(3, true, tr + tr(" ВАС УБИЛ"), tr("Легенда идёт к следующему сталкеру — пока её не убьют"), 0));
        }
        kick();
    }

    private int myVictims() {
        JSONObject jSONObject = this.view;
        if (jSONObject != null && jSONObject.optBoolean("me") && this.eKey.equals(jSONObject.optString("id"))) {
            return jSONObject.optInt("victims");
        }
        return 0;
    }

    void server(JSONObject jSONObject) {
        String optString;
        String kind;
        String tr;
        String tr2;
        int optInt;
        String str;
        String str2;
        String tr3;
        String tr4;
        StringBuilder sb;
        if (jSONObject == this.view) {
            return;
        }
        this.view = jSONObject;
        if (jSONObject != null) {
            this.reward = jSONObject.optInt("reward", this.reward);
            if (jSONObject.optBoolean("me")) {
                this.test = jSONObject.optBoolean("test");
            } else if (this.publicOn) {
                String str3 = jSONObject.optString("id") + ":" + jSONObject.optString("state");
                String str4 = "";
                if (!str3.equals(this.prefs.getString(SEEN, ""))) {
                    this.prefs.edit().putString(SEEN, str3).apply();
                    optString = jSONObject.optString("nick");
                    kind = Legends.kind(jSONObject);
                    tr = tr(Legends.up(kind));
                    tr2 = tr(Legends.cap(kind));
                    optInt = jSONObject.optInt("victims");
                    if (optInt > 0) {
                        str = " · " + tr(Legends.victims(optInt));
                    } else {
                        str = "";
                    }
                    String optString2 = jSONObject.optString("state");
                    optString2.hashCode();
                    switch (optString2) {
                        case "escaped":
                            push(new Big(2, false, tr + tr(" УШЁЛ"), tr2 + tr(" ушёл от сталкера ") + optString + tr(" — ищет новую цель"), 0));
                            break;
                        case "killed":
                            String optString3 = jSONObject.optString("weapon");
                            String tr5 = tr("ЛЕГЕНДА ПОВЕРЖЕНА");
                            String tr6 = tr("Сталкер ");
                            String tr7 = tr(" убил легендарного ");
                            String tr8 = tr(Legends.gen(kind));
                            if (optString3.isEmpty() || "null".equals(optString3)) {
                                str2 = "";
                            } else {
                                str2 = " · " + optString3;
                            }
                            if (optInt > 0) {
                                str4 = tr(" · до гибели — ") + tr(Legends.victimsShort(optInt));
                            }
                            push(new Big(1, false, tr5, tr6 + optString + tr7 + tr8 + str2 + str4, jSONObject.optInt("tokens")));
                            break;
                        case "won":
                            push(new Big(3, false, tr + tr(" УБИЛ СТАЛКЕРА"), tr2 + tr(" убил ") + optString + str + tr(" — идёт к следующему"), 0));
                            break;
                        case "hunting":
                            if (jSONObject.optInt("hop", 1) > 1) {
                                tr3 = tr("ЛЕГЕНДАРНЫЙ ");
                                tr4 = tr(" ВЫБРАЛ НОВУЮ ЖЕРТВУ");
                                sb = new StringBuilder();
                            } else {
                                tr3 = tr("ЛЕГЕНДАРНЫЙ ");
                                tr4 = tr(" ВЫШЕЛ НА ОХОТУ");
                                sb = new StringBuilder();
                            }
                            sb.append(tr3);
                            sb.append(tr);
                            sb.append(tr4);
                            push(new Big(0, false, sb.toString(), tr("Его цель — сталкер ") + optString + where(jSONObject) + str, this.reward));
                            break;
                    }
                }
            }
        }
        kick();
    }

    void soon(JSONObject jSONObject) {
        if (jSONObject == null || !this.publicOn) {
            return;
        }
        long optLong = jSONObject.optLong("at");
        long currentTimeMillis = optLong - System.currentTimeMillis();
        if (currentTimeMillis <= 0) {
            return;
        }
        String str = optLong + ":" + (currentTimeMillis <= 90000 ? 1 : currentTimeMillis <= 660000 ? 10 : 60);
        if (str.equals(this.prefs.getString(SEEN_SOON, ""))) {
            return;
        }
        this.prefs.edit().putString(SEEN_SOON, str).apply();
        long max = Math.max(1L, Math.round(currentTimeMillis / 60000.0d));
        String format = (max < 55 || max > 65) ? String.format(Locale.ROOT, tr("ЛЕГЕНДЫ ЗОНЫ — ЧЕРЕЗ %d МИН"), Long.valueOf(max)) : tr("ЛЕГЕНДЫ ЗОНЫ — ЧЕРЕЗ ЧАС");
        String format2 = new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date(optLong));
        this.soonKind = Legends.kind(jSONObject);
        push(new Big(0, false, format, tr("Легендарный ") + tr(Legends.name(this.soonKind)) + tr(" выйдет на охоту в ") + format2 + tr(" — будь в игре, он выберет одного из вас"), jSONObject.optInt("reward", this.reward), this.soonKind));
        kick();
    }

    void paid(int i) {
        String tr;
        if (i > 0) {
            tr = "+" + ShopPage.fmt(i) + tr(" жетонов — уже на балансе магазина");
        } else {
            tr = tr("Пробная легенда — без награды");
        }
        String str = tr;
        Big big = this.cur;
        if (big != null && big.kind == 1 && this.cur.me) {
            this.cur.sub = str;
            this.cur.reward = i;
        } else {
            push(new Big(1, true, tr("НАГРАДА ЗА ЛЕГЕНДУ"), str, i));
        }
        kick();
    }

    private static String where(JSONObject jSONObject) {
        String str;
        String optString = jSONObject.optString("place");
        String optString2 = jSONObject.optString("game");
        optString2.hashCode();
        switch (optString2) {
            case "anomaly":
                str = "Anomaly";
                break;
            case "cs":
                str = "«Чистое небо»";
                break;
            case "ts":
                str = "«True Stalker»";
                break;
            case "cop":
                str = "«Зов Припяти»";
                break;
            case "soc":
                str = "«Тень Чернобыля»";
                break;
            default:
                str = "";
                break;
        }
        String replace = str.replace("«", "").replace("»", "");
        if (!replace.isEmpty() && optString.contains(replace)) {
            str = "";
        }
        if (optString.isEmpty()) {
            optString = str;
        } else if (!str.isEmpty()) {
            optString = optString + ", " + str;
        }
        if (optString.isEmpty()) {
            return "";
        }
        return " · " + tr(optString);
    }

    void live(String str, String str2, Bitmap bitmap, boolean z) {
        Big big = new Big(!z ? 1 : 0, z, str, str2 == null ? "" : str2, 0);
        big.face = bitmap;
        big.head = "ЖИВЫЕ СТАЛКЕРЫ";
        big.monster = "";
        this.queue.add(big);
        if (this.cur == null) {
            next();
        }
    }

    private void push(Big big) {
        if (big.monster == null) {
            big.monster = big.me ? this.eKind : Legends.kind(this.view);
        }
        this.queue.add(big);
        if (this.cur == null) {
            next();
        }
    }

    private void next() {
        this.cur = this.queue.poll();
        this.shownAt = SystemClock.uptimeMillis();
        invalidate();
    }

    private void kick() {
        removeCallbacks(this.redraw);
        post(this.redraw);
    }

    private void buzz(int i) {
        Vibrator vibrator;
        if (this.vibro && (vibrator = this.vib) != null && vibrator.hasVibrator()) {
            try {
                this.vib.vibrate(VibrationEffect.createWaveform(i == 0 ? new long[]{0, 60, 110, 90, 520, 60, 110, 90} : new long[]{0, 120, 90, 220}, -1));
            } catch (Exception unused) {
            }
        }
    }

    private float dp(float f) {
        return f * getResources().getDisplayMetrics().density * this.plaqueScale;
    }

    private static int tint(int i, int i2) {
        return (i & 16777215) | (Math.max(0, Math.min(255, i2)) << 24);
    }

    private boolean huntPill() {
        return this.eState == 1 && (System.currentTimeMillis() / 1000) - this.eBorn < HUNT_SEC;
    }

    private boolean publicPill() {
        JSONObject jSONObject = this.view;
        if (this.publicOn && jSONObject != null && !jSONObject.optBoolean("me") && "hunting".equals(jSONObject.optString("state")) && jSONObject.optLong("until") > System.currentTimeMillis()) {
            String str = jSONObject.optString("id") + ":" + jSONObject.optString("nick");
            long uptimeMillis = SystemClock.uptimeMillis();
            if (!str.equals(this.pubKey)) {
                this.pubKey = str;
                this.pubAt = uptimeMillis;
            }
            if (uptimeMillis - this.pubAt < PUBLIC_SHOW) {
                return true;
            }
        }
        return false;
    }

    private void drawHide(Canvas canvas, float f, float f2, int i) {
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(dp(11.0f));
        this.p.setLetterSpacing(0.12f);
        float measureText = this.p.measureText("✕  НЕ ПОКАЗЫВАТЬ");
        float dp = dp(24.0f);
        this.hideBtn.set(f - (measureText + dp(20.0f)), f2, f, f2 + dp);
        this.p.setStyle(Paint.Style.FILL);
        float f3 = i;
        this.p.setColor(tint(-15595512, Math.round(0.85f * f3)));
        float f4 = dp / 2.0f;
        canvas.drawRoundRect(this.hideBtn, f4, f4, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.0f));
        this.p.setColor(tint(-3884642, Math.round(f3 * 0.6f)));
        canvas.drawRoundRect(this.hideBtn, f4, f4, this.p);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setTextAlign(Paint.Align.CENTER);
        this.p.setColor(tint(-1515320, i));
        canvas.drawText("✕  НЕ ПОКАЗЫВАТЬ", this.hideBtn.centerX(), this.hideBtn.centerY() + dp(4.0f), this.p);
        this.p.setTextAlign(Paint.Align.LEFT);
        this.p.setLetterSpacing(0.0f);
        this.hideShown = true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!this.hideShown) {
            return false;
        }
        float dp = dp(8.0f);
        boolean z = motionEvent.getX() >= this.hideBtn.left - dp && motionEvent.getX() <= this.hideBtn.right + dp && motionEvent.getY() >= this.hideBtn.top - dp && motionEvent.getY() <= this.hideBtn.bottom + dp;
        if (motionEvent.getActionMasked() != 0 || !z) {
            return false;
        }
        SocialApi.setPlaques(getContext(), false);
        this.publicOn = false;
        Iterator<Big> it = this.queue.iterator();
        while (it.hasNext()) {
            if (!it.next().me) {
                it.remove();
            }
        }
        Big big = this.cur;
        if (big != null && !big.me) {
            next();
        }
        this.hideShown = false;
        Toast.makeText(getContext(), "Плашки легенд скрыты. Вернуть — «Настройки» → «Плашки легенд в игре»", 1).show();
        kick();
        return true;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        long uptimeMillis = SystemClock.uptimeMillis();
        this.hideShown = false;
        Big big = this.cur;
        if (big != null) {
            long j = big.me ? 6500L : 5200L;
            long j2 = uptimeMillis - this.shownAt;
            if (j2 > 880 + j) {
                next();
                if (this.cur == null) {
                    kick();
                    return;
                }
                return;
            }
            drawBig(canvas, this.cur, j2, j);
            this.pillShown = false;
            postInvalidateOnAnimation();
            return;
        }
        boolean huntPill = huntPill();
        boolean z = !huntPill && publicPill();
        if (this.pillHidden || (!huntPill && !z)) {
            this.pillShown = false;
            return;
        }
        if (!this.pillShown) {
            this.pillShown = true;
            this.pillAt = uptimeMillis;
        }
        float min = 1.0f - Math.min(1.0f, (uptimeMillis - this.pillAt) / 350.0f);
        float f = 1.0f - (min * min);
        if (huntPill) {
            drawHunt(canvas, uptimeMillis, f);
        } else {
            drawPublic(canvas, f);
        }
        removeCallbacks(this.redraw);
        postDelayed(this.redraw, f < 1.0f ? 16L : huntPill ? 80L : 1000L);
    }

    /* JADX WARN: Removed duplicated region for block: B:103:0x014d  */
    /* JADX WARN: Removed duplicated region for block: B:119:0x0038  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0147  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0167  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x01c7  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0238  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0302  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x035e  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x03b2  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x045f  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0479  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x04a8  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0034  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x04ac  */
    /* JADX WARN: Removed duplicated region for block: B:82:0x047c  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x0463  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x036d  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x0323  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x023c  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x022d  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x016d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawBig(android.graphics.Canvas r42, ru.stalker.anomaly.LegendBanner.Big r43, long r44, long r46) {
        /*
            Method dump skipped, instructions count: 1316
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LegendBanner.drawBig(android.graphics.Canvas, ru.stalker.anomaly.LegendBanner$Big, long, long):void");
    }

    private void drawHunt(Canvas canvas, long j, float f) {
        float f2;
        float f3;
        int i;
        float f4;
        float f5;
        float f6 = this.eAngle;
        float f7 = this.shownAngle;
        this.shownAngle = f7 + ((((((f6 - f7) % 360.0f) + 540.0f) % 360.0f) - 180.0f) * 0.35f);
        int i2 = this.eDist;
        boolean z = i2 >= 0 && i2 < 20;
        long max = Math.max(0L, (this.eBorn + HUNT_SEC) - (System.currentTimeMillis() / 1000));
        String str = tr("ЛЕГЕНДА · ") + tr(Legends.up(this.eKind)) + tr(" ИДЁТ ЗА ВАМИ");
        String tr = this.eDist < 0 ? tr("ДАЛЕКО") : tr("%d М").replace("%d", String.valueOf(this.eDist));
        String str2 = tr("уйдёт через ") + String.format(Locale.ROOT, "%d:%02d", Long.valueOf(max / 60), Long.valueOf(max % 60));
        float dp = dp(44.0f);
        float dp2 = dp(34.0f);
        float dp3 = dp(6.0f);
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(dp(9.5f));
        this.p.setLetterSpacing(0.2f);
        float measureText = this.p.measureText(str);
        this.p.setLetterSpacing(0.02f);
        this.p.setTextSize(dp(19.0f));
        float measureText2 = this.p.measureText(tr);
        this.p.setTypeface(MpLobby.COND_REG);
        this.p.setLetterSpacing(0.0f);
        this.p.setTextSize(dp(11.5f));
        float max2 = Math.max(measureText, measureText2 + dp(9.0f) + this.p.measureText(str2));
        float chipWidth = this.test ? 0.0f : chipWidth(this.reward, dp(15.0f)) + dp(10.0f);
        float dp4 = dp3 + dp2 + dp(10.0f) + max2 + dp(12.0f) + chipWidth;
        float width = (getWidth() - dp4) / 2.0f;
        float dp5 = dp(8.0f) - ((1.0f - f) * dp(30.0f));
        int round = Math.round(240.0f * f);
        float f8 = dp4 + width;
        this.r.set(width, dp5, f8, dp5 + dp);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(tint(-15399161, Math.round(230.0f * f)));
        float f9 = dp / 2.0f;
        canvas.drawRoundRect(this.r, f9, f9, this.p);
        float heartbeat = z ? heartbeat(2 * j) : heartbeat(j);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.3f));
        this.p.setColor(tint(RED, Math.round(((143.0f * heartbeat) + 112.0f) * f)));
        canvas.drawRoundRect(this.r, f9, f9, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float f10 = dp2 / 2.0f;
        float f11 = width + dp3 + f10;
        float f12 = f9 + dp5;
        this.p.setColor(tint(-14021879, round));
        canvas.drawCircle(f11, f12, f10, this.p);
        if (this.eDist < 0) {
            f3 = dp5;
            i = round;
            f2 = f8;
            f4 = f12;
            f5 = f10;
            portrait(canvas, this.eKind, f11, f4, f10 - dp(2.0f), i, false);
        } else {
            f2 = f8;
            f3 = dp5;
            i = round;
            f4 = f12;
            f5 = f10;
            canvas.save();
            canvas.rotate(this.shownAngle, f11, f4);
            this.path.reset();
            this.path.moveTo(f11, f4 - (0.66f * f5));
            float f13 = 0.44f * f5;
            float f14 = f4 + f13;
            this.path.lineTo(f11 + f13, f14);
            this.path.lineTo(f11, (0.18f * f5) + f4);
            this.path.lineTo(f11 - f13, f14);
            this.path.close();
            this.p.setColor(tint(z ? -1 : RED_HI, i));
            canvas.drawPath(this.path, this.p);
            canvas.restore();
        }
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.6f));
        this.p.setColor(tint(RED, Math.round(((111.0f * heartbeat) + 144.0f) * f)));
        canvas.drawCircle(f11, f4, f5, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float dp6 = f11 + f5 + dp(10.0f);
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextAlign(Paint.Align.LEFT);
        this.p.setTextSize(dp(9.5f));
        this.p.setLetterSpacing(0.2f);
        this.p.setColor(tint(RED_HI, i));
        canvas.drawText(str, dp6, f3 + (0.38f * dp), this.p);
        this.p.setLetterSpacing(0.02f);
        this.p.setTextSize(dp(19.0f));
        this.p.setColor(tint(z ? heartbeat > 0.5f ? -1 : -30088 : -660527, i));
        canvas.drawText(tr, dp6, f3 + (0.82f * dp), this.p);
        this.p.setTypeface(MpLobby.COND_REG);
        this.p.setLetterSpacing(0.0f);
        this.p.setTextSize(dp(11.5f));
        this.p.setColor(tint(-4608364, i));
        canvas.drawText(str2, dp6 + measureText2 + dp(9.0f), f3 + (dp * 0.8f), this.p);
        if (chipWidth > 0.0f) {
            reward(canvas, (f2 - dp3) - dp(2.0f), f4, this.reward, i, dp(15.0f));
        }
    }

    private void drawPublic(Canvas canvas, float f) {
        JSONObject jSONObject = this.view;
        if (jSONObject == null) {
            return;
        }
        long max = Math.max(0L, (jSONObject.optLong("until") - System.currentTimeMillis()) / 1000);
        String tr = tr(Legends.up(Legends.kind(jSONObject)));
        String tr2 = tr("  охотится на  ");
        String optString = jSONObject.optString("nick");
        String str = where(jSONObject) + " · " + String.format(Locale.ROOT, "%d:%02d", Long.valueOf(max / 60), Long.valueOf(max % 60));
        float dp = dp(30.0f);
        float dp2 = dp(22.0f);
        float dp3 = dp(4.0f);
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(dp(10.0f));
        this.p.setLetterSpacing(0.2f);
        float measureText = this.p.measureText(tr);
        this.p.setLetterSpacing(0.0f);
        this.p.setTypeface(MpLobby.COND_REG);
        this.p.setTextSize(dp(12.0f));
        float measureText2 = this.p.measureText(tr2);
        float measureText3 = this.p.measureText(str);
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(dp(13.0f));
        float f2 = dp3 + dp2;
        String cut = cut(optString, Math.max(dp(40.0f), (getWidth() * 0.62f) - (((((f2 + dp(8.0f)) + measureText) + measureText2) + measureText3) + dp(12.0f))));
        float measureText4 = this.p.measureText(cut);
        float dp4 = f2 + dp(8.0f) + measureText + measureText2 + measureText4 + measureText3 + dp(12.0f);
        float width = (getWidth() - dp4) / 2.0f;
        float dp5 = dp(8.0f) - ((1.0f - f) * dp(24.0f));
        int round = Math.round(235.0f * f);
        float f3 = dp4 + width;
        float f4 = dp5 + dp;
        this.r.set(width, dp5, f3, f4);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(tint(-15595512, Math.round(216.0f * f)));
        float f5 = dp / 2.0f;
        canvas.drawRoundRect(this.r, f5, f5, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.1f));
        this.p.setColor(tint(RED, Math.round(144.0f * f)));
        canvas.drawRoundRect(this.r, f5, f5, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float f6 = dp2 / 2.0f;
        float f7 = width + dp3 + f6;
        float f8 = dp5 + f5;
        portrait(canvas, Legends.kind(jSONObject), f7, f8, f6, round, false);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.4f));
        this.p.setColor(tint(RED, round));
        canvas.drawCircle(f7, f8, f6, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float dp6 = f6 + f7 + dp(8.0f);
        float dp7 = dp(4.5f) + f8;
        this.p.setTextAlign(Paint.Align.LEFT);
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(dp(10.0f));
        this.p.setLetterSpacing(0.2f);
        this.p.setColor(tint(RED_HI, round));
        canvas.drawText(tr, dp6, dp7 - dp(0.5f), this.p);
        float f9 = dp6 + measureText;
        this.p.setLetterSpacing(0.0f);
        this.p.setTypeface(MpLobby.COND_REG);
        this.p.setTextSize(dp(12.0f));
        this.p.setColor(tint(-4608364, round));
        canvas.drawText(tr2, f9, dp7, this.p);
        float f10 = f9 + measureText2;
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(dp(13.0f));
        this.p.setColor(tint(-660527, round));
        canvas.drawText(cut, f10, dp7, this.p);
        this.p.setTypeface(MpLobby.COND_REG);
        this.p.setTextSize(dp(12.0f));
        this.p.setColor(tint(-4608364, round));
        canvas.drawText(str, f10 + measureText4, dp7, this.p);
        if (f > 0.6f) {
            drawHide(canvas, f3, f4 + dp(4.0f), round);
        }
    }

    private float chipWidth(int i, float f) {
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(f);
        this.p.setLetterSpacing(0.02f);
        return (0.5f * f) + f + dp(5.0f) + this.p.measureText("+" + ShopPage.fmt(i)) + (f * 0.55f);
    }

    private float reward(Canvas canvas, float f, float f2, int i, int i2, float f3) {
        String str = "+" + ShopPage.fmt(i);
        float chipWidth = chipWidth(i, f3);
        float f4 = (1.75f * f3) / 2.0f;
        this.rr.set(f - chipWidth, f2 - f4, f, f2 + f4);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(tint(-14936824, (i2 * 232) / 255));
        canvas.drawRoundRect(this.rr, f4, f4, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.2f));
        this.p.setColor(tint(GOLD, (i2 * 200) / 255));
        canvas.drawRoundRect(this.rr, f4, f4, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float f5 = this.rr.left + (0.5f * f3);
        float f6 = f3 / 2.0f;
        float f7 = f5 + f3;
        this.coin.setBounds(Math.round(f5), Math.round(f2 - f6), Math.round(f7), Math.round(f6 + f2));
        this.coin.setAlpha(i2);
        this.coin.draw(canvas);
        this.p.setTypeface(MpLobby.COND);
        this.p.setTextSize(f3);
        this.p.setLetterSpacing(0.02f);
        this.p.setTextAlign(Paint.Align.LEFT);
        this.p.setColor(tint(GOLD_HI, i2));
        canvas.drawText(str, f7 + dp(5.0f), f2 + (f3 * 0.36f), this.p);
        return chipWidth;
    }

    private void face(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, int i) {
        canvas.save();
        this.path.reset();
        this.path.addCircle(f, f2, f3, Path.Direction.CW);
        canvas.clipPath(this.path);
        this.rr.set(f - f3, f2 - f3, f + f3, f2 + f3);
        this.p.setAlpha(i);
        canvas.drawBitmap(bitmap, (Rect) null, this.rr, this.p);
        canvas.restore();
    }

    private void portrait(Canvas canvas, String str, float f, float f2, float f3, int i, boolean z) {
        Legends.Faces faces = this.faces;
        Paint paint = this.p;
        if (z) {
            i = (i * 3) / 4;
        }
        faces.draw(canvas, paint, str, f, f2, f3, i, z ? this.grey : null);
    }

    private void rays(Canvas canvas, float f, float f2, float f3, long j, int i) {
        canvas.save();
        canvas.rotate(j * 0.02f, f, f2);
        float f4 = f3 * 1.6f;
        this.p.setStyle(Paint.Style.FILL);
        this.p.setShader(new RadialGradient(f, f2, f4, tint(GOLD_HI, (i * 112) / 255), tint(GOLD, 0), Shader.TileMode.CLAMP));
        this.path.reset();
        for (int i2 = 0; i2 < 12; i2++) {
            double d = (i2 * 3.141592653589793d) / 6.0d;
            double d2 = 0.14279966607226333d + d;
            this.path.moveTo(f, f2);
            this.path.lineTo((((float) Math.cos(d)) * f4) + f, f2 + (((float) Math.sin(d)) * f4));
            this.path.lineTo((((float) Math.cos(d2)) * f4) + f, (((float) Math.sin(d2)) * f4) + f2);
            this.path.close();
        }
        canvas.drawPath(this.path, this.p);
        this.p.setShader(null);
        canvas.restore();
    }

    private String cut(String str, float f) {
        if (str == null) {
            return "";
        }
        if (this.p.measureText(str) <= f) {
            return str;
        }
        while (str.length() > 2) {
            if (this.p.measureText(str + "…") <= f) {
                break;
            }
            str = str.substring(0, str.length() - 1);
        }
        return str + "…";
    }

    private static float heartbeat(long j) {
        float f = (j % 1000) / 1000.0f;
        return Math.max(bump(f, 0.08f), bump(f, 0.3f) * 0.7f);
    }

    private static float bump(float f, float f2) {
        float f3 = (f - f2) / 0.06f;
        return (float) Math.exp((-f3) * f3);
    }

    private static float ease(float f) {
        float max = 1.0f - Math.max(0.0f, Math.min(1.0f, f));
        return 1.0f - ((max * max) * max);
    }
}
