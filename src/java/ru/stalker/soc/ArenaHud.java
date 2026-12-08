package ru.stalker.soc;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import ru.stalker.soc.SocialViews;

/* loaded from: classes2.dex */
final class ArenaHud extends View {
    static final int ASH = -6646390;
    static final int BONE = -1186090;
    static final int GOLD = -1457046;
    static final int NOTICES_FULL = 1;
    static final int NOTICES_OFF = 2;
    static final int NOTICES_SHORT = 0;
    static final String PREF_BATTLE_NOTICES = "battle_notices";
    static final int RED = -46274;
    private final boolean[] active;
    private boolean alive;
    private final List<Ann> anns;
    private final Map<String, Bitmap> badges;
    private final RectF board;
    private final List<RectF> busy;
    private final int[] colorIdx;
    private long deadAt;
    private final float[] dist;
    private final float dp;
    private final int[] emblem;
    private boolean ended;
    private final Engine engine;
    private final List<Kill> feed;
    private final Paint glow;
    private boolean have;
    private final int[] here;
    private String killedBy;
    private int killedByTeam;
    private String killedWith;
    private final Map<String, String> lastKiller;
    private int left;
    private int limit;
    private String myName;
    private int myTeam;
    private final int[] n1;
    private final int[] n2;
    private int nPts;
    private final String[][] names;
    private final int notices;
    private final int[] owner;
    private final Paint p;
    private final Path path;
    private int phase;
    private final int[] prog;
    private final RectF rf;
    private int round;
    private long roundAt;
    private boolean running;
    private int s1;
    private int s2;
    private boolean safe;
    private final Paint solid;
    private final float[] sx;
    private final float[] sy;
    private boolean tdm;
    private final int[] teamColor;
    private final String[] teamName;
    private final Runnable tick;
    private int timeLimit;
    private final RectF tmp;
    private final Paint tp;
    private String variant;
    private final boolean[] vis;
    private boolean wasAlive;
    private long waveAt;

    interface Engine {
        boolean inWorld();

        List<RectF> occupied();

        String poll();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    static String[][] pointNames(String str) {
        return "l02_garbage".equals(str) ? new String[][]{new String[]{"А", "Север"}, new String[]{"Б", "Ангар"}, new String[]{"В", "Юг"}} : "l05_bar".equals(str) ? new String[][]{new String[]{"А", "Двор"}, new String[]{"Б", "Бар"}, new String[]{"В", "Застава"}} : "l03_agroprom".equals(str) ? new String[][]{new String[]{"А", "Запад"}, new String[]{"Б", "Завод"}, new String[]{"В", "Восток"}} : "zaton".equals(str) ? new String[][]{new String[]{"А", "Отмель"}, new String[]{"Б", "Скадовск"}, new String[]{"В", "Стоянка"}} : "jupiter".equals(str) ? new String[][]{new String[]{"А", "Запад"}, new String[]{"Б", "Центр"}, new String[]{"В", "Карьер"}} : "pripyat".equals(str) ? new String[][]{new String[]{"А", "Запад"}, new String[]{"Б", "Центр"}, new String[]{"В", "Набережная"}} : new String[][]{new String[]{"А", ""}, new String[]{"Б", ""}, new String[]{"В", ""}};
    }

    private static final class Kill {
        long at;
        int flags;
        boolean hs;
        String killer;
        int kt;
        boolean mine;
        int streak;
        String victim;
        int vt;
        String weapon;

        private Kill() {
        }
    }

    private static final class Ann {
        long at;
        String badge;
        String big;
        int color;
        long dur;
        boolean major;
        String small;

        private Ann() {
        }
    }

    ArenaHud(Context context, String str, String str2, String str3, int i, int i2, int i3, int i4, Engine engine) {
        super(context);
        String[] strArr = new String[3];
        this.teamName = strArr;
        int[] iArr = new int[3];
        this.teamColor = iArr;
        int[] iArr2 = {-1, -1, -1};
        this.emblem = iArr2;
        int[] iArr3 = {-1, -1, -1};
        this.colorIdx = iArr3;
        this.p = new Paint(3);
        Paint paint = new Paint(1);
        this.tp = paint;
        this.glow = new Paint(1);
        this.solid = new Paint(1);
        this.rf = new RectF();
        this.tmp = new RectF();
        this.path = new Path();
        this.badges = new HashMap();
        this.tdm = true;
        this.alive = true;
        this.wasAlive = true;
        this.variant = "peredel";
        this.myName = "";
        this.owner = new int[8];
        this.prog = new int[8];
        this.n1 = new int[8];
        this.n2 = new int[8];
        this.here = new int[8];
        this.sx = new float[8];
        this.sy = new float[8];
        this.dist = new float[8];
        this.vis = new boolean[8];
        this.active = new boolean[]{true, true, true, true, true, true, true, true};
        this.lastKiller = new HashMap();
        this.feed = new ArrayList();
        this.anns = new ArrayList();
        this.busy = new ArrayList();
        this.board = new RectF();
        this.tick = new Runnable() { // from class: ru.stalker.soc.ArenaHud.1
            @Override // java.lang.Runnable
            public void run() {
                String str4;
                if (ArenaHud.this.running) {
                    try {
                        str4 = ArenaHud.this.engine.poll();
                    } catch (Throwable unused) {
                        str4 = "";
                    }
                    ArenaHud.this.parse(str4);
                    boolean z = ArenaHud.this.have && ArenaHud.this.engine.inWorld();
                    ArenaHud.this.setVisibility(z ? 0 : 4);
                    if (z) {
                        ArenaHud.this.invalidate();
                    }
                    ArenaHud.this.postDelayed(this, 33L);
                }
            }
        };
        this.engine = engine;
        int i5 = context.getSharedPreferences("launcher", 4).getInt(PREF_BATTLE_NOTICES, 0);
        if (i5 != 1 && i5 != 2) {
            i5 = 0;
        }
        this.notices = i5;
        this.names = pointNames(str);
        strArr[1] = (str2 == null || str2.isEmpty()) ? "Свобода" : str2;
        strArr[2] = (str3 == null || str3.isEmpty()) ? "Наёмники" : str3;
        iArr[0] = -4604222;
        iArr[1] = i2 >= 0 ? SocialArt.clanColor(i2) : -8660886;
        int clanColor = i4 >= 0 ? SocialArt.clanColor(i4) : -10834177;
        iArr[2] = clanColor;
        if (iArr[1] == clanColor) {
            iArr[2] = -10834177;
        }
        iArr2[1] = i2 >= 0 ? i : -1;
        iArr2[2] = i4 >= 0 ? i3 : -1;
        iArr3[1] = i2;
        iArr3[2] = i4;
        this.dp = context.getResources().getDisplayMetrics().density;
        paint.setTypeface(SocialArt.COND);
        setWillNotDraw(false);
        setClickable(false);
        setFocusable(false);
    }

    void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        post(this.tick);
    }

    void stop() {
        this.running = false;
        removeCallbacks(this.tick);
    }

    private Bitmap badge(String str) {
        Bitmap bitmap = null;
        if (str == null) {
            return null;
        }
        if (this.badges.containsKey(str)) {
            return this.badges.get(str);
        }
        try {
            bitmap = SocialArt.res(getContext(), "cb_b_" + str);
        } catch (Throwable unused) {
        }
        this.badges.put(str, bitmap);
        return bitmap;
    }

    private static int i(String[] strArr, int i) {
        try {
            if (i < strArr.length) {
                return Integer.parseInt(strArr[i]);
            }
        } catch (NumberFormatException unused) {
        }
        return 0;
    }

    private static float f(String[] strArr, int i) {
        try {
            if (i < strArr.length) {
                return Float.parseFloat(strArr[i]);
            }
        } catch (NumberFormatException unused) {
        }
        return 0.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v33 */
    public void parse(String str) {
        boolean z;
        if (str == null || str.isEmpty()) {
            return;
        }
        String[] split = str.split("\n");
        int length = split.length;
        ?? r3 = 0;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            char c = 65535;
            String[] split2 = split[i].split("\\|", -1);
            if (split2.length == 0) {
                z = r3;
            } else {
                String str2 = split2[r3];
                str2.hashCode();
                boolean z2 = true;
                switch (str2.hashCode()) {
                    case 65:
                        if (str2.equals("A")) {
                            c = r3;
                            break;
                        }
                        break;
                    case 69:
                        if (str2.equals("E")) {
                            c = 1;
                            break;
                        }
                        break;
                    case 80:
                        if (str2.equals("P")) {
                            c = 2;
                            break;
                        }
                        break;
                }
                switch (c) {
                    case 0:
                        this.have = "1".equals(split2.length > 1 ? split2[1] : "");
                        this.tdm = "tdm".equals(split2.length > 2 ? split2[2] : "");
                        this.myTeam = i(split2, 3);
                        this.s1 = i(split2, 4);
                        this.s2 = i(split2, 5);
                        this.limit = i(split2, 6);
                        this.timeLimit = i(split2, 7);
                        int i3 = i(split2, 8);
                        if (i3 + 5 < this.round) {
                            z = false;
                            this.ended = false;
                            this.lastKiller.clear();
                        } else {
                            z = false;
                        }
                        if (i3 != this.round) {
                            this.round = i3;
                            this.roundAt = SystemClock.uptimeMillis();
                        }
                        int i4 = i(split2, 9);
                        if (i4 == 2 && this.phase != 2) {
                            this.waveAt = SystemClock.uptimeMillis();
                        }
                        this.phase = i4;
                        this.left = i(split2, 10);
                        this.safe = i(split2, 11) == 1 ? true : z;
                        this.alive = i(split2, 12) == 1 ? true : z;
                        if (split2.length > 13 && !split2[13].isEmpty()) {
                            this.variant = split2[13];
                        }
                        if (split2.length > 14) {
                            this.myName = split2[14];
                        }
                        if (this.wasAlive && !this.alive) {
                            this.deadAt = SystemClock.uptimeMillis();
                        }
                        boolean z3 = this.alive;
                        if (z3) {
                            this.killedBy = null;
                        }
                        this.wasAlive = z3;
                        checkEnd();
                        continue;
                    case 1:
                        event(split2);
                        break;
                    case 2:
                        int i5 = i(split2, 1);
                        if (i5 >= 0 && i5 < 8) {
                            this.owner[i5] = i(split2, 2);
                            this.prog[i5] = i(split2, 3);
                            this.n1[i5] = i(split2, 4);
                            this.n2[i5] = i(split2, 5);
                            this.sx[i5] = f(split2, 6);
                            this.sy[i5] = f(split2, 7);
                            this.vis[i5] = i(split2, 8) == 1;
                            this.dist[i5] = f(split2, 9);
                            this.here[i5] = i(split2, 10);
                            boolean[] zArr = this.active;
                            if (split2.length > 11 && i(split2, 11) != 1) {
                                z2 = false;
                            }
                            zArr[i5] = z2;
                            i2 = Math.max(i2, i5 + 1);
                            break;
                        }
                        break;
                }
                z = false;
            }
            i++;
            r3 = z;
        }
        if (i2 > 0) {
            this.nPts = i2;
        }
    }

    private void checkEnd() {
        if (this.ended || !this.tdm || this.myTeam < 1) {
            return;
        }
        int uptimeMillis = this.round + ((int) ((SystemClock.uptimeMillis() - this.roundAt) / 1000));
        int i = this.limit;
        boolean z = false;
        boolean z2 = i > 0 && (this.s1 >= i || this.s2 >= i);
        int i2 = this.timeLimit;
        if (i2 > 0 && uptimeMillis >= i2 * 60 && this.round > 0) {
            z = true;
        }
        if (z2 || z) {
            this.ended = true;
            int i3 = this.myTeam;
            int i4 = i3 == 1 ? this.s1 : this.s2;
            int i5 = i3 == 1 ? this.s2 : this.s1;
            if (i4 > i5) {
                ann("victory", "ПОБЕДА", team(i3) + " · " + i4 + " : " + i5, GOLD, 5200L, true);
                return;
            }
            if (i4 < i5) {
                ann("defeat", "ПОРАЖЕНИЕ", team(3 - i3) + " · " + i5 + " : " + i4, -4668724, 5200L, true);
                return;
            }
            ann("variant_" + this.variant, "НИЧЬЯ", i4 + " : " + i5, BONE, 4200L, true);
        }
    }

    private String team(int i) {
        return (i == 1 || i == 2) ? this.teamName[i] : "—";
    }

    private int color(int i) {
        return (i < 0 || i > 2) ? this.teamColor[0] : this.teamColor[i];
    }

    private String pointTitle(int i) {
        String[][] strArr = this.names;
        String[] strArr2 = i < strArr.length ? strArr[i] : new String[]{String.valueOf((char) (i + 1040)), ""};
        if (strArr2[1].isEmpty()) {
            return "Точка " + strArr2[0];
        }
        return strArr2[0] + " · " + strArr2[1];
    }

    private String variantName() {
        String str = this.variant;
        str.hashCode();
        switch (str) {
            case "shturm":
                return "ШТУРМ";
            case "vybros":
                return "ПОСЛЕДНИЙ ВЫБРОС";
            case "lihoradka":
                return "ЛИХОРАДКА";
            default:
                return "ПЕРЕДЕЛ";
        }
    }

    private void ann(String str, String str2, String str3, int i, long j, boolean z) {
        Ann ann = new Ann();
        ann.badge = str;
        ann.big = str2;
        ann.small = str3;
        ann.color = i;
        ann.dur = j;
        ann.major = z;
        if (z) {
            int i2 = !this.anns.isEmpty() ? 1 : 0;
            while (i2 < this.anns.size() && this.anns.get(i2).major) {
                i2++;
            }
            this.anns.add(i2, ann);
        } else {
            this.anns.add(ann);
        }
        while (this.anns.size() > 5) {
            this.anns.remove(r3.size() - 1);
        }
    }

    private void killAnn(String str, String str2, String str3, int i, long j, boolean z, boolean z2) {
        int i2 = this.notices;
        if (i2 == 1) {
            ann(str, str2, str3, i, j, z);
        } else if (i2 == 0 && z2) {
            ann(str, str2, str3, i, Math.min(j, 1400L), false);
        }
    }

    private void event(String[] strArr) {
        int i;
        boolean z;
        int i2;
        String str;
        String str2;
        String str3;
        String str4;
        String str5 = strArr.length > 1 ? strArr[1] : "";
        str5.hashCode();
        switch (str5) {
            case "stormed":
                ann("stormed", "ВСЕ ТОЧКИ ВЗЯТЫ", team(1) + " — штурм удался", color(1), 3200L, true);
                break;
            case "ann":
                String str6 = strArr.length > 2 ? strArr[2] : "";
                String str7 = strArr.length > 3 ? strArr[3] : "";
                int i3 = i(strArr, 4);
                if (this.myName.isEmpty() || !str7.equals(this.myName)) {
                    i = 8;
                    z = false;
                } else {
                    i = 8;
                    z = true;
                }
                if (!"first".equals(str6)) {
                    if (str6.startsWith("streak")) {
                        try {
                            i2 = Integer.parseInt(str6.substring(6));
                        } catch (NumberFormatException unused) {
                            i2 = 0;
                        }
                        if (i2 >= 20) {
                            str = "streak20";
                        } else {
                            str = i2 >= 12 ? "streak12" : i2 >= i ? "streak8" : i2 >= 5 ? "streak5" : "streak3";
                        }
                        if (i2 >= 20) {
                            str2 = "ЛЕГЕНДА ЗОНЫ";
                        } else {
                            str2 = i2 >= 12 ? "НЕУДЕРЖИМ" : i2 >= i ? "ГРОЗА ЗОНЫ" : i2 >= 5 ? "ОХОТНИК" : "СЕРИЯ";
                        }
                        String str8 = str2 + "  ×" + i2;
                        if (z) {
                            str7 = "вы";
                        }
                        killAnn(str, str8, str7 + " · " + team(i3), color(i3), 2400L, z || i2 >= i, z);
                        break;
                    }
                } else {
                    if (z) {
                        str7 = "вы";
                    }
                    killAnn("first_blood", "ПЕРВАЯ КРОВЬ", str7 + " · " + team(i3), color(i3), 2600L, true, z);
                    break;
                }
                break;
            case "cap":
                int i4 = i(strArr, 2);
                int i5 = i(strArr, 3);
                boolean z2 = i5 == this.myTeam;
                String str9 = z2 ? "capture" : "lost";
                String upperCase = pointTitle(i4).toUpperCase(Locale.ROOT);
                if (z2) {
                    str3 = "ваш клан взял точку";
                } else {
                    str3 = team(i5) + " взяли точку";
                }
                ann(str9, upperCase, str3, color(i5), 2000L, false);
                break;
            case "hot":
                ann("hot", "ГОРЯЧАЯ ТОЧКА", pointTitle(i(strArr, 2)) + " · очки втрое", -7471300, 2600L, true);
                break;
            case "kill":
                Kill kill = new Kill();
                kill.killer = strArr.length > 2 ? strArr[2] : "";
                kill.kt = i(strArr, 3);
                kill.victim = strArr.length > 4 ? strArr[4] : "";
                kill.vt = i(strArr, 5);
                kill.weapon = strArr.length > 6 ? strArr[6] : "";
                kill.hs = i(strArr, 7) == 1;
                kill.streak = i(strArr, 8);
                kill.flags = i(strArr, 9);
                kill.at = SystemClock.uptimeMillis();
                kill.mine = !this.myName.isEmpty() && (this.myName.equals(kill.killer) || this.myName.equals(kill.victim));
                if (this.notices != 2) {
                    this.feed.add(kill);
                    if (this.feed.size() > (this.notices != 1 ? 3 : 5)) {
                        this.feed.remove(0);
                    }
                }
                if (kill.flags != 0 || kill.killer.isEmpty()) {
                    str4 = null;
                } else {
                    if (!this.myName.isEmpty() && this.myName.equals(kill.killer) && kill.victim.equals(this.lastKiller.get(this.myName))) {
                        str4 = null;
                        killAnn("revenge", "МЕСТЬ", "вы отомстили " + kill.victim, -41649, 2400L, true, true);
                    } else {
                        str4 = null;
                    }
                    this.lastKiller.put(kill.victim, kill.killer);
                }
                if (!this.myName.isEmpty() && this.myName.equals(kill.victim)) {
                    this.killedBy = kill.flags == 2 ? "выброс" : (kill.flags == 1 || kill.killer.isEmpty()) ? str4 : kill.killer;
                    this.killedWith = kill.flags == 0 ? kill.weapon : "";
                    this.killedByTeam = kill.kt;
                }
                if (!this.myName.isEmpty() && this.myName.equals(kill.killer) && kill.hs && kill.flags == 0) {
                    killAnn("headshot", "В ГОЛОВУ", kill.victim, -6226084, 1300L, false, true);
                    break;
                }
                break;
            case "neut":
                int i6 = i(strArr, 2);
                if (i(strArr, 3) == this.myTeam) {
                    ann("lost", pointTitle(i6).toUpperCase(Locale.ROOT), "ваш клан теряет точку", RED, 1800L, false);
                    break;
                }
                break;
            case "next":
                ann("storm_next", "ШТУРМ · " + pointTitle(i(strArr, 2)).toUpperCase(Locale.ROOT), this.myTeam == 1 ? "вперёд — следующая точка" : "держите следующую точку", GOLD, 2400L, true);
                break;
            case "warn":
                ann("blowout_warn", "ВЫБРОС", "в укрытие — к точкам своего клана".concat("vybros".equals(this.variant) ? "" : " или на базу"), RED, 3200L, true);
                break;
            case "wave":
                int i7 = i(strArr, 3);
                this.waveAt = SystemClock.uptimeMillis();
                if (i7 > 0) {
                    ann("blowout_wave", i(strArr, 2) == 1 ? "ВОЛНА ВЫБРОСА" : "ВТОРАЯ ВОЛНА", "накрыло: " + i7, RED, 2600L, true);
                    break;
                } else {
                    ann("sheltered", "ВСЕ В УКРЫТИИ", "волна прошла стороной", -8589188, 2200L, true);
                    break;
                }
            case "round":
                this.feed.clear();
                ann("variant_" + this.variant, variantName(), team(1) + "  против  " + team(2), GOLD, 3200L, true);
                break;
        }
    }

    private float d(float f) {
        return f * this.dp;
    }

    private boolean free(RectF rectF) {
        Iterator<RectF> it = this.busy.iterator();
        while (it.hasNext()) {
            if (RectF.intersects(rectF, it.next())) {
                return false;
            }
        }
        return true;
    }

    private float overlap(RectF rectF) {
        RectF rectF2 = new RectF();
        Iterator<RectF> it = this.busy.iterator();
        float f = 0.0f;
        while (it.hasNext()) {
            if (rectF2.setIntersect(rectF, it.next())) {
                f += rectF2.width() * rectF2.height();
            }
        }
        return f;
    }

    private void layoutBusy(int i, int i2) {
        this.busy.clear();
        try {
            List<RectF> occupied = this.engine.occupied();
            if (occupied != null) {
                for (RectF rectF : occupied) {
                    this.busy.add(new RectF(rectF.left - d(4.0f), rectF.top - d(4.0f), rectF.right + d(4.0f), rectF.bottom + d(4.0f)));
                }
            }
        } catch (Throwable unused) {
        }
        float min = Math.min(i, i2);
        float f = 0.36f * min;
        this.busy.add(new RectF(0.0f, 0.0f, f, f));
        float f2 = i;
        this.busy.add(new RectF(f2 - (0.16f * min), 0.0f, f2, 0.07f * min));
        float f3 = i2;
        this.busy.add(new RectF(f2 - f, f3 - (min * 0.2f), f2, f3));
    }

    private void layoutBoard(int i) {
        float f = i;
        float min = Math.min(d(560.0f), 0.5f * f);
        float d = d(240.0f);
        float d2 = d(46.0f);
        float d3 = d(5.0f);
        for (int i2 = 0; i2 < 3; i2++) {
            float d4 = (i2 * d(26.0f)) + d3;
            float f2 = 0.0f;
            float f3 = f;
            for (RectF rectF : this.busy) {
                if (rectF.bottom >= d4 && rectF.top <= d4 + d2) {
                    if (rectF.centerX() < f / 2.0f) {
                        f2 = Math.max(f2, rectF.right);
                    } else {
                        f3 = Math.min(f3, rectF.left);
                    }
                }
            }
            float d5 = (f3 - f2) - d(12.0f);
            if (d5 >= d) {
                float min2 = Math.min(min, d5) / 2.0f;
                float max = Math.max(f2 + d(6.0f) + min2, Math.min((f3 - d(6.0f)) - min2, f / 2.0f));
                this.board.set(max - min2, d4, max + min2, d2 + d4);
                return;
            }
        }
        float f4 = f / 2.0f;
        float f5 = d / 2.0f;
        this.board.set(f4 - f5, d3, f4 + f5, d2 + d3);
    }

    private void text(Canvas canvas, String str, float f, float f2, float f3, int i, Paint.Align align, boolean z, float f4) {
        this.tp.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        this.tp.setTextSize(d(f3));
        this.tp.setTextAlign(align);
        this.tp.setLetterSpacing(f4);
        this.tp.setStyle(Paint.Style.STROKE);
        this.tp.setStrokeWidth(d(2.4f));
        this.tp.setColor(Color.argb(Math.round(Color.alpha(i) * 0.75f), 0, 0, 0));
        canvas.drawText(str, f, f2, this.tp);
        this.tp.setStyle(Paint.Style.FILL);
        this.tp.setColor(i);
        canvas.drawText(str, f, f2, this.tp);
        this.tp.setLetterSpacing(0.0f);
    }

    private void text(Canvas canvas, String str, float f, float f2, float f3, int i, Paint.Align align, boolean z) {
        text(canvas, str, f, f2, f3, i, align, z, 0.0f);
    }

    private String fit(String str, float f, float f2, boolean z) {
        this.tp.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        this.tp.setTextSize(d(f));
        this.tp.setLetterSpacing(0.0f);
        if (this.tp.measureText(str) <= f2) {
            return str;
        }
        while (str.length() > 1) {
            if (this.tp.measureText(str + "…") <= f2) {
                break;
            }
            str = str.substring(0, str.length() - 1);
        }
        return str + "…";
    }

    private static int alpha(int i, float f) {
        return Color.argb(Math.round(Color.alpha(i) * Math.max(0.0f, Math.min(1.0f, f))), Color.red(i), Color.green(i), Color.blue(i));
    }

    private static int darker(int i) {
        return Color.argb(Color.alpha(i), Color.red(i) / 2, Color.green(i) / 2, Color.blue(i) / 2);
    }

    private Paint paintColor(int i) {
        this.solid.setColor(i);
        return this.solid;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.have) {
            long uptimeMillis = SystemClock.uptimeMillis();
            int width = getWidth();
            int height = getHeight();
            layoutBusy(width, height);
            layoutBoard(width);
            drawWave(canvas, width, height, uptimeMillis);
            drawMarkers(canvas, width, height, uptimeMillis);
            drawBoard(canvas, uptimeMillis);
            float drawBlowout = drawBlowout(canvas, drawPointsRow(canvas, uptimeMillis), uptimeMillis);
            drawCapture(canvas, width, height, uptimeMillis);
            drawFeed(canvas, width, height, uptimeMillis);
            drawDeath(canvas, width, height, uptimeMillis);
            drawAnns(canvas, width, height, drawBlowout, uptimeMillis);
        }
    }

    private void plate(Canvas canvas, RectF rectF, float f, int i, float f2) {
        this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, alpha(-232774616, f2), alpha(-234156785, f2), Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, f, f, this.p);
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(d(1.0f));
        this.p.setColor(alpha(i, 0.55f * f2));
        canvas.drawRoundRect(rectF, f, f, this.p);
        this.p.setColor(alpha(822083583, f2));
        canvas.drawLine(rectF.left + f, rectF.top + d(1.0f), rectF.right - f, rectF.top + d(1.0f), this.p);
        this.p.setStyle(Paint.Style.FILL);
    }

    private void banner(Canvas canvas, int i, float f, float f2, float f3) {
        Canvas canvas2;
        if (this.emblem[i] >= 0) {
            try {
                float f4 = f3 / 2.0f;
                float f5 = f - f4;
                float f6 = f2 - f4;
                canvas2 = canvas;
                try {
                    SocialViews.Hex.draw(canvas2, getContext(), f5, f6, f3, f3, this.emblem[i], this.colorIdx[i], this.p, this.tmp, this.path);
                    this.p.setColorFilter(null);
                    this.p.setShader(null);
                    this.p.setMaskFilter(null);
                    this.p.setAlpha(255);
                    return;
                } catch (Throwable unused) {
                }
            } catch (Throwable unused2) {
            }
        }
        canvas2 = canvas;
        int color = color(i);
        this.path.reset();
        float f7 = 0.4f * f3;
        float f8 = 0.48f * f3;
        float f9 = f - f7;
        float f10 = f2 - f8;
        this.path.moveTo(f9, f10);
        float f11 = f + f7;
        this.path.lineTo(f11, f10);
        float f12 = f2 + (0.2f * f8);
        this.path.lineTo(f11, f12);
        float f13 = f7 * 0.8f;
        float f14 = f2 + (0.75f * f8);
        float f15 = f2 + f8;
        this.path.quadTo(f + f13, f14, f, f15);
        this.path.quadTo(f - f13, f14, f9, f12);
        this.path.close();
        this.p.setShader(new LinearGradient(0.0f, f10, 0.0f, f15, alpha(color, 0.95f), alpha(darker(color), 0.95f), Shader.TileMode.CLAMP));
        canvas2.drawPath(this.path, this.p);
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(d(1.2f));
        this.p.setColor(-855638017);
        canvas2.drawPath(this.path, this.p);
        this.p.setStyle(Paint.Style.FILL);
        text(canvas2, i == 1 ? "I" : "II", f, f2 + d(4.0f), 11.0f, -1, Paint.Align.CENTER, true);
    }

    private void drawBoard(Canvas canvas, long j) {
        String str;
        int i;
        int i2;
        Canvas canvas2 = canvas;
        RectF rectF = this.board;
        float d = d(72.0f);
        float width = (rectF.width() - d) / 2.0f;
        float height = rectF.height();
        int i3 = this.round + ((int) ((j - this.roundAt) / 1000));
        int i4 = this.timeLimit;
        if (i4 > 0) {
            i3 = Math.max(0, (i4 * 60) - i3);
        }
        int i5 = i3;
        int i6 = 1;
        int i7 = 1;
        while (i7 <= 2) {
            int i8 = i7 == i6 ? i6 : 0;
            float f = i8 != 0 ? rectF.left : rectF.right - width;
            float f2 = f + width;
            int color = color(i7);
            int i9 = i7 == i6 ? this.s1 : this.s2;
            float d2 = d(12.0f);
            this.path.reset();
            if (i8 != 0) {
                this.path.moveTo(f + d2, rectF.top);
                this.path.lineTo(f2, rectF.top);
                this.path.lineTo(f2, rectF.bottom);
                this.path.lineTo(f, rectF.bottom);
            } else {
                this.path.moveTo(f, rectF.top);
                this.path.lineTo(f2 - d2, rectF.top);
                this.path.lineTo(f2, rectF.bottom);
                this.path.lineTo(f, rectF.bottom);
            }
            this.path.close();
            float f3 = f;
            this.p.setShader(new LinearGradient(i8 != 0 ? f : f2, 0.0f, i8 != 0 ? f2 : f, 0.0f, new int[]{alpha(color, 0.36f), -233564391, -234025199}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
            canvas2.drawPath(this.path, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(d(i7 == this.myTeam ? 1.6f : 1.0f));
            this.p.setColor(i7 == this.myTeam ? alpha(GOLD, 0.9f) : alpha(color, 0.5f));
            canvas2.drawPath(this.path, this.p);
            this.p.setStyle(Paint.Style.FILL);
            float d3 = width - d(20.0f);
            int i10 = this.limit;
            float min = d3 * (i10 > 0 ? Math.min(1.0f, i9 / i10) : 0.0f);
            float d4 = rectF.bottom - d(4.0f);
            this.p.setColor(872415231);
            if (i8 != 0) {
                i2 = i9;
                i = i7;
                canvas2.drawRect((f2 - d(6.0f)) - d3, d4 - d(2.0f), f2 - d(6.0f), d4, this.p);
            } else {
                i = i7;
                i2 = i9;
                canvas.drawRect(f3 + d(6.0f), d4 - d(2.0f), d3 + f3 + d(6.0f), d4, this.p);
            }
            this.glow.setColor(color);
            this.glow.setMaskFilter(new BlurMaskFilter(d(3.0f), BlurMaskFilter.Blur.NORMAL));
            float d5 = d(6.0f);
            float f4 = i8 != 0 ? (f2 - d5) - min : f3 + d5;
            float d6 = d(6.0f);
            float f5 = i8 != 0 ? f2 - d6 : f3 + d6 + min;
            if (min > 0.0f) {
                canvas.drawRect(f4, d4 - d(2.0f), f5, d4, this.glow);
                canvas.drawRect(f4, d4 - d(2.0f), f5, d4, paintColor(color));
            }
            float f6 = height * 0.8f;
            float d7 = i8 != 0 ? f3 + d2 + (f6 / 2.0f) + d(2.0f) : ((f2 - d2) - (f6 / 2.0f)) - d(2.0f);
            int i11 = i;
            banner(canvas, i11, d7, rectF.centerY() - d(1.0f), f6);
            String fit = fit(team(i11).toUpperCase(Locale.ROOT), 13.0f, (((width - d2) - f6) - d(54.0f)) - d(16.0f), true);
            float d8 = i8 != 0 ? d7 + (f6 / 2.0f) + d(6.0f) : (d7 - (f6 / 2.0f)) - d(6.0f);
            int i12 = i5;
            Paint.Align align = i8 != 0 ? Paint.Align.LEFT : Paint.Align.RIGHT;
            float f7 = d;
            float f8 = width;
            text(canvas, fit, d8, rectF.top + d(20.0f), 13.0f, color, align, true, 0.04f);
            text(canvas, i11 == this.myTeam ? "ВАШ КЛАН" : "ПРОТИВНИК", d8, d(34.0f) + rectF.top, 8.5f, i11 == this.myTeam ? GOLD : ASH, align, true, 0.14f);
            String valueOf = String.valueOf(i2);
            float d9 = d(10.0f);
            float f9 = i8 != 0 ? f2 - d9 : f3 + d9;
            canvas2 = canvas;
            text(canvas2, valueOf, f9, d(31.0f) + rectF.top, 25.0f, -1, i8 != 0 ? Paint.Align.RIGHT : Paint.Align.LEFT, true);
            i7 = i11 + 1;
            i5 = i12;
            d = f7;
            width = f8;
            i6 = 1;
        }
        int i13 = i5;
        int i14 = i6;
        float centerX = rectF.centerX();
        float f10 = d / 2.0f;
        float d10 = (centerX - f10) + d(3.0f);
        float d11 = (f10 + centerX) - d(3.0f);
        this.path.reset();
        this.path.moveTo(d(6.0f) + d10, rectF.top - d(2.0f));
        this.path.lineTo(d11 - d(6.0f), rectF.top - d(2.0f));
        this.path.lineTo(d11, rectF.top + d(8.0f));
        this.path.lineTo(d11, rectF.bottom + d(2.0f));
        this.path.lineTo(d(10.0f) + centerX, rectF.bottom + d(10.0f));
        this.path.lineTo(centerX - d(10.0f), rectF.bottom + d(10.0f));
        this.path.lineTo(d10, rectF.bottom + d(2.0f));
        this.path.lineTo(d10, rectF.top + d(8.0f));
        this.path.close();
        this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, -182048210, -183627758, Shader.TileMode.CLAMP));
        canvas2.drawPath(this.path, this.p);
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(d(1.2f));
        this.p.setColor(alpha(GOLD, 0.85f));
        canvas2.drawPath(this.path, this.p);
        this.p.setStyle(Paint.Style.FILL);
        text(canvas2, String.format(Locale.ROOT, "%d:%02d", Integer.valueOf(i13 / 60), Integer.valueOf(i13 % 60)), centerX, rectF.top + d(23.0f), 18.0f, (((this.timeLimit <= 0 || i13 > 60) ? 0 : i14) == 0 || (j / 500) % 2 != 0) ? -1 : RED, Paint.Align.CENTER, true);
        int i15 = this.limit;
        if (i15 > 0) {
            str = "ДО " + i15;
        } else {
            str = "БОЙ";
        }
        text(canvas, str, centerX, d(39.0f) + rectF.top, 8.5f, GOLD, Paint.Align.CENTER, true, 0.16f);
    }

    private float drawPointsRow(Canvas canvas, long j) {
        if (!this.tdm || this.nPts == 0) {
            return this.board.bottom + d(14.0f);
        }
        float d = this.board.bottom + d(25.0f);
        float d2 = d(12.0f);
        float d3 = d(34.0f);
        float centerX = this.board.centerX();
        float f = centerX - (((this.nPts - 1) * d3) / 2.0f);
        for (int i = 0; i < this.nPts; i++) {
            pointBadge(canvas, f + (i * d3), d, d2, i, j, 1.0f);
        }
        String str = "";
        if ("shturm".equals(this.variant)) {
            int i2 = this.myTeam;
            if (i2 == 1) {
                str = "  ·  ВЫ ШТУРМУЕТЕ";
            } else if (i2 == 2) {
                str = "  ·  ВЫ ОБОРОНЯЕТЕ";
            }
        }
        float f2 = d + d2;
        text(canvas, variantName() + str, centerX, f2 + d(15.0f), 9.5f, alpha(GOLD, 0.9f), Paint.Align.CENTER, true, 0.16f);
        return f2 + d(20.0f);
    }

    private void pointBadge(Canvas canvas, float f, float f2, float f3, int i, long j, float f4) {
        float f5;
        float f6;
        float f7;
        int i2;
        Shader shader;
        int i3;
        int i4 = this.owner[i];
        boolean z = this.n1[i] > 0 && this.n2[i] > 0;
        boolean z2 = this.active[i];
        boolean z3 = "lihoradka".equals(this.variant) && this.active[i];
        float f8 = !z2 ? f4 * 0.38f : f4;
        int color = color(i4);
        if (z3) {
            float f9 = f8;
            float d = (f3 + d(6.0f) + (d(3.0f) * ((float) Math.abs(Math.sin(j / 220.0d))))) * 1.6f;
            i2 = color;
            f7 = f9;
            shader = null;
            i3 = 0;
            f5 = f;
            f6 = f2;
            this.p.setShader(new RadialGradient(f, f2, d, alpha(-8126678, 0.55f * f9), 8650538, Shader.TileMode.CLAMP));
            canvas.drawCircle(f5, f6, d, this.p);
            this.p.setShader(null);
        } else {
            f5 = f;
            f6 = f2;
            f7 = f8;
            i2 = color;
            shader = null;
            i3 = 0;
        }
        this.path.reset();
        for (int i5 = i3; i5 < 6; i5++) {
            double d2 = ((i5 * 3.141592653589793d) / 3.0d) + 0.5235987755982988d;
            float cos = (((float) Math.cos(d2)) * f3) + f5;
            float sin = (((float) Math.sin(d2)) * f3) + f6;
            if (i5 == 0) {
                this.path.moveTo(cos, sin);
            } else {
                this.path.lineTo(cos, sin);
            }
        }
        this.path.close();
        float f10 = f6 - f3;
        this.p.setShader(new LinearGradient(0.0f, f10, 0.0f, f6 + f3, i4 == 0 ? alpha(-12959932, f7) : alpha(i2, f7 * 0.95f), i4 == 0 ? alpha(-15394790, f7) : alpha(darker(i2), 0.95f * f7), Shader.TileMode.CLAMP));
        canvas.drawPath(this.path, this.p);
        this.p.setShader(shader);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(d(1.4f));
        this.p.setColor(alpha((z && (j / 250) % 2 == 0) ? RED : (i4 == 0 || i4 != this.myTeam) ? -570425345 : GOLD, f7));
        canvas.drawPath(this.path, this.p);
        int i6 = this.prog[i];
        if (z2 && i6 != 0 && Math.abs(i6) < 100) {
            float d3 = f3 + d(4.5f);
            this.rf.set(f5 - d3, f6 - d3, f5 + d3, d3 + f6);
            this.p.setStrokeWidth(d(2.6f));
            this.p.setColor(alpha(1711276032, f7));
            canvas.drawArc(this.rf, 0.0f, 360.0f, false, this.p);
            this.p.setColor(alpha(color(i6 > 0 ? 1 : 2), f7));
            canvas.drawArc(this.rf, -90.0f, (Math.abs(i6) * 360.0f) / 100.0f, false, this.p);
        }
        this.p.setStyle(Paint.Style.FILL);
        String[][] strArr = this.names;
        text(canvas, i < strArr.length ? strArr[i][i3] : String.valueOf((char) (i + 1040)), f, f6 + (0.38f * f3), (f3 / this.dp) * 1.05f, alpha(-1, f7), Paint.Align.CENTER, true);
        if (z3) {
            text(canvas, "×3", f + f3 + d(3.0f), f10 + d(2.0f), 9.0f, alpha(-6226084, f7), Paint.Align.LEFT, true);
        }
    }

    private void drawMarkers(Canvas canvas, int i, int i2, long j) {
        int i3;
        ArenaHud arenaHud = this;
        if (arenaHud.nPts == 0) {
            return;
        }
        float f = i;
        float f2 = f / 2.0f;
        float f3 = i2;
        float f4 = f3 / 2.0f;
        float min = Math.min(i, i2);
        int i4 = 0;
        while (i4 < arenaHud.nPts) {
            if (arenaHud.here[i4] != 1) {
                float f5 = arenaHud.sx[i4];
                if (f5 >= -0.5f) {
                    float f6 = f5 * f;
                    float f7 = arenaHud.sy[i4] * f3;
                    float d = arenaHud.d(26.0f);
                    float d2 = arenaHud.board.bottom + arenaHud.d(60.0f);
                    boolean z = !arenaHud.vis[i4] || f6 < d || f6 > f - d || f7 < d2 || f7 > f3 - d;
                    float max = Math.max(d, Math.min(f - d, f6));
                    float max2 = Math.max(d2, Math.min(f3 - d, f7));
                    float f8 = z ? 0.6f : 1.0f;
                    boolean z2 = z;
                    float hypot = (float) Math.hypot(max - f2, max2 - f4);
                    float f9 = 0.16f * min;
                    if (hypot < f9) {
                        f8 *= ((hypot * 0.75f) / f9) + 0.25f;
                    }
                    arenaHud.rf.set(max - arenaHud.d(14.0f), max2 - arenaHud.d(14.0f), arenaHud.d(14.0f) + max, arenaHud.d(30.0f) + max2);
                    if (!arenaHud.free(arenaHud.rf)) {
                        f8 *= 0.35f;
                    }
                    float f10 = f8;
                    arenaHud.pointBadge(canvas, max, max2, arenaHud.d(z2 ? 10.0f : 12.0f), i4, j, f10);
                    i3 = i4;
                    arenaHud.text(canvas, Math.round(arenaHud.dist[i3]) + " м", max, arenaHud.d(z2 ? 24.0f : 27.0f) + max2, 10.0f, alpha(BONE, f10), Paint.Align.CENTER, true);
                    i4 = i3 + 1;
                    arenaHud = this;
                }
            }
            i3 = i4;
            i4 = i3 + 1;
            arenaHud = this;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x01b4  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x01d4  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01e6  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01b6  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawCapture(android.graphics.Canvas r27, int r28, int r29, long r30) {
        /*
            Method dump skipped, instructions count: 634
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ArenaHud.drawCapture(android.graphics.Canvas, int, int, long):void");
    }

    private float drawBlowout(Canvas canvas, float f, long j) {
        float d;
        int i;
        StringBuilder sb;
        if (this.phase == 0) {
            return f;
        }
        float min = Math.min(d(400.0f), Math.max(this.board.width() * 0.92f, d(300.0f)));
        float d2 = d(30.0f);
        float f2 = min / 2.0f;
        this.rf.set(this.board.centerX() - f2, f + d(4.0f), this.board.centerX() + f2, f + d(4.0f) + d2);
        float abs = (((float) Math.abs(Math.sin(j / 260.0d))) * 0.45f) + 0.55f;
        this.p.setShader(new LinearGradient(this.rf.left, 0.0f, this.rf.right, 0.0f, new int[]{-264107258, -266074619, -264107258}, (float[]) null, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(this.rf, d(6.0f), d(6.0f), this.p);
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(d(1.3f));
        this.p.setColor(alpha(RED, abs));
        canvas.drawRoundRect(this.rf, d(6.0f), d(6.0f), this.p);
        this.p.setStyle(Paint.Style.FILL);
        Bitmap badge = badge(this.phase == 1 ? "blowout_warn" : "blowout_wave");
        float d3 = this.rf.left + d(4.0f);
        if (badge != null) {
            this.tmp.set(d3, this.rf.top - d(5.0f), d2 + d3 + d(10.0f), this.rf.bottom + d(5.0f));
            canvas.drawBitmap(badge, (Rect) null, this.tmp, this.p);
            d = this.tmp.right + d(4.0f);
        } else {
            d = d(8.0f) + d3;
        }
        float f3 = d;
        if (this.phase == 1) {
            i = this.left;
            sb = new StringBuilder("ВЫБРОС ЧЕРЕЗ ");
        } else {
            i = this.left;
            sb = new StringBuilder("ВОЛНА · ");
        }
        sb.append(i);
        sb.append(" С");
        text(canvas, sb.toString(), f3, this.rf.top + d(20.0f), 13.5f, -1, Paint.Align.LEFT, true, 0.06f);
        if (this.alive) {
            text(canvas, this.safe ? "ВЫ В УКРЫТИИ" : "НЕ В УКРЫТИИ", this.rf.right - d(12.0f), d(20.0f) + this.rf.top, 11.5f, this.safe ? -8589188 : alpha(RED, abs), Paint.Align.RIGHT, true, 0.08f);
        }
        return this.rf.bottom + d(4.0f);
    }

    private void drawWave(Canvas canvas, int i, int i2, long j) {
        float abs;
        float f;
        int i3 = this.phase;
        if (i3 == 0) {
            return;
        }
        double d = j;
        if (i3 == 2) {
            abs = ((float) Math.sin(d / 180.0d)) * 0.14f;
            f = 0.42f;
        } else {
            abs = ((float) Math.abs(Math.sin(d / 400.0d))) * 0.08f;
            f = 0.1f;
        }
        float f2 = abs + f;
        if (j - this.waveAt < 900) {
            f2 += (1.0f - ((j - r2) / 900.0f)) * 0.45f;
        }
        float f3 = i;
        float f4 = i2;
        this.p.setShader(new RadialGradient(f3 / 2.0f, f4 / 2.0f, Math.max(i, i2) * 0.75f, new int[]{0, alpha(-5238264, f2)}, new float[]{0.35f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, f3, f4, this.p);
        this.p.setShader(null);
    }

    private void drawFeed(Canvas canvas, int i, int i2, long j) {
        ArrayList<Kill> arrayList;
        float f;
        float f2;
        RectF rectF;
        float f3;
        String str;
        float f4;
        float f5;
        float f6;
        ArenaHud arenaHud = this;
        Canvas canvas2 = canvas;
        ArrayList arrayList2 = new ArrayList();
        long j2 = arenaHud.notices == 1 ? 7000L : 4500L;
        long j3 = j2 - 1000;
        for (int size = arenaHud.feed.size() - 1; size >= 0; size--) {
            if (j - arenaHud.feed.get(size).at < j2) {
                arrayList2.add(arenaHud.feed.get(size));
            }
        }
        if (arrayList2.isEmpty()) {
            return;
        }
        float d = arenaHud.d(22.0f);
        float f7 = i;
        float min = Math.min(arenaHud.d(330.0f), f7 * 0.34f);
        float size2 = arrayList2.size() * d;
        float max = Math.max(arenaHud.board.bottom + arenaHud.d(40.0f), arenaHud.d(70.0f));
        float f8 = Float.MAX_VALUE;
        int i3 = 0;
        RectF rectF2 = null;
        loop1: while (true) {
            float f9 = 10.0f;
            if (i3 >= 2) {
                arrayList = arrayList2;
                f = size2;
                f2 = f7;
                rectF = null;
                break;
            }
            float f10 = max;
            while (f10 < i2 * 0.6f) {
                float f11 = 0.0f;
                while (f11 < 0.28f * f7) {
                    float d2 = arenaHud.d(f9);
                    float f12 = i3 == 0 ? (f7 - d2) - f11 : d2 + min + f11;
                    arrayList = arrayList2;
                    f = size2;
                    f2 = f7;
                    arenaHud.rf.set(f12 - min, f10, f12, f10 + f);
                    float overlap = arenaHud.overlap(arenaHud.rf);
                    if (overlap != 0.0f) {
                        if (overlap < f8) {
                            f8 = overlap;
                            rectF2 = new RectF(arenaHud.rf);
                        }
                        f11 += arenaHud.d(10.0f);
                        arrayList2 = arrayList;
                        size2 = f;
                        f7 = f2;
                        f9 = 10.0f;
                    } else {
                        rectF = new RectF(arenaHud.rf);
                        break loop1;
                    }
                }
                f10 += arenaHud.d(14.0f);
                arrayList2 = arrayList2;
                f9 = 10.0f;
            }
            i3++;
        }
        if (rectF == null) {
            rectF = rectF2 != null ? rectF2 : new RectF((f2 - arenaHud.d(10.0f)) - min, max, f2 - arenaHud.d(10.0f), max + f);
        }
        RectF rectF3 = rectF;
        boolean z = rectF3.centerX() > f2 / 2.0f;
        float f13 = rectF3.top;
        float f14 = f13;
        for (Kill kill : arrayList) {
            long j4 = j - kill.at;
            float f15 = min;
            float min2 = j4 > j3 ? 1.0f - ((j4 - j3) / 1000.0f) : Math.min(1.0f, j4 / 160.0f);
            if (j4 < 220) {
                f3 = (1.0f - (j4 / 220.0f)) * arenaHud.d(40.0f) * (z ? 1 : -1);
            } else {
                f3 = 0.0f;
            }
            String str2 = kill.flags == 2 ? "накрыло выбросом" : kill.flags == 1 ? "погиб" : kill.weapon.isEmpty() ? "убил" : kill.weapon;
            float f16 = f15 * 0.34f;
            String fit = arenaHud.fit(kill.killer, 11.5f, f16, true);
            String fit2 = arenaHud.fit(kill.victim, 11.5f, f16, true);
            arenaHud.tp.setTypeface(SocialArt.COND);
            arenaHud.tp.setTextSize(arenaHud.d(11.5f));
            float measureText = arenaHud.tp.measureText(fit2);
            float measureText2 = kill.killer.isEmpty() ? 0.0f : arenaHud.tp.measureText(fit) + arenaHud.d(8.0f);
            arenaHud.tp.setTypeface(SocialArt.COND_REG);
            arenaHud.tp.setTextSize(arenaHud.d(10.5f));
            float measureText3 = arenaHud.tp.measureText(str2) + arenaHud.d(12.0f);
            long j5 = j3;
            float min3 = Math.min(f15, measureText2 + measureText3 + measureText + (kill.hs ? arenaHud.d(17.0f) : 0.0f) + (kill.streak >= 3 ? arenaHud.d(26.0f) : 0.0f) + arenaHud.d(18.0f));
            float f17 = (z ? rectF3.right : rectF3.left + min3) + f3;
            float f18 = f14 + d;
            arenaHud.rf.set(f17 - min3, f14 + arenaHud.d(2.0f), f17, f18 - arenaHud.d(2.0f));
            arenaHud.p.setShader(new LinearGradient(arenaHud.rf.left, 0.0f, arenaHud.rf.right, 0.0f, z ? alpha(0, min2) : alpha(-939524096, min2), z ? alpha(-939524096, min2) : alpha(0, min2), Shader.TileMode.CLAMP));
            canvas2.drawRoundRect(arenaHud.rf, arenaHud.d(4.0f), arenaHud.d(4.0f), arenaHud.p);
            arenaHud.p.setShader(null);
            if (kill.mine) {
                arenaHud.p.setColor(alpha(arenaHud.myName.equals(kill.killer) ? GOLD : RED, 0.9f * min2));
                if (z) {
                    f4 = f15;
                    str = str2;
                    f6 = 8.0f;
                    f5 = 2.5f;
                    canvas2.drawRect(arenaHud.rf.right - arenaHud.d(2.5f), arenaHud.rf.top, arenaHud.rf.right, arenaHud.rf.bottom, arenaHud.p);
                } else {
                    str = str2;
                    f4 = f15;
                    f5 = 2.5f;
                    f6 = 8.0f;
                    canvas.drawRect(arenaHud.rf.left, arenaHud.rf.top, arenaHud.d(2.5f) + arenaHud.rf.left, arenaHud.rf.bottom, arenaHud.p);
                }
            } else {
                str = str2;
                f4 = f15;
                f5 = 2.5f;
                f6 = 8.0f;
            }
            float d3 = arenaHud.rf.right - arenaHud.d(f6);
            float f19 = f14 + (0.68f * d);
            arenaHud.text(canvas, fit2, d3, f19, 11.5f, alpha(arenaHud.color(kill.vt), min2), Paint.Align.RIGHT, true);
            float d4 = d3 - (measureText + arenaHud.d(6.0f));
            if (kill.hs) {
                Bitmap badge = arenaHud.badge("headshot");
                if (badge != null) {
                    arenaHud.tmp.set(d4 - arenaHud.d(16.0f), f14 + arenaHud.d(f5), d4, f18 - arenaHud.d(f5));
                    arenaHud.p.setAlpha(Math.round(255.0f * min2));
                    canvas.drawBitmap(badge, (Rect) null, arenaHud.tmp, arenaHud.p);
                    arenaHud.p.setAlpha(255);
                }
                d4 -= arenaHud.d(18.0f);
            }
            arenaHud.text(canvas, str, d4, f19, 10.5f, alpha(kill.flags == 2 ? -28800 : -3551792, min2), Paint.Align.RIGHT, false);
            float d5 = d4 - (measureText3 - arenaHud.d(4.0f));
            if (kill.streak >= 3) {
                arenaHud.text(canvas, "×" + kill.streak, d5, f19, 11.0f, alpha(GOLD, min2), Paint.Align.RIGHT, true);
                d5 -= arenaHud.d(26.0f);
            }
            if (!kill.killer.isEmpty()) {
                arenaHud.text(canvas, fit, d5, f19, 11.5f, alpha(arenaHud.color(kill.kt), min2), Paint.Align.RIGHT, true);
            }
            arenaHud = this;
            canvas2 = canvas;
            j3 = j5;
            f14 = f18;
            min = f4;
        }
    }

    private void drawDeath(Canvas canvas, int i, int i2, long j) {
        String str;
        String str2;
        if (this.alive) {
            return;
        }
        long j2 = this.deadAt;
        if (j2 == 0) {
            return;
        }
        long j3 = j - j2;
        if (j3 > 9000) {
            return;
        }
        float min = Math.min(1.0f, j3 / 300.0f);
        float f = i2 * 0.56f;
        String str3 = this.killedBy;
        if (str3 == null) {
            str = "ВЫ ПОГИБЛИ";
        } else if ("выброс".equals(str3)) {
            str = "НАКРЫЛО ВЫБРОСОМ";
        } else {
            str = "ВАС УБИЛ " + this.killedBy.toUpperCase(Locale.ROOT);
        }
        String str4 = this.killedBy;
        int color = (str4 == null || "выброс".equals(str4)) ? RED : color(this.killedByTeam);
        float f2 = i;
        String fit = fit(str, 20.0f, 0.6f * f2, true);
        float f3 = f2 / 2.0f;
        text(canvas, fit, f3, f, 20.0f, alpha(color, min), Paint.Align.CENTER, true, 0.06f);
        String str5 = this.killedWith;
        if (str5 != null && !str5.isEmpty()) {
            text(canvas, this.killedWith, f3, f + d(18.0f), 12.0f, alpha(BONE, min), Paint.Align.CENTER, false);
        }
        int max = Math.max(0, 5 - ((int) (j3 / 1000)));
        if (max > 0) {
            str2 = "ОБРАТНО В БОЙ ЧЕРЕЗ " + max;
        } else {
            str2 = "ВОЗВРАЩЕНИЕ В БОЙ…";
        }
        text(canvas, str2, f3, f + d(38.0f), 11.0f, alpha(GOLD, min), Paint.Align.CENTER, true, 0.14f);
    }

    private void drawAnns(Canvas canvas, int i, int i2, float f, long j) {
        if (this.anns.isEmpty()) {
            return;
        }
        Ann ann = this.anns.get(0);
        if (ann.at == 0) {
            ann.at = j;
        }
        long j2 = j - ann.at;
        if (j2 > ann.dur) {
            this.anns.remove(0);
            return;
        }
        float min = Math.min(1.0f, j2 / 220.0f);
        float min2 = Math.min(min, j2 > ann.dur - 320 ? (ann.dur - j2) / 320.0f : 1.0f);
        float f2 = 1.0f - min;
        float f3 = 1.0f - (f2 * f2);
        float d = d(ann.major ? 92.0f : 58.0f);
        float d2 = d(46.0f) + d;
        float f4 = i;
        float f5 = f4 / 2.0f;
        float d3 = f + d(8.0f);
        float d4 = (i2 * 0.5f) - d(34.0f);
        float f6 = d3;
        while (true) {
            float f7 = f6 + d2;
            if (f7 > d4) {
                break;
            }
            this.rf.set(f5 - d(150.0f), f6, d(150.0f) + f5, f7);
            if (free(this.rf)) {
                d3 = f6;
                break;
            }
            f6 += d(10.0f);
        }
        if (d2 + d3 > d4) {
            d *= Math.min(1.0f, Math.max(0.5f, ((d4 - d3) - d(46.0f)) / d));
            float d5 = d(46.0f) + d;
            if (d3 + d5 > d4) {
                d3 = Math.max(d(4.0f), d4 - d5);
            }
        }
        float f8 = d3 + (d / 2.0f);
        float f9 = d * 0.9f;
        this.p.setShader(new RadialGradient(f5, f8, f9, alpha(ann.color, 0.45f * min2), 0, Shader.TileMode.CLAMP));
        canvas.drawCircle(f5, f8, f9, this.p);
        this.p.setShader(null);
        Bitmap badge = badge(ann.badge);
        if (badge != null) {
            float f10 = ((1.35f - (f3 * 0.35f)) * d) / 2.0f;
            this.tmp.set(f5 - f10, f8 - f10, f5 + f10, f8 + f10);
            this.p.setAlpha(Math.round(255.0f * min2));
            canvas.drawBitmap(badge, (Rect) null, this.tmp, this.p);
            this.p.setAlpha(255);
        }
        float d6 = d3 + d + d(18.0f);
        float f11 = f4 * 0.7f;
        text(canvas, fit(ann.big, ann.major ? 24.0f : 17.0f, f11, true), f5, d6, ann.major ? 24.0f : 17.0f, alpha(ann.color, min2), Paint.Align.CENTER, true, 0.08f);
        if (ann.small == null || ann.small.isEmpty()) {
            return;
        }
        text(canvas, fit(ann.small, 12.0f, f11, false), f5, d6 + d(17.0f), 12.0f, alpha(BONE, min2), Paint.Align.CENTER, false);
    }
}
