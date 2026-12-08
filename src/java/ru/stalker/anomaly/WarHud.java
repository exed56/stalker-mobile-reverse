package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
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
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import ru.stalker.anomaly.SocialViews;
import ru.stalker.anomaly.WarHud;

/* loaded from: classes.dex */
final class WarHud extends View {
    static final int AMBER = -749248;
    static final int ASH = -7433061;
    static final int BONE = -1185572;
    static final int EMBER = -38356;
    static final int FOE = -44729;
    static final int FRIEND = -11544948;
    static final int GLASS = -653652461;
    static final int GLASS2 = -267249632;
    static final int HEART = -12589358;
    static final int IC_BOLT = 8;
    static final int IC_CROWN = 7;
    static final int IC_FIST = 5;
    static final int IC_HEART = 2;
    static final int IC_PDA = 3;
    static final int IC_RING = 1;
    static final int IC_SCYTHE = 6;
    static final int IC_SKULL = 4;
    static final int LINE = 1090519039;
    private final int accent;
    private boolean alive;
    private final int[] aliveN;
    private final Map<String, Bitmap> art;
    private final List<Banner> banners;
    private final RectF bar;
    private final float[][] base;
    private final List<RectF> busy;
    private final int[] clanColor;
    private final String[] clanName;
    private final int[] colorIdx;
    private long deadAt;
    private final float dp;
    private float edge;
    private int elapsed;
    private final int[] emblem;
    private long endAt;
    private final RectF endClose;
    private boolean endHidden;
    private boolean ended;
    private final Engine engine;
    private final List<Feed> feed;
    private final RectF feedArea;
    private float hDist;
    private boolean hMine;
    private String hName;
    private int hNext;
    private int hReturn;
    private int hState;
    private int hTeam;
    private boolean hVis;
    private boolean have;
    private final boolean[] haveBase;
    private boolean haveRing;
    private float hx;
    private float hy;
    private boolean inProgress;
    private String killedBy;
    private boolean killedByRing;
    private int killedByTeam;
    private boolean killedHs;
    private String killedWith;
    private int kit;
    private final RectF[] kitRect;
    private boolean kitShown;
    private final String mode;
    private String myName;
    private int myTeam;
    private int myTeamRow;
    private int nRad;
    private int nTags;
    private int outLeftMs;
    private boolean outside;
    private final Paint p;
    private final Path path;
    private final Path path2;
    private int phase;
    private int phaseLeft;
    private final SharedPreferences prefs;
    private final String[] radKind;
    private final float[] radX;
    private final float[] radY;
    private final RectF radar;
    private float rcNext;
    private float rcR;
    private float rcX;
    private float rcY;
    private final RectF rf;
    private float ringNext;
    private final Map<String, Long> ringOut;
    private float ringR;
    private int round;
    private long roundBannerAt;
    private final List<Row> rows;
    private final List<Row> rowsNext;
    private boolean running;
    private final int[] score;
    private boolean showBoard;
    private final Paint sp;
    private int stage;
    private int stageLeft;
    private boolean sudden;
    private final float[] tagD;
    private final int[] tagLeft;
    private final int[] tagTeam;
    private final boolean[] tagVis;
    private final float[] tagX;
    private final float[] tagY;
    private int target;
    private final Runnable tick;
    private final RectF tmp;
    private final int[] totalN;
    private final Paint tp;
    private final float[] wall;
    private int wallN;
    private final boolean[] wallVis;
    private boolean wasAlive;
    private int wasPhase;
    private int winner;
    static final String[] KIT_NAME = {"Штурм", "Снайпер", "Ближний бой", "Тяжёлый", "Разведчик"};
    static final String[] KIT_ABOUT = {"Автомат, средняя броня, две аптечки", "Снайперская винтовка, пистолет, лёгкая броня", "Дробовик, пистолет, две гранаты", "Автомат, тяжёлая броня", "Пистолет-пулемёт, три аптечки, две гранаты"};

    interface Engine {
        boolean inWorld();

        void kit(int i);

        List<RectF> occupied();

        String poll();
    }

    static String modeOf(String str) {
        if (str == null) {
            return null;
        }
        Matcher matcher = Pattern.compile("-arena_mode:(koltso|serdce|trofei)").matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        return null;
    }

    static String modeName(String str) {
        return "koltso".equals(str) ? "Кольцо" : "serdce".equals(str) ? "Сердце Зоны" : "trofei".equals(str) ? "Трофеи" : "Онлайн-бой";
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Row {
        int a;
        boolean alive;
        int b;
        int d;
        int k;
        boolean me;
        String name;
        int team;

        private Row() {
        }
    }

    private static final class Feed {
        long at;
        boolean hs;
        int lc;
        String left;
        int mc;
        String mid;
        boolean mine;
        int rc;
        String right;

        private Feed() {
        }
    }

    private static final class Banner {
        long at;
        String badge;
        String big;
        int color;
        long dur;
        int icon;
        boolean major;
        String small;

        private Banner() {
        }
    }

    WarHud(Context context, String str, String str2, String str3, int i, int i2, int i3, int i4, Engine engine) {
        super(context);
        this.p = new Paint(3);
        Paint paint = new Paint(1);
        this.tp = paint;
        this.sp = new Paint(1);
        this.rf = new RectF();
        this.tmp = new RectF();
        this.path = new Path();
        this.path2 = new Path();
        String[] strArr = new String[3];
        this.clanName = strArr;
        int[] iArr = new int[3];
        this.clanColor = iArr;
        int[] iArr2 = {-1, -1, -1};
        this.emblem = iArr2;
        int[] iArr3 = {-1, -1, -1};
        this.colorIdx = iArr3;
        this.alive = true;
        this.wasAlive = true;
        this.wasPhase = -1;
        this.score = new int[3];
        this.myName = "";
        this.aliveN = new int[3];
        this.totalN = new int[3];
        this.wall = new float[192];
        this.wallVis = new boolean[48];
        this.hName = "";
        this.base = (float[][]) Array.newInstance((Class<?>) Float.TYPE, 3, 4);
        this.haveBase = new boolean[3];
        this.tagTeam = new int[16];
        this.tagLeft = new int[16];
        this.tagX = new float[16];
        this.tagY = new float[16];
        this.tagD = new float[16];
        this.tagVis = new boolean[16];
        this.radKind = new String[64];
        this.radX = new float[64];
        this.radY = new float[64];
        this.rows = new ArrayList();
        this.rowsNext = new ArrayList();
        this.feed = new ArrayList();
        this.banners = new ArrayList();
        this.ringOut = new HashMap();
        this.busy = new ArrayList();
        this.bar = new RectF();
        this.radar = new RectF();
        this.feedArea = new RectF();
        this.endClose = new RectF();
        this.kitRect = new RectF[]{new RectF(), new RectF(), new RectF(), new RectF(), new RectF()};
        this.tick = new Runnable() { // from class: ru.stalker.anomaly.WarHud.1
            @Override // java.lang.Runnable
            public void run() {
                String str4;
                if (WarHud.this.running) {
                    try {
                        str4 = WarHud.this.engine.poll();
                    } catch (Throwable unused) {
                        str4 = "";
                    }
                    WarHud.this.parse(str4);
                    boolean z = WarHud.this.have && WarHud.this.engine.inWorld();
                    WarHud.this.setVisibility(z ? 0 : 4);
                    if (z) {
                        WarHud.this.invalidate();
                    }
                    WarHud.this.postDelayed(this, 33L);
                }
            }
        };
        this.art = new HashMap();
        this.engine = engine;
        this.mode = str;
        this.accent = "koltso".equals(str) ? EMBER : "serdce".equals(str) ? HEART : AMBER;
        this.dp = context.getResources().getDisplayMetrics().density;
        strArr[1] = (str2 == null || str2.isEmpty()) ? "Синие" : str2;
        strArr[2] = (str3 == null || str3.isEmpty()) ? "Красные" : str3;
        iArr[1] = i2 >= 0 ? SocialArt.clanColor(i2) : -1;
        iArr[2] = i4 >= 0 ? SocialArt.clanColor(i4) : -1;
        iArr2[1] = i2 >= 0 ? i : -1;
        iArr2[2] = i4 >= 0 ? i3 : -1;
        iArr3[1] = i2;
        iArr3[2] = i4;
        paint.setTypeface(SocialArt.COND);
        SharedPreferences sharedPreferences = context.getSharedPreferences("war_hud", 0);
        this.prefs = sharedPreferences;
        this.kit = Math.max(0, Math.min(4, sharedPreferences.getInt("kit", 0)));
        setWillNotDraw(false);
        setFocusable(false);
    }

    void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        try {
            this.engine.kit(this.kit);
        } catch (Throwable unused) {
        }
        post(this.tick);
    }

    void stop() {
        this.running = false;
        removeCallbacks(this.tick);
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
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v21 */
    /* JADX WARN: Type inference failed for: r5v25 */
    /* JADX WARN: Type inference failed for: r5v26 */
    /* JADX WARN: Type inference failed for: r5v29 */
    /* JADX WARN: Type inference failed for: r5v30 */
    /* JADX WARN: Type inference failed for: r5v44 */
    /* JADX WARN: Type inference failed for: r5v45 */
    /* JADX WARN: Type inference failed for: r5v8 */
    public void parse(String str) {
        int i;
        int i2;
        long j;
        if (str == null || str.isEmpty()) {
            return;
        }
        boolean[] zArr = this.haveBase;
        int i3 = 2;
        char c = 0;
        zArr[2] = false;
        boolean z = 1;
        zArr[1] = false;
        this.wallN = 0;
        this.rowsNext.clear();
        String[] split = str.split("\n");
        int length = split.length;
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        while (i4 < length) {
            String[] split2 = split[i4].split("\\|", -1);
            if (split2.length != 0) {
                String str2 = split2[c];
                str2.hashCode();
                switch (str2.hashCode()) {
                    case 65:
                        if (str2.equals("A")) {
                            i = 0;
                            break;
                        }
                        i = -1;
                        break;
                    case 66:
                        if (str2.equals("B")) {
                            i = z ? 1 : 0;
                            break;
                        }
                        i = -1;
                        break;
                    case 67:
                        if (str2.equals("C")) {
                            i = i3;
                            break;
                        }
                        i = -1;
                        break;
                    case 69:
                        if (str2.equals("E")) {
                            i = 3;
                            break;
                        }
                        i = -1;
                        break;
                    case 72:
                        if (str2.equals("H")) {
                            i = 4;
                            break;
                        }
                        i = -1;
                        break;
                    case 75:
                        if (str2.equals("K")) {
                            i = IC_FIST;
                            break;
                        }
                        i = -1;
                        break;
                    case 82:
                        if (str2.equals("R")) {
                            i = IC_SCYTHE;
                            break;
                        }
                        i = -1;
                        break;
                    case 83:
                        if (str2.equals("S")) {
                            i = IC_CROWN;
                            break;
                        }
                        i = -1;
                        break;
                    case 84:
                        if (str2.equals("T")) {
                            i = IC_BOLT;
                            break;
                        }
                        i = -1;
                        break;
                    case 87:
                        if (str2.equals("W")) {
                            i = 9;
                            break;
                        }
                        i = -1;
                        break;
                    case 2609:
                        if (str2.equals("RC")) {
                            i = 10;
                            break;
                        }
                        i = -1;
                        break;
                    default:
                        i = -1;
                        break;
                }
                switch (i) {
                    case 0:
                        i2 = i3;
                        z = 1;
                        z = 1;
                        this.have = "1".equals(split2.length > 1 ? split2[1] : "");
                        if (split2.length > 14) {
                            this.myName = split2[14];
                            break;
                        } else {
                            break;
                        }
                    case 1:
                        int i7 = i(split2, z ? 1 : 0);
                        i2 = 2;
                        if (i7 != z && i7 != 2) {
                            break;
                        } else {
                            this.haveBase[i7] = z;
                            this.base[i7][0] = f(split2, 2);
                            this.base[i7][z ? 1 : 0] = f(split2, 3);
                            this.base[i7][2] = i(split2, 4);
                            this.base[i7][3] = f(split2, IC_FIST);
                            z = 1;
                            break;
                        }
                    case 2:
                        String[] split3 = split2.length > z ? split2[z ? 1 : 0].split(";") : new String[0];
                        this.wallN = Math.min(48, split3.length);
                        for (int i8 = 0; i8 < this.wallN; i8++) {
                            String[] split4 = split3[i8].split(",");
                            boolean[] zArr2 = this.wallVis;
                            boolean z5 = split4.length == 4;
                            zArr2[i8] = z5;
                            if (z5) {
                                for (int i9 = 0; i9 < 4; i9++) {
                                    try {
                                        this.wall[(i8 * 4) + i9] = Float.parseFloat(split4[i9]);
                                    } catch (NumberFormatException unused) {
                                        this.wallVis[i8] = false;
                                    }
                                }
                            }
                        }
                        z = 1;
                        i2 = 2;
                        break;
                    case 3:
                        event(split2);
                        z = z;
                        i2 = 2;
                        break;
                    case 4:
                        this.hState = i(split2, z ? 1 : 0);
                        this.hTeam = i(split2, 2);
                        this.hName = split2.length > 3 ? split2[3] : "";
                        this.hReturn = i(split2, 4);
                        this.hNext = i(split2, IC_FIST);
                        z = 1;
                        this.hMine = i(split2, IC_SCYTHE) == 1;
                        this.hx = f(split2, IC_CROWN);
                        this.hy = f(split2, IC_BOLT);
                        this.hVis = i(split2, 9) == 1;
                        this.hDist = f(split2, 10);
                        i2 = 2;
                        break;
                    case IC_FIST /* 5 */:
                        this.round = i(split2, z ? 1 : 0);
                        this.aliveN[z ? 1 : 0] = i(split2, 2);
                        this.aliveN[2] = i(split2, 3);
                        this.totalN[z ? 1 : 0] = i(split2, 4);
                        this.totalN[2] = i(split2, IC_FIST);
                        this.stage = i(split2, IC_SCYTHE);
                        this.stageLeft = i(split2, IC_CROWN);
                        this.edge = f(split2, IC_BOLT);
                        this.outside = i(split2, 9) == z;
                        this.outLeftMs = i(split2, 10);
                        this.ringR = f(split2, 11);
                        this.ringNext = f(split2, 12);
                        z = 1;
                        i2 = 2;
                        break;
                    case IC_SCYTHE /* 6 */:
                        if (i6 < 64 && split2.length > 3) {
                            this.radKind[i6] = split2[1];
                            this.radX[i6] = f(split2, 2);
                            this.radY[i6] = f(split2, 3);
                            i6++;
                        }
                        z = 1;
                        z4 = true;
                        i2 = 2;
                        break;
                    case IC_CROWN /* 7 */:
                        Row row = new Row();
                        row.name = split2.length > 1 ? split2[1] : "";
                        row.team = i(split2, 2);
                        row.k = i(split2, 3);
                        row.d = i(split2, 4);
                        row.a = i(split2, IC_FIST);
                        row.b = i(split2, IC_SCYTHE);
                        row.alive = i(split2, IC_CROWN) == 1;
                        row.me = i(split2, IC_BOLT) == 1;
                        if (row.me && ((row.team == 1 || row.team == 2) && this.phase != 4)) {
                            this.myTeamRow = row.team;
                        }
                        this.rowsNext.add(row);
                        z = 1;
                        z3 = true;
                        i2 = 2;
                        break;
                    case IC_BOLT /* 8 */:
                        if (i5 < 16) {
                            this.tagTeam[i5] = i(split2, 1);
                            this.tagLeft[i5] = i(split2, 2);
                            this.tagX[i5] = f(split2, 3);
                            this.tagY[i5] = f(split2, 4);
                            this.tagVis[i5] = i(split2, IC_FIST) == 1;
                            this.tagD[i5] = f(split2, IC_SCYTHE);
                            i5++;
                        }
                        z = 1;
                        i2 = 2;
                        break;
                    case 9:
                        this.phase = i(split2, i3);
                        this.phaseLeft = i(split2, 3);
                        this.elapsed = i(split2, 4);
                        this.score[z ? 1 : 0] = i(split2, IC_FIST);
                        this.score[i3] = i(split2, IC_SCYTHE);
                        this.target = i(split2, IC_CROWN);
                        int i10 = i(split2, IC_BOLT);
                        if ((i10 == z || i10 == i3) && (this.phase != 4 || this.myTeam == 0)) {
                            this.myTeam = i10;
                        }
                        this.alive = i(split2, 9) == z ? z ? 1 : 0 : false;
                        this.inProgress = i(split2, 11) == z ? z ? 1 : 0 : false;
                        long uptimeMillis = SystemClock.uptimeMillis();
                        boolean z6 = this.wasAlive;
                        if (z6 && !this.alive) {
                            this.deadAt = uptimeMillis;
                        }
                        boolean z7 = this.alive;
                        if (z7 && !z6) {
                            this.killedBy = null;
                            this.killedByRing = false;
                        }
                        this.wasAlive = z7;
                        int i11 = this.phase;
                        if (i11 != 4 || this.wasPhase == 4) {
                            j = 0;
                        } else {
                            j = 0;
                            if (this.endAt == 0) {
                                this.endAt = uptimeMillis;
                            }
                        }
                        if (i11 != 4 && this.wasPhase == 4) {
                            this.endAt = j;
                            this.ended = false;
                            this.endHidden = false;
                            this.sudden = false;
                        }
                        this.wasPhase = i11;
                        z = 1;
                        i2 = 2;
                        break;
                    case 10:
                        this.rcX = f(split2, z ? 1 : 0);
                        this.rcY = f(split2, i3);
                        this.rcR = f(split2, 3);
                        this.rcNext = f(split2, 4);
                        i2 = i3;
                        z2 = z ? 1 : 0;
                        break;
                }
                i4++;
                i3 = i2;
                c = 0;
                z = z;
            }
            i2 = i3;
            i4++;
            i3 = i2;
            c = 0;
            z = z;
        }
        this.nTags = i5;
        this.nRad = i6;
        this.haveRing = z2;
        if (z3 && (this.phase != 4 || this.rows.isEmpty())) {
            this.rows.clear();
            this.rows.addAll(this.rowsNext);
        }
        if (z4) {
            return;
        }
        this.nRad = 0;
    }

    private int teamColor(int i) {
        if (i != 1 && i != 2) {
            return ASH;
        }
        int i2 = this.myTeam;
        return i != i2 ? (i2 == 0 && i == 1) ? FRIEND : FOE : FRIEND;
    }

    private String teamName(int i) {
        return (i == 1 || i == 2) ? this.clanName[i] : "";
    }

    private boolean mine(int i) {
        return i == this.myTeam;
    }

    private void banner(String str, String str2, int i, int i2, boolean z, long j) {
        banner(str, str2, i, i2, z, j, null);
    }

    private Bitmap art(String str) {
        Bitmap bitmap = null;
        if (str == null) {
            return null;
        }
        if (this.art.containsKey(str)) {
            return this.art.get(str);
        }
        try {
            bitmap = SocialArt.res(getContext(), "wb_" + str);
        } catch (Throwable unused) {
        }
        this.art.put(str, bitmap);
        return bitmap;
    }

    private void banner(String str, String str2, int i, int i2, boolean z, long j, String str3) {
        Banner banner = new Banner();
        banner.badge = str3;
        banner.big = str;
        banner.small = str2;
        banner.color = i;
        banner.icon = i2;
        banner.major = z;
        banner.at = SystemClock.uptimeMillis();
        banner.dur = j;
        if (z) {
            this.banners.clear();
        }
        if (this.banners.size() >= 3) {
            this.banners.remove(0);
        }
        this.banners.add(banner);
    }

    private void feedLine(String str, int i, String str2, int i2, String str3, int i3, boolean z, boolean z2) {
        Feed feed = new Feed();
        feed.left = str;
        feed.lc = i;
        feed.mid = str2;
        feed.mc = i2;
        feed.right = str3;
        feed.rc = i3;
        feed.hs = z;
        feed.mine = z2;
        feed.at = SystemClock.uptimeMillis();
        this.feed.add(0, feed);
        while (this.feed.size() > IC_SCYTHE) {
            this.feed.remove(r3.size() - 1);
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private void event(String[] strArr) {
        String str;
        String str2;
        boolean z;
        String str3;
        String str4;
        str = "";
        String str5 = strArr.length > 1 ? strArr[1] : "";
        long uptimeMillis = SystemClock.uptimeMillis();
        str5.hashCode();
        char c = 65535;
        switch (str5.hashCode()) {
            case -1887294655:
                if (str5.equals("whreturn")) {
                    c = 0;
                    break;
                }
                break;
            case -790668807:
                if (str5.equals("wfight")) {
                    c = 1;
                    break;
                }
                break;
            case -788962573:
                if (str5.equals("whdown")) {
                    c = 2;
                    break;
                }
                break;
            case -788959936:
                if (str5.equals("whdrop")) {
                    c = 3;
                    break;
                }
                break;
            case -788499752:
                if (str5.equals("whtake")) {
                    c = 4;
                    break;
                }
                break;
            case -779394185:
                if (str5.equals("wround")) {
                    c = IC_FIST;
                    break;
                }
                break;
            case -778341145:
                if (str5.equals("wstage")) {
                    c = IC_SCYTHE;
                    break;
                }
                break;
            case -338845435:
                if (str5.equals("wroundwin")) {
                    c = IC_CROWN;
                    break;
                }
                break;
            case 96737:
                if (str5.equals("ann")) {
                    c = '\b';
                    break;
                }
                break;
            case 3291998:
                if (str5.equals("kill")) {
                    c = '\t';
                    break;
                }
                break;
            case 3645700:
                if (str5.equals("wend")) {
                    c = '\n';
                    break;
                }
                break;
            case 3655543:
                if (str5.equals("wout")) {
                    c = 11;
                    break;
                }
                break;
            case 112978691:
                if (str5.equals("wdeny")) {
                    c = '\f';
                    break;
                }
                break;
            case 1176382052:
                if (str5.equals("wclutch")) {
                    c = '\r';
                    break;
                }
                break;
            case 1325825866:
                if (str5.equals("whspawn")) {
                    c = 14;
                    break;
                }
                break;
            case 1598755078:
                if (str5.equals("wreaper")) {
                    c = 15;
                    break;
                }
                break;
            case 1642238402:
                if (str5.equals("wsudden")) {
                    c = 16;
                    break;
                }
                break;
            case 1668436327:
                if (str5.equals("wtrophy")) {
                    c = 17;
                    break;
                }
                break;
            case 2075516212:
                if (str5.equals("whdeliver")) {
                    c = 18;
                    break;
                }
                break;
        }
        switch (c) {
            case 0:
                banner("СЕРДЦЕ ВЕРНУЛОСЬ", "Снова в центре арены", HEART, 2, false, 2400L, "heart_return");
                break;
            case 1:
                banner("В БОЙ!", "Кольцо сожмётся через 30 секунд", this.accent, 1, true, 2200L);
                break;
            case 2:
                feedLine(strArr.length > 2 ? strArr[2] : "", teamColor(i(strArr, 3)), "сбил несущего", HEART, strArr.length > 4 ? strArr[4] : "", teamColor(3 - i(strArr, 3)), false, false);
                break;
            case 3:
                banner("СЕРДЦЕ ПОТЕРЯНО", "Поднимите его, пока оно не вернулось в центр", HEART, 2, false, 2600L, "heart_drop");
                break;
            case 4:
                int i = i(strArr, 3);
                str = strArr.length > 2 ? strArr[2] : "";
                if (str.equals(this.myName)) {
                    str2 = "СЕРДЦЕ У ВАС";
                } else {
                    str2 = str + " ВЗЯЛ СЕРДЦЕ";
                }
                banner(str2, mine(i) ? "Прикройте — несите к своей базе" : "Перехватите несущего!", teamColor(i), 2, false, 2800L, "heart_take");
                break;
            case IC_FIST /* 5 */:
                this.round = i(strArr, 2);
                this.roundBannerAt = uptimeMillis;
                banner("РАУНД " + i(strArr, 2), "Подготовка · выберите снаряжение", this.accent, 1, true, 3800L, "ring_stage");
                break;
            case IC_SCYTHE /* 6 */:
                banner("КОЛЬЦО СЖИМАЕТСЯ", "Стадия " + i(strArr, 2) + " из 3 — уходите к центру", EMBER, 1, false, 3200L, "ring_stage");
                break;
            case IC_CROWN /* 7 */:
                int i2 = i(strArr, 2);
                int i3 = i(strArr, 3);
                if (i3 != 0) {
                    str = i3 == 1 ? "Кольцо закрылось — больше выживших" : "Поровну выживших";
                } else if (i2 != 0) {
                    str = "Противник выбит полностью";
                }
                String str6 = str;
                if (i2 == 0) {
                    banner("НИЧЬЯ В РАУНДЕ", str6, BONE, 1, true, 4200L, "round_draw");
                    break;
                } else {
                    banner(mine(i2) ? "РАУНД ЗА НАМИ" : "РАУНД ЗА ВРАГОМ", teamName(i2) + " · " + str6, teamColor(i2), IC_CROWN, true, 4200L, mine(i2) ? "round_win" : "round_lose");
                    break;
                }
            case IC_BOLT /* 8 */:
                String str7 = strArr.length > 2 ? strArr[2] : "";
                String str8 = strArr.length > 3 ? strArr[3] : "";
                int i4 = i(strArr, 4);
                if (!"first".equals(str7)) {
                    if (str7.startsWith("streak")) {
                        banner("СЕРИЯ " + str7.substring(IC_SCYTHE), str8 + " не остановить", teamColor(i4), IC_BOLT, false, 2600L);
                        break;
                    }
                } else {
                    banner("ПЕРВАЯ КРОВЬ", str8, teamColor(i4), 4, false, 2600L);
                    break;
                }
                break;
            case '\t':
                String str9 = strArr.length > 2 ? strArr[2] : "";
                String str10 = strArr.length > 4 ? strArr[4] : "";
                str = strArr.length > IC_SCYTHE ? strArr[IC_SCYTHE] : "";
                int i5 = i(strArr, 3);
                int i6 = i(strArr, IC_FIST);
                boolean z2 = i(strArr, IC_CROWN) == 1;
                Long l = this.ringOut.get(str10);
                boolean z3 = str9.isEmpty() && l != null && uptimeMillis - l.longValue() < 2500;
                if (str9.isEmpty()) {
                    feedLine("", 0, z3 ? "кольцо" : "погиб", z3 ? EMBER : ASH, str10, teamColor(i6), false, str10.equals(this.myName));
                    z = z2;
                    str3 = str;
                    str4 = str9;
                } else {
                    int teamColor = teamColor(i5);
                    int teamColor2 = teamColor(i6);
                    z = z2;
                    str3 = str;
                    str4 = str9;
                    feedLine(str4, teamColor, str3, ASH, str10, teamColor2, z, str9.equals(this.myName) || str10.equals(this.myName));
                }
                if (str10.equals(this.myName)) {
                    this.killedBy = str4.isEmpty() ? null : str4;
                    this.killedWith = str3;
                    this.killedByTeam = i5;
                    this.killedHs = z;
                    this.killedByRing = z3;
                    break;
                }
                break;
            case '\n':
                this.winner = i(strArr, 2);
                this.ended = true;
                if (this.endAt == 0) {
                    this.endAt = uptimeMillis;
                    break;
                }
                break;
            case 11:
                this.ringOut.put(strArr.length > 2 ? strArr[2] : "", Long.valueOf(uptimeMillis));
                break;
            case '\f':
                int i7 = i(strArr, 3);
                String str11 = strArr.length > 2 ? strArr[2] : "";
                int teamColor3 = teamColor(i7);
                String str12 = str11;
                feedLine(str12, teamColor3, "спас КПК", FRIEND, strArr.length > 4 ? strArr[4] : "", teamColor(i7), false, str11.equals(this.myName));
                if (str12.equals(this.myName)) {
                    banner("КПК СПАСЁН", "Враг не получит очко", FRIEND, 3, false, 1500L, "deny");
                    break;
                }
                break;
            case '\r':
                str = strArr.length > 2 ? strArr[2] : "";
                banner("КАМЕНЬ", str + " — один против " + i(strArr, 4), teamColor(i(strArr, 3)), IC_FIST, true, 3800L, "clutch");
                break;
            case 14:
                banner("СЕРДЦЕ ЗОНЫ ПРОБУДИЛОСЬ", "Оно в центре арены — возьмите его первыми", HEART, 2, true, 3400L, "heart_spawn");
                break;
            case 15:
                banner("ЖНЕЦ", (strArr.length > 2 ? strArr[2] : "") + " — пять трофеев подряд", AMBER, IC_SCYTHE, true, 3400L, "reaper");
                break;
            case 16:
                this.sudden = true;
                banner("ЗОЛОТОЕ ОЧКО", "Время вышло при равном счёте — следующее очко решает бой", -23462, IC_CROWN, true, 4500L);
                break;
            case 17:
                int i8 = i(strArr, 3);
                String str13 = strArr.length > 2 ? strArr[2] : "";
                int teamColor4 = teamColor(i8);
                String str14 = str13;
                feedLine(str14, teamColor4, "забрал КПК", AMBER, strArr.length > 4 ? strArr[4] : "", teamColor(3 - i8), false, str13.equals(this.myName));
                if (str14.equals(this.myName)) {
                    banner("+1 ТРОФЕЙ", "КПК " + (strArr.length > 4 ? strArr[4] : ""), AMBER, 3, false, 1500L, "trophy");
                    break;
                }
                break;
            case 18:
                int i9 = i(strArr, 3);
                String str15 = mine(i9) ? "ДОСТАВЛЕНО!" : "ВРАГ ДОСТАВИЛ СЕРДЦЕ";
                str = strArr.length > 2 ? strArr[2] : "";
                banner(str15, str + " · +1 " + teamName(i9), teamColor(i9), 2, true, 3600L, "heart_deliver");
                break;
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() != 0) {
            return isShowingModal();
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (endVisible()) {
            if (this.endClose.contains(x, y)) {
                this.endHidden = true;
            }
            return true;
        }
        if (this.showBoard) {
            this.showBoard = false;
            invalidate();
            return true;
        }
        if (this.kitShown) {
            for (int i = 0; i < IC_FIST; i++) {
                if (this.kitRect[i].contains(x, y)) {
                    this.kit = i;
                    this.prefs.edit().putInt("kit", i).apply();
                    try {
                        this.engine.kit(i);
                    } catch (Throwable unused) {
                    }
                    invalidate();
                    return true;
                }
            }
        }
        if (!this.bar.contains(x, y)) {
            return false;
        }
        this.showBoard = true;
        invalidate();
        return true;
    }

    private boolean isShowingModal() {
        return endVisible() || this.showBoard;
    }

    private boolean endVisible() {
        return (this.ended || this.phase == 4) && !this.endHidden && this.endAt != 0 && SystemClock.uptimeMillis() - this.endAt > 1400;
    }

    private float text(Canvas canvas, String str, float f, float f2, float f3, int i, boolean z, Paint.Align align) {
        this.tp.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        this.tp.setTextSize(f3);
        this.tp.setColor(i);
        this.tp.setTextAlign(align);
        Paint paint = this.tp;
        float f4 = this.dp;
        paint.setShadowLayer(3.0f * f4, 0.0f, f4, -872415232);
        canvas.drawText(str, f, f2, this.tp);
        this.tp.clearShadowLayer();
        return this.tp.measureText(str);
    }

    private float measure(String str, float f, boolean z) {
        this.tp.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        this.tp.setTextSize(f);
        return this.tp.measureText(str);
    }

    private String fit(String str, float f, boolean z, float f2) {
        if (str == null) {
            return "";
        }
        if (measure(str, f, z) <= f2) {
            return str;
        }
        int length = str.length();
        while (length > 1) {
            if (measure(str.substring(0, length) + "…", f, z) <= f2) {
                break;
            }
            length--;
        }
        return str.substring(0, length) + "…";
    }

    private static int alpha(int i, float f) {
        return (i & 16777215) | (Math.max(0, Math.min(255, (int) (((i >>> 24) & 255) * f))) << 24);
    }

    private boolean overlaps(RectF rectF) {
        Iterator<RectF> it = this.busy.iterator();
        while (it.hasNext()) {
            if (RectF.intersects(rectF, it.next())) {
                return true;
            }
        }
        return false;
    }

    private float coverOf(RectF rectF, float f, float f2) {
        float f3 = f / 2.0f;
        float f4 = f2 / 2.0f;
        float f5 = f * 0.16f;
        if (rectF.left < f3 + f5 && rectF.right > f3 - f5) {
            float f6 = f2 * 0.16f;
            if (rectF.top < f4 + f6 && rectF.bottom > f4 - f6) {
                return Float.MAX_VALUE;
            }
        }
        RectF rectF2 = new RectF();
        Iterator<RectF> it = this.busy.iterator();
        float f7 = 0.0f;
        while (it.hasNext()) {
            if (rectF2.setIntersect(rectF, it.next())) {
                f7 += rectF2.width() * rectF2.height();
            }
        }
        return rectF2.setIntersect(rectF, this.bar) ? f7 + (rectF2.width() * rectF2.height() * 4.0f) : f7;
    }

    private void pushDown(RectF rectF) {
        RectF rectF2;
        for (int i = 0; i < 4; i++) {
            Iterator<RectF> it = this.busy.iterator();
            while (true) {
                if (it.hasNext()) {
                    rectF2 = it.next();
                    if (RectF.intersects(rectF, rectF2)) {
                        break;
                    }
                } else {
                    rectF2 = null;
                    break;
                }
            }
            if (rectF2 == null) {
                return;
            }
            rectF.offset(0.0f, (rectF2.bottom - rectF.top) + (this.dp * 4.0f));
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        if (this.have) {
            float width = getWidth();
            float height = getHeight();
            long uptimeMillis = SystemClock.uptimeMillis();
            this.busy.clear();
            try {
                this.busy.addAll(this.engine.occupied());
            } catch (Throwable unused) {
            }
            if ("koltso".equals(this.mode)) {
                drawWall(canvas, width, height, uptimeMillis);
            }
            if ("serdce".equals(this.mode)) {
                drawHeartWorld(canvas, width, height, uptimeMillis);
            }
            if ("trofei".equals(this.mode)) {
                drawTags(canvas, width, height, uptimeMillis);
            }
            layoutBar(width);
            drawBar(canvas, width, uptimeMillis);
            drawRadar(canvas, width, height, uptimeMillis);
            drawFeed(canvas, width, uptimeMillis);
            if ("koltso".equals(this.mode) && this.outside && this.alive) {
                drawOutside(canvas, width, height, uptimeMillis);
            }
            if (this.hMine && this.alive) {
                drawCarrierHint(canvas, width, height, uptimeMillis);
            }
            drawBanners(canvas, width, height, uptimeMillis);
            this.kitShown = false;
            if (this.alive || !this.inProgress || this.phase == 4) {
                f = height;
                if ("koltso".equals(this.mode) && this.phase == 1) {
                    drawKits(canvas, width, f * 0.8f, uptimeMillis, true);
                }
            } else {
                drawDeath(canvas, width, height, uptimeMillis);
                f = height;
            }
            if (this.showBoard) {
                drawBoard(canvas, width, f);
            }
            if (endVisible()) {
                drawEnd(canvas, width, f, uptimeMillis);
            }
        }
    }

    private void layoutBar(float f) {
        float min = Math.min(this.dp * 560.0f, 0.62f * f);
        float f2 = this.dp;
        this.bar.set((f - min) / 2.0f, f2 * 8.0f, (f + min) / 2.0f, (f2 * 8.0f) + (58.0f * f2));
        pushDown(this.bar);
    }

    private void slanted(Path path, float f, float f2, float f3, float f4, float f5, boolean z) {
        path.reset();
        if (z) {
            path.moveTo(f5 + f, f2);
            path.lineTo(f3, f2);
            path.lineTo(f3, f4);
            path.lineTo(f, f4);
        } else {
            path.moveTo(f, f2);
            path.lineTo(f3 - f5, f2);
            path.lineTo(f3, f4);
            path.lineTo(f, f4);
        }
        path.close();
    }

    private void drawBar(Canvas canvas, float f, long j) {
        float f2;
        float f3;
        float f4;
        int i;
        WarHud warHud = this;
        Canvas canvas2 = canvas;
        int i2 = warHud.myTeam == 2 ? 2 : 1;
        int i3 = 3 - i2;
        float f5 = warHud.bar.left;
        float f6 = warHud.bar.top;
        float f7 = warHud.bar.right;
        float f8 = warHud.bar.bottom;
        float centerX = warHud.bar.centerX();
        float f9 = warHud.dp;
        float f10 = f9 * 30.0f;
        float f11 = f9 * 16.0f;
        int i4 = 0;
        for (int i5 = 2; i4 < i5; i5 = 2) {
            int i6 = i4 == 0 ? i2 : i3;
            float f12 = i4 == 0 ? f5 : centerX + (f10 * 0.8f);
            float f13 = i4 == 0 ? centerX - (0.8f * f10) : f7;
            float f14 = f8;
            Path path = warHud.path;
            float f15 = warHud.dp;
            float f16 = f6 + (f15 * 6.0f);
            float f17 = f14 - (f15 * 6.0f);
            boolean z = i4 == 0;
            float f18 = centerX;
            int i7 = i4;
            float f19 = f13;
            float f20 = f10;
            float f21 = f12;
            warHud.slanted(path, f21, f16, f19, f17, f11, z);
            float f22 = f11;
            WarHud warHud2 = warHud;
            warHud2.p.setStyle(Paint.Style.FILL);
            float f23 = f6;
            warHud2.p.setShader(new LinearGradient(0.0f, f23, 0.0f, f14, GLASS2, GLASS, Shader.TileMode.CLAMP));
            canvas2.drawPath(warHud2.path, warHud2.p);
            warHud2.p.setShader(null);
            int teamColor = warHud2.teamColor(i6);
            warHud2.p.setStyle(Paint.Style.STROKE);
            warHud2.p.setStrokeWidth(warHud2.dp);
            warHud2.p.setColor(LINE);
            canvas2.drawPath(warHud2.path, warHud2.p);
            warHud2.p.setStrokeWidth(warHud2.dp * 2.5f);
            warHud2.p.setColor(teamColor);
            warHud2.p.setShadowLayer(warHud2.dp * 6.0f, 0.0f, 0.0f, teamColor);
            float f24 = warHud2.dp;
            float f25 = f14 - (f24 * 6.0f);
            canvas2.drawLine(f21 + (i7 == 0 ? f24 * 6.0f : f24 * 2.0f), f25, f19 - (i7 == 0 ? f24 * 2.0f : f24 * 6.0f), f25, warHud2.p);
            warHud2.p.clearShadowLayer();
            if (warHud2.clanColor[i6] != -1) {
                warHud2.p.setStyle(Paint.Style.FILL);
                warHud2.p.setColor(warHud2.clanColor[i6]);
                float f26 = 0.5f * f22;
                float f27 = i7 == 0 ? f21 + f26 : (f19 - f26) - (warHud2.dp * 4.0f);
                float f28 = warHud2.dp;
                canvas.drawRect(f27, f23 + (f28 * 12.0f), (f28 * 4.0f) + f27, f14 - (f28 * 12.0f), warHud2.p);
            }
            float f29 = warHud2.dp;
            float f30 = f29 * 30.0f;
            float f31 = f30 / 2.0f;
            float f32 = ((f23 + f14) / 2.0f) - f31;
            float f33 = i7 == 0 ? f21 + f22 + (f29 * 4.0f) : ((f19 - f22) - (f29 * 4.0f)) - f30;
            if (warHud2.emblem[i6] >= 0) {
                f4 = f7;
                SocialViews.Hex.draw(canvas, warHud2.getContext(), f33, f32, f30, f30, warHud2.emblem[i6], warHud2.colorIdx[i6], warHud2.p, warHud2.tmp, warHud2.path2);
                f2 = f33;
                f3 = f30;
                warHud = this;
                i = teamColor;
            } else {
                f2 = f33;
                f3 = f30;
                f4 = f7;
                warHud = this;
                warHud.shield(canvas, f2 + f31, f32 + f31, f3 * 0.42f, teamColor);
                i = teamColor;
            }
            float f34 = i7 == 0 ? f2 + f3 + (warHud.dp * 6.0f) : f2 - (warHud.dp * 6.0f);
            float f35 = warHud.dp * 10.0f;
            float f36 = i7 == 0 ? f19 - f35 : f21 + f35;
            Paint.Align align = i7 == 0 ? Paint.Align.LEFT : Paint.Align.RIGHT;
            Paint.Align align2 = i7 == 0 ? Paint.Align.RIGHT : Paint.Align.LEFT;
            String valueOf = String.valueOf(warHud.score[i6]);
            float abs = (Math.abs(f36 - f34) - warHud.measure(valueOf, warHud.dp * 30.0f, true)) - (warHud.dp * 10.0f);
            String fit = warHud.fit(warHud.teamName(i6), warHud.dp * 12.5f, true, abs);
            float f37 = warHud.dp;
            warHud.text(canvas, fit, f34, f23 + (25.0f * f37), f37 * 12.5f, BONE, true, align);
            float f38 = warHud.dp;
            int i8 = i;
            warHud.text(canvas, valueOf, f36, f23 + (38.0f * f38), f38 * 30.0f, i8, true, align2);
            warHud.drawPips(canvas, i7 == 0 ? f34 : f34 - abs, f23 + (warHud.dp * 33.0f), abs, i6, i8, i7 == 0);
            i4 = i7 + 1;
            canvas2 = canvas;
            f7 = f4;
            f6 = f23;
            f8 = f14;
            centerX = f18;
            f10 = f20;
            f11 = f22;
        }
        float f39 = f8;
        float f40 = centerX;
        Canvas canvas3 = canvas2;
        float f41 = f10;
        float f42 = (f6 + f39) / 2.0f;
        warHud.hexPath(warHud.path, f40, f42, f41);
        warHud.p.setStyle(Paint.Style.FILL);
        warHud.p.setShader(new RadialGradient(f40, f42, f41, -14998740, -16316148, Shader.TileMode.CLAMP));
        canvas3.drawPath(warHud.path, warHud.p);
        warHud.p.setShader(null);
        warHud.p.setStyle(Paint.Style.STROKE);
        warHud.p.setStrokeWidth(warHud.dp * 1.6f);
        warHud.p.setColor(warHud.accent);
        warHud.p.setShadowLayer(warHud.dp * 8.0f, 0.0f, 0.0f, warHud.accent);
        canvas3.drawPath(warHud.path, warHud.p);
        warHud.p.clearShadowLayer();
        int modeIcon = warHud.modeIcon();
        float f43 = warHud.dp;
        warHud.icon(canvas3, modeIcon, f40, f42 - (8.0f * f43), f43 * 9.0f, warHud.accent, j);
        String centerLine = warHud.centerLine();
        float f44 = warHud.dp;
        warHud.text(canvas, centerLine, f40, f42 + (13.0f * f44), f44 * 12.0f, warHud.sudden ? -23462 : BONE, true, Paint.Align.CENTER);
        String subLine = warHud.banners.isEmpty() ? warHud.subLine() : null;
        if (subLine != null && !subLine.isEmpty()) {
            float measure = warHud.measure(subLine, warHud.dp * 11.5f, false);
            float f45 = warHud.dp;
            float f46 = (measure + (f45 * 24.0f)) / 2.0f;
            warHud.rf.set(f40 - f46, f39 + (2.0f * f45), f46 + f40, f39 + (f45 * 20.0f));
            warHud.p.setStyle(Paint.Style.FILL);
            warHud.p.setColor(-1341650161);
            RectF rectF = warHud.rf;
            float f47 = warHud.dp;
            canvas.drawRoundRect(rectF, f47 * 9.0f, f47 * 9.0f, warHud.p);
            warHud.p.setStyle(Paint.Style.STROKE);
            warHud.p.setStrokeWidth(warHud.dp);
            warHud.p.setColor(alpha(warHud.accent, 0.55f));
            RectF rectF2 = warHud.rf;
            float f48 = warHud.dp;
            canvas.drawRoundRect(rectF2, f48 * 9.0f, f48 * 9.0f, warHud.p);
            float f49 = warHud.dp;
            warHud.text(canvas, subLine, f40, f39 + (15.0f * f49), 11.5f * f49, warHud.subColor(), false, Paint.Align.CENTER);
        }
        if ("koltso".equals(warHud.mode)) {
            warHud.drawAliveRow(canvas, f39 + (warHud.dp * 24.0f));
        }
    }

    private int modeIcon() {
        if ("koltso".equals(this.mode)) {
            return 1;
        }
        return "serdce".equals(this.mode) ? 2 : 3;
    }

    private static String mmss(int i) {
        int max = Math.max(0, i);
        int i2 = max / 60;
        int i3 = max % 60;
        return i2 + ":" + (i3 < 10 ? "0" : "") + i3;
    }

    private String centerLine() {
        if (this.phase == 4) {
            return "ИТОГ";
        }
        if (!"koltso".equals(this.mode)) {
            if (this.sudden) {
                return "ЗОЛОТО";
            }
            return mmss(("serdce".equals(this.mode) ? 1200 : 900) - this.elapsed);
        }
        int i = this.round;
        if (i <= 0) {
            return "—";
        }
        return "Р" + i;
    }

    private String subLine() {
        if (this.phase == 0 || !this.inProgress) {
            return "Ожидание бойцов";
        }
        if ("koltso".equals(this.mode)) {
            int i = this.phase;
            if (i == 1) {
                return "Подготовка раунда · " + mmss(this.phaseLeft);
            }
            if (i == 3) {
                return "Раунд окончен";
            }
            int i2 = this.stage;
            if (i2 >= IC_SCYTHE) {
                return "Кольцо закрылось";
            }
            if (i2 % 2 == 1) {
                return "Кольцо сжимается · " + mmss(this.stageLeft);
            }
            return "Кольцо стоит · сжатие через " + mmss(this.stageLeft);
        }
        if ("serdce".equals(this.mode)) {
            int i3 = this.hState;
            if (i3 == 0) {
                int i4 = this.hNext;
                if (i4 <= 0) {
                    return "Сердце пробуждается";
                }
                return "Новое сердце через " + mmss(i4);
            }
            if (i3 == 2) {
                if (this.hMine) {
                    return "Сердце у вас — к своей базе!";
                }
                return "Сердце у " + this.hName;
            }
            int i5 = this.hReturn;
            if (i5 <= 0) {
                return "Сердце в центре арены";
            }
            return "Сердце лежит · вернётся через " + mmss(i5);
        }
        return "До победы — " + this.target + " трофеев";
    }

    private int subColor() {
        return ("koltso".equals(this.mode) && this.stage % 2 == 1 && this.phase == 2) ? EMBER : ("serdce".equals(this.mode) && this.hState == 2) ? teamColor(this.hTeam) : BONE;
    }

    private void drawPips(Canvas canvas, float f, float f2, float f3, int i, int i2, boolean z) {
        int max = Math.max(1, this.target);
        int min = Math.min(this.score[i], max);
        float f4 = 4.0f;
        if (max <= 9) {
            float f5 = this.dp;
            float min2 = Math.min(16.0f * f5, (f3 - (((max - 1) * 3) * f5)) / max);
            float f6 = this.dp * 4.0f;
            int i3 = 0;
            while (i3 < max) {
                float f7 = z ? f + (i3 * ((this.dp * 3.0f) + min2)) : ((f + f3) - ((i3 + 1) * min2)) - ((i3 * 3) * this.dp);
                float f8 = f4;
                this.rf.set(f7, f2, f7 + min2, f2 + f6);
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(i3 < min ? i2 : LINE);
                if (i3 < min) {
                    this.p.setShadowLayer(this.dp * f8, 0.0f, 0.0f, i2);
                }
                canvas.drawRect(this.rf, this.p);
                this.p.clearShadowLayer();
                i3++;
                f4 = f8;
            }
            return;
        }
        float min3 = Math.min(f3, this.dp * 140.0f);
        float f9 = this.dp * 4.0f;
        float f10 = z ? f : (f + f3) - min3;
        float f11 = f10 + min3;
        float f12 = f9 + f2;
        this.rf.set(f10, f2, f11, f12);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(LINE);
        canvas.drawRect(this.rf, this.p);
        float f13 = (min3 * min) / max;
        RectF rectF = this.rf;
        float f14 = z ? f10 : f11 - f13;
        if (z) {
            f11 = f10 + f13;
        }
        rectF.set(f14, f2, f11, f12);
        this.p.setColor(i2);
        this.p.setShadowLayer(this.dp * 4.0f, 0.0f, 0.0f, i2);
        canvas.drawRect(this.rf, this.p);
        this.p.clearShadowLayer();
    }

    private void drawAliveRow(Canvas canvas, float f) {
        int i;
        float f2;
        float f3;
        int i2;
        WarHud warHud = this;
        int i3 = warHud.myTeam == 2 ? 2 : 1;
        int i4 = 3 - i3;
        float centerX = warHud.bar.centerX();
        float f4 = warHud.dp;
        float f5 = f4 * 7.0f;
        float f6 = f4 * 2.5f;
        int i5 = 0;
        while (i5 < 2) {
            int i6 = i5 == 0 ? i3 : i4;
            int teamColor = warHud.teamColor(i6);
            int i7 = 0;
            for (int min = Math.min(16, Math.max(warHud.totalN[i6], warHud.aliveN[i6])); i7 < min; min = min) {
                float f7 = warHud.dp * 34.0f;
                float f8 = i5 == 0 ? ((centerX - f7) - (i7 * (f5 + f6))) - f5 : (i7 * (f5 + f6)) + f7 + centerX;
                boolean z = i7 < warHud.aliveN[i6];
                float f9 = f8 + (f5 / 2.0f);
                float f10 = f + (warHud.dp * 6.0f);
                if (z) {
                    i = i7;
                    f2 = f9;
                    f3 = f10;
                    i2 = teamColor;
                } else {
                    i = i7;
                    f2 = f9;
                    f3 = f10;
                    i2 = 1442840575;
                }
                warHud.figure(canvas, f2, f3, f5, i2, z);
                i7 = i + 1;
            }
            float f11 = f5;
            String valueOf = String.valueOf(warHud.aliveN[i6]);
            float f12 = warHud.dp * 16.0f;
            float f13 = i5 == 0 ? centerX - f12 : centerX + f12;
            float f14 = warHud.dp;
            warHud.text(canvas, valueOf, f13, f + (11.0f * f14), 12.0f * f14, teamColor, true, Paint.Align.CENTER);
            i5++;
            warHud = this;
            f5 = f11;
        }
    }

    private void figure(Canvas canvas, float f, float f2, float f3, int i, boolean z) {
        this.p.setColor(i);
        this.p.setStyle(z ? Paint.Style.FILL : Paint.Style.STROKE);
        this.p.setStrokeWidth(this.dp);
        canvas.drawCircle(f, f2 - (0.45f * f3), 0.28f * f3, this.p);
        float f4 = 0.42f * f3;
        this.rf.set(f - f4, f2 - (0.1f * f3), f + f4, f2 + (0.75f * f3));
        float f5 = f3 * 0.3f;
        canvas.drawRoundRect(this.rf, f5, f5, this.p);
    }

    private void shield(Canvas canvas, float f, float f2, float f3, int i) {
        this.path2.reset();
        this.path2.moveTo(f, f2 - f3);
        float f4 = 0.9f * f3;
        float f5 = f2 - (0.6f * f3);
        this.path2.lineTo(f + f4, f5);
        float f6 = 0.75f * f3;
        float f7 = (0.35f * f3) + f2;
        this.path2.lineTo(f + f6, f7);
        this.path2.lineTo(f, f2 + f3);
        this.path2.lineTo(f - f6, f7);
        this.path2.lineTo(f - f4, f5);
        this.path2.close();
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(alpha(i, 0.25f));
        canvas.drawPath(this.path2, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.dp * 1.6f);
        this.p.setColor(i);
        canvas.drawPath(this.path2, this.p);
    }

    private void hexPath(Path path, float f, float f2, float f3) {
        path.reset();
        for (int i = 0; i < IC_SCYTHE; i++) {
            double d = (i * 1.0471975511965976d) + 0.5235987755982988d;
            float cos = (((float) Math.cos(d)) * f3) + f;
            float sin = (((float) Math.sin(d)) * f3) + f2;
            if (i == 0) {
                path.moveTo(cos, sin);
            } else {
                path.lineTo(cos, sin);
            }
        }
        path.close();
    }

    private void icon(Canvas canvas, int i, float f, float f2, float f3, int i2, long j) {
        this.p.setColor(i2);
        float f4 = 0.16f * f3;
        this.p.setStrokeWidth(Math.max(this.dp * 1.4f, f4));
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        int i3 = 0;
        switch (i) {
            case 1:
                canvas.drawCircle(f, f2, f3, this.p);
                this.p.setPathEffect(new DashPathEffect(new float[]{f3 * 0.35f, f3 * 0.25f}, (j / 40) % 100));
                canvas.drawCircle(f, f2, f3 * 0.6f, this.p);
                this.p.setPathEffect(null);
                break;
            case 2:
                this.path2.reset();
                this.path2.moveTo(f, f2 - f3);
                float f5 = f3 * 0.7f;
                float f6 = f + f5;
                this.path2.lineTo(f6, f2);
                this.path2.lineTo(f, f3 + f2);
                float f7 = f - f5;
                this.path2.lineTo(f7, f2);
                this.path2.close();
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(alpha(i2, (((float) Math.abs(Math.sin(j / 260.0d))) * 0.25f) + 0.35f));
                canvas.drawPath(this.path2, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setColor(i2);
                canvas.drawPath(this.path2, this.p);
                canvas.drawLine(f7, f2, f6, f2, this.p);
                break;
            case 3:
                float f8 = 0.62f * f3;
                this.rf.set(f - f8, f2 - f3, f + f8, f2 + f3);
                float f9 = f3 * 0.2f;
                canvas.drawRoundRect(this.rf, f9, f9, this.p);
                float f10 = 0.38f * f3;
                this.rf.set(f - f10, f2 - (f3 * 0.7f), f10 + f, (f3 * 0.25f) + f2);
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(alpha(i2, 0.45f));
                canvas.drawRect(this.rf, this.p);
                this.p.setColor(i2);
                canvas.drawCircle(f, f2 + f8, 0.13f * f3, this.p);
                break;
            case 4:
                canvas.drawCircle(f, f2 - (f3 * 0.15f), f3 * 0.75f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                float f11 = f3 * 0.3f;
                float f12 = f2 - (f3 * 0.2f);
                canvas.drawCircle(f - f11, f12, f4, this.p);
                canvas.drawCircle(f11 + f, f12, f4, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                float f13 = f3 * 0.35f;
                float f14 = (0.85f * f3) + f2;
                canvas.drawLine(f - f13, f14, f13 + f, f14, this.p);
                break;
            case IC_FIST /* 5 */:
                float f15 = f3 * 0.75f;
                float f16 = f2 - (0.55f * f3);
                this.rf.set(f - f15, f16, f + f15, f15 + f2);
                float f17 = f3 * 0.25f;
                canvas.drawRoundRect(this.rf, f17, f17, this.p);
                while (i3 < 3) {
                    float f18 = (f - (f3 * 0.45f)) + (i3 * f3 * 0.45f);
                    float f19 = f16;
                    canvas.drawLine(f18, f19, f18, f2 - (f3 * 0.05f), this.p);
                    i3++;
                    f16 = f19;
                }
                break;
            case IC_SCYTHE /* 6 */:
                float f20 = f3 * 0.3f;
                canvas.drawLine(f - (f3 * 0.6f), f2 + f3, f + f20, f2 - (0.8f * f3), this.p);
                this.rf.set(f - f20, f2 - f3, (1.1f * f3) + f, (f3 * 0.2f) + f2);
                canvas.drawArc(this.rf, 200.0f, 140.0f, false, this.p);
                break;
            case IC_CROWN /* 7 */:
                this.path2.reset();
                float f21 = f - f3;
                float f22 = (f3 * 0.6f) + f2;
                this.path2.moveTo(f21, f22);
                float f23 = f2 - (0.4f * f3);
                this.path2.lineTo(f21, f23);
                float f24 = f3 * 0.45f;
                float f25 = (f3 * 0.05f) + f2;
                this.path2.lineTo(f - f24, f25);
                this.path2.lineTo(f, f2 - (f3 * 0.75f));
                this.path2.lineTo(f24 + f, f25);
                float f26 = f + f3;
                this.path2.lineTo(f26, f23);
                this.path2.lineTo(f26, f22);
                this.path2.close();
                canvas.drawPath(this.path2, this.p);
                break;
            case IC_BOLT /* 8 */:
                this.path2.reset();
                float f27 = f3 * 0.2f;
                this.path2.moveTo(f + f27, f2 - f3);
                float f28 = f3 * 0.55f;
                float f29 = (0.1f * f3) + f2;
                this.path2.lineTo(f - f28, f29);
                this.path2.lineTo(f, f29);
                this.path2.lineTo(f - f27, f2 + f3);
                float f30 = f + f28;
                float f31 = f2 - (f3 * 0.15f);
                this.path2.lineTo(f30, f31);
                this.path2.lineTo(f, f31);
                this.path2.close();
                canvas.drawPath(this.path2, this.p);
                break;
        }
        this.p.setStrokeCap(Paint.Cap.BUTT);
        this.p.setStyle(Paint.Style.FILL);
    }

    private void drawWall(Canvas canvas, float f, float f2, long j) {
        int i;
        float f3;
        float f4;
        int i2;
        Canvas canvas2 = canvas;
        int i3 = 3;
        if (this.wallN < 3 || (i = this.phase) == 3 || i == 4) {
            return;
        }
        this.path.reset();
        this.path2.reset();
        int i4 = 0;
        int i5 = 0;
        while (true) {
            int i6 = this.wallN;
            if (i4 >= i6) {
                break;
            }
            int i7 = i4 + 1;
            int i8 = i7 % i6;
            boolean[] zArr = this.wallVis;
            if (zArr[i4] && zArr[i8]) {
                float[] fArr = this.wall;
                int i9 = i4 * 4;
                float f5 = fArr[i9] * f;
                float f6 = fArr[i9 + 1] * f2;
                float f7 = fArr[i9 + 2] * f;
                float f8 = fArr[i9 + i3] * f2;
                int i10 = i8 * 4;
                float f9 = fArr[i10] * f;
                float f10 = fArr[i10 + 1] * f2;
                i2 = i3;
                float f11 = fArr[i10 + 2] * f;
                float f12 = fArr[i10 + 3] * f2;
                if (Math.abs(f9 - f5) <= 1.5f * f && Math.abs(f6 - f8) <= 4.0f * f2) {
                    this.path.moveTo(f5, f6);
                    this.path.lineTo(f9, f10);
                    this.path.lineTo(f11, f12);
                    this.path.lineTo(f7, f8);
                    this.path.close();
                    this.path2.moveTo(f5, f6);
                    this.path2.lineTo(f9, f10);
                    i5++;
                }
            } else {
                i2 = i3;
            }
            i4 = i7;
            i3 = i2;
        }
        if (i5 == 0) {
            return;
        }
        double d = j;
        float sin = (((float) Math.sin(d / 300.0d)) * 0.25f) + 0.75f;
        float f13 = 0.0f;
        for (int i11 = 0; i11 < this.wallN; i11++) {
            if (this.wallVis[i11]) {
                float[] fArr2 = this.wall;
                int i12 = i11 * 4;
                f13 = Math.max(f13, Math.abs(fArr2[i12 + 1] - fArr2[i12 + 3]) * f2);
            }
        }
        float f14 = 0.35f;
        float max = Math.max(0.0f, Math.min(1.0f, ((f13 / f2) - 0.35f) / 0.5f));
        if (max > 0.02f) {
            canvas2.save();
            f3 = 4.0f;
            canvas2.clipOutRect(0.34f * f, f2 * 0.3f, 0.66f * f, f2 * 0.7f);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(alpha(1023363612, sin * max));
            canvas2.drawPath(this.path, this.p);
            canvas2.restore();
        } else {
            f3 = 4.0f;
        }
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.dp * 3.0f);
        this.p.setColor(alpha(-27588, sin));
        this.p.setShadowLayer(this.dp * 10.0f, 0.0f, 0.0f, EMBER);
        canvas2.drawPath(this.path2, this.p);
        this.p.clearShadowLayer();
        if (max <= 0.02f) {
            this.p.setStyle(Paint.Style.FILL);
            return;
        }
        this.p.setStrokeWidth(this.dp * 1.2f);
        int i13 = (int) ((j / 90) % 4);
        while (i13 < this.wallN) {
            if (this.wallVis[i13]) {
                float[] fArr3 = this.wall;
                int i14 = i13 * 4;
                float f15 = fArr3[i14] * f;
                float f16 = fArr3[i14 + 1] * f2;
                float f17 = fArr3[i14 + 2] * f;
                float f18 = fArr3[i14 + 3] * f2;
                if (Math.abs(f16 - f18) <= f2 * f3) {
                    f4 = f14;
                    this.p.setColor(alpha(-20368, (((float) Math.abs(Math.sin((d / 150.0d) + i13))) * 0.3f) + f4));
                    canvas2.drawLine(f15, f16, f17, f18, this.p);
                    i13 += 4;
                    canvas2 = canvas;
                    f14 = f4;
                }
            }
            f4 = f14;
            i13 += 4;
            canvas2 = canvas;
            f14 = f4;
        }
    }

    private void worldMark(Canvas canvas, float f, float f2, float f3, float f4, boolean z, float f5, int i, String str, float f6, long j, boolean z2) {
        String str2;
        float f7 = f3 * f;
        float f8 = f4 * f2;
        if (!z || f7 < 0.0f || f7 > f || f8 < 0.0f || f8 > f2) {
            if (f3 < -0.5f || f3 > 1.5f) {
                return;
            }
            float f9 = this.dp;
            f7 = Math.max(f9 * 24.0f, Math.min(f - (f9 * 24.0f), f7));
            float f10 = this.dp;
            float f11 = f10 * 90.0f;
            float f12 = f2 - (60.0f * f10);
            if (f8 < 0.0f) {
                f8 = f10 * 90.0f;
            }
            f8 = Math.max(f11, Math.min(f12, f8));
        }
        float f13 = f7;
        float f14 = f8;
        float sin = (z2 ? (((float) Math.sin(j / 180.0d)) * 0.12f) + 1.0f : 1.0f) * f6;
        this.p.setStyle(Paint.Style.FILL);
        float f15 = sin * 2.6f;
        this.p.setShader(new RadialGradient(f13, f14, f15, alpha(i, 0.45f), 0, Shader.TileMode.CLAMP));
        canvas.drawCircle(f13, f14, f15, this.p);
        this.p.setShader(null);
        this.path2.reset();
        float f16 = f14 - sin;
        this.path2.moveTo(f13, f16);
        float f17 = 0.72f * sin;
        this.path2.lineTo(f13 + f17, f14);
        float f18 = f14 + sin;
        this.path2.lineTo(f13, f18);
        this.path2.lineTo(f13 - f17, f14);
        this.path2.close();
        this.p.setColor(alpha(i, 0.35f));
        canvas.drawPath(this.path2, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.dp * 1.8f);
        this.p.setColor(i);
        canvas.drawPath(this.path2, this.p);
        this.p.setStyle(Paint.Style.FILL);
        if (f5 >= 1.0f) {
            str2 = Math.round(f5) + " м";
        } else {
            str2 = "";
        }
        String str3 = str2;
        if (str != null && !str.isEmpty()) {
            float f19 = this.dp;
            text(canvas, str, f13, f16 - (6.0f * f19), f19 * 11.0f, i, true, Paint.Align.CENTER);
        }
        if (str3.isEmpty()) {
            return;
        }
        float f20 = this.dp;
        text(canvas, str3, f13, f18 + (13.0f * f20), f20 * 10.5f, BONE, false, Paint.Align.CENTER);
    }

    private void drawHeartWorld(Canvas canvas, float f, float f2, long j) {
        String str;
        String str2;
        for (int i = 1; i <= 2; i++) {
            if (this.haveBase[i]) {
                boolean mine = mine(i);
                boolean z = mine && this.hState == 2 && mine(this.hTeam);
                if (mine || (this.hState == 2 && !mine(this.hTeam))) {
                    float[] fArr = this.base[i];
                    float f3 = fArr[0];
                    float f4 = fArr[1];
                    boolean z2 = fArr[2] > 0.0f;
                    float f5 = fArr[3];
                    int i2 = mine ? FRIEND : FOE;
                    if (mine) {
                        str2 = z ? "ДОСТАВКА" : "НАША БАЗА";
                    } else {
                        str2 = "БАЗА ВРАГА";
                    }
                    worldMark(canvas, f, f2, f3, f4, z2, f5, i2, str2, this.dp * (z ? 12.0f : 8.0f), j, z);
                }
            }
        }
        int i3 = this.hState;
        if (i3 == 0 || this.hMine) {
            return;
        }
        int teamColor = i3 == 2 ? teamColor(this.hTeam) : HEART;
        if (this.hState == 2) {
            str = this.hName;
        } else {
            int i4 = this.hReturn;
            str = i4 > 0 ? "СЕРДЦЕ · " + i4 : "СЕРДЦЕ";
        }
        worldMark(canvas, f, f2, this.hx, this.hy, this.hVis, this.hDist, teamColor, str, this.dp * 13.0f, j, true);
    }

    private void drawTags(Canvas canvas, float f, float f2, long j) {
        Canvas canvas2 = canvas;
        for (int i = 0; i < this.nTags; i++) {
            if (this.tagVis[i]) {
                float f3 = this.tagX[i] * f;
                float f4 = this.tagY[i] * f2;
                if (f3 >= 0.0f && f3 <= f && f4 >= 0.0f && f4 <= f2) {
                    boolean mine = mine(this.tagTeam[i]);
                    int i2 = !mine ? AMBER : FRIEND;
                    float f5 = this.dp;
                    float max = Math.max(6.0f * f5, Math.min(f5 * 13.0f, ((f5 * 13.0f) * 25.0f) / Math.max(25.0f, this.tagD[i])));
                    this.p.setStyle(Paint.Style.FILL);
                    float f6 = max * 2.4f;
                    this.p.setShader(new RadialGradient(f3, f4, f6, alpha(i2, 0.4f), 0, Shader.TileMode.CLAMP));
                    canvas2.drawCircle(f3, f4, f6, this.p);
                    this.p.setShader(null);
                    icon(canvas2, 3, f3, f4, max, i2, j);
                    if (this.tagD[i] < 35.0f) {
                        String str = !mine ? "+1" : "СПАСТИ";
                        float f7 = this.dp;
                        canvas2 = canvas;
                        text(canvas2, str, f3, (f4 - max) - (5.0f * f7), 10.5f * f7, i2, true, Paint.Align.CENTER);
                    } else {
                        canvas2 = canvas;
                    }
                    if (this.tagLeft[i] <= IC_FIST && (j / 250) % 2 == 0) {
                        this.p.setStyle(Paint.Style.STROKE);
                        this.p.setStrokeWidth(this.dp);
                        this.p.setColor(alpha(i2, 0.8f));
                        canvas2.drawCircle(f3, f4, max * 1.5f, this.p);
                        this.p.setStyle(Paint.Style.FILL);
                    }
                }
            }
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0262  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawRadar(android.graphics.Canvas r27, float r28, float r29, long r30) {
        /*
            Method dump skipped, instructions count: 1162
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarHud.drawRadar(android.graphics.Canvas, float, float, long):void");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:43:0x015b  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x018d  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x01aa  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0206  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x026a  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x0289  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x022f  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x01ae  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0191  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0165  */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v12 */
    /* JADX WARN: Type inference failed for: r11v15 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v3, types: [int] */
    /* JADX WARN: Type inference failed for: r13v0 */
    /* JADX WARN: Type inference failed for: r13v1 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawFeed(android.graphics.Canvas r27, float r28, long r29) {
        /*
            Method dump skipped, instructions count: 662
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarHud.drawFeed(android.graphics.Canvas, float, long):void");
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x004f  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x005e  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0077  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x013d  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x01a6  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x01ac  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0175  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x007a  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0061  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawBanners(android.graphics.Canvas r30, float r31, float r32, long r33) {
        /*
            Method dump skipped, instructions count: 524
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarHud.drawBanners(android.graphics.Canvas, float, float, long):void");
    }

    private void drawOutside(Canvas canvas, float f, float f2, long j) {
        float abs = (((float) Math.abs(Math.sin(j / 160.0d))) * 0.45f) + 0.55f;
        this.p.setStyle(Paint.Style.FILL);
        float f3 = f / 2.0f;
        this.p.setShader(new RadialGradient(f3, f2 / 2.0f, Math.max(f, f2) * 0.7f, new int[]{0, 0, alpha(-1057019376, abs)}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, f, f2, this.p);
        this.p.setShader(null);
        float f4 = 0.62f * f2;
        text(canvas, "ВНЕ КОЛЬЦА", f3, f4, this.dp * 26.0f, EMBER, true, Paint.Align.CENTER);
        String str = "гибель через " + String.format(Locale.ROOT, "%.1f", Float.valueOf(this.outLeftMs / 1000.0f)) + " с · к центру " + Math.round(-this.edge) + " м";
        float f5 = this.dp;
        text(canvas, str, f3, f4 + (22.0f * f5), 13.0f * f5, BONE, false, Paint.Align.CENTER);
    }

    private void drawCarrierHint(Canvas canvas, float f, float f2, long j) {
        String str;
        char c = this.myTeam != 2 ? (char) 1 : (char) 2;
        if (this.haveBase[c]) {
            str = "до базы " + Math.round(this.base[c][3]) + " м";
        } else {
            str = "к своей базе";
        }
        String str2 = str;
        float f3 = f2 * 0.7f;
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(1879714342);
        float f4 = this.dp;
        float f5 = f / 2.0f;
        float f6 = (230.0f * f4) / 2.0f;
        float f7 = f5 - f6;
        this.rf.set(f7, f3 - (f4 * 22.0f), f6 + f5, (f4 * 22.0f) + f3);
        RectF rectF = this.rf;
        float f8 = this.dp;
        canvas.drawRoundRect(rectF, f8 * 6.0f, f8 * 6.0f, this.p);
        float f9 = this.dp;
        icon(canvas, 2, f7 + (22.0f * f9), f3, f9 * 11.0f, HEART, j);
        float f10 = this.dp;
        text(canvas, "СЕРДЦЕ У ВАС", f5 + (f10 * 10.0f), f3 - (3.0f * f10), f10 * 16.0f, HEART, true, Paint.Align.CENTER);
        float f11 = this.dp;
        text(canvas, str2, f5 + (10.0f * f11), f3 + (14.0f * f11), f11 * 11.5f, BONE, false, Paint.Align.CENTER);
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0128  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x00e1  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawDeath(android.graphics.Canvas r21, float r22, float r23, long r24) {
        /*
            Method dump skipped, instructions count: 373
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarHud.drawDeath(android.graphics.Canvas, float, float, long):void");
    }

    private void drawKits(Canvas canvas, float f, float f2, long j, boolean z) {
        float f3;
        WarHud warHud = this;
        warHud.kitShown = true;
        float f4 = warHud.dp;
        float min = Math.min(118.0f * f4, ((f - (40.0f * f4)) / 5.0f) - (f4 * 8.0f));
        float f5 = warHud.dp * (z ? 46.0f : 62.0f);
        float f6 = warHud.dp * 8.0f;
        float f7 = (min * 5.0f) + (f6 * 4.0f);
        float f8 = (f - f7) / 2.0f;
        float height = warHud.getHeight();
        RectF rectF = new RectF();
        int i = IC_SCYTHE;
        float[] fArr = {f2, 0.7f * height, 0.6f * height, 0.86f * height, 0.5f * height, 0.4f * height};
        float f9 = Float.MAX_VALUE;
        int i2 = 0;
        float f10 = f2;
        while (true) {
            if (i2 >= i) {
                f3 = 0.0f;
                break;
            }
            float f11 = fArr[i2];
            float f12 = f5 / 2.0f;
            f3 = 0.0f;
            warHud.tmp.set(f8, (f11 - f12) - (warHud.dp * 22.0f), f8 + f7, f11 + f12);
            if (warHud.tmp.top >= warHud.bar.bottom + (warHud.dp * 4.0f) && warHud.tmp.bottom <= height - (warHud.dp * 2.0f)) {
                Iterator<RectF> it = warHud.busy.iterator();
                float f13 = 0.0f;
                while (it.hasNext()) {
                    if (rectF.setIntersect(warHud.tmp, it.next())) {
                        f13 += rectF.width() * rectF.height();
                    }
                }
                if (f13 < f9 - 1.0f) {
                    f9 = f13;
                    f10 = f11;
                }
                if (f13 <= 0.0f) {
                    break;
                }
            }
            i2++;
            i = IC_SCYTHE;
        }
        float f14 = f10;
        float f15 = f5 / 2.0f;
        float f16 = f14 - f15;
        float f17 = warHud.dp;
        float f18 = f16 - (f17 * 8.0f);
        float f19 = f17 * 11.0f;
        Paint.Align align = Paint.Align.CENTER;
        Canvas canvas2 = canvas;
        int i3 = IC_FIST;
        warHud.text(canvas2, "СНАРЯЖЕНИЕ · на следующее появление", f / 2.0f, f18, f19, ASH, true, align);
        int i4 = 0;
        while (i4 < i3) {
            float f20 = (i4 * (min + f6)) + f8;
            float f21 = f14 + f15;
            warHud.kitRect[i4].set(f20, f16, f20 + min, f21);
            boolean z2 = i4 == warHud.kit;
            warHud.p.setStyle(Paint.Style.FILL);
            warHud.p.setColor(z2 ? -266985432 : -1073083119);
            RectF rectF2 = warHud.kitRect[i4];
            float f22 = warHud.dp;
            canvas2.drawRoundRect(rectF2, f22 * 5.0f, f22 * 5.0f, warHud.p);
            warHud.p.setStyle(Paint.Style.STROKE);
            Paint paint = warHud.p;
            float f23 = warHud.dp;
            if (z2) {
                f23 *= 2.0f;
            }
            paint.setStrokeWidth(f23);
            warHud.p.setColor(z2 ? warHud.accent : LINE);
            if (z2) {
                float f24 = f3;
                warHud.p.setShadowLayer(warHud.dp * 8.0f, f24, f24, warHud.accent);
            }
            RectF rectF3 = warHud.kitRect[i4];
            float f25 = warHud.dp;
            canvas2.drawRoundRect(rectF3, f25 * 5.0f, f25 * 5.0f, warHud.p);
            warHud.p.clearShadowLayer();
            float f26 = f20 + (min / 2.0f);
            int i5 = z ? 14 : 18;
            float f27 = warHud.dp;
            float f28 = (i5 * f27) + f16;
            float f29 = z ? f27 * 8.0f : f27 * 10.0f;
            int i6 = BONE;
            warHud.kitIcon(canvas2, i4, f26, f28, f29, z2 ? warHud.accent : BONE);
            int i7 = i4;
            String str = KIT_NAME[i7];
            float f30 = warHud.dp;
            String fit = warHud.fit(str, f30 * 12.0f, true, min - (f30 * 6.0f));
            int i8 = z ? IC_BOLT : 20;
            float f31 = warHud.dp;
            float f32 = f21 - (i8 * f31);
            float f33 = f31 * 12.0f;
            if (!z2) {
                i6 = ASH;
            }
            warHud.text(canvas, fit, f26, f32, f33, i6, true, Paint.Align.CENTER);
            if (!z) {
                String str2 = KIT_ABOUT[i7];
                float f34 = warHud.dp;
                String fit2 = warHud.fit(str2, f34 * 9.0f, false, min - (f34 * 6.0f));
                float f35 = warHud.dp;
                warHud.text(canvas, fit2, f26, f21 - (7.0f * f35), f35 * 9.0f, ASH, false, Paint.Align.CENTER);
            }
            i4 = i7 + 1;
            f3 = 0.0f;
            i3 = IC_FIST;
            warHud = this;
            canvas2 = canvas;
        }
    }

    private void kitIcon(Canvas canvas, int i, float f, float f2, float f3, int i2) {
        this.p.setColor(i2);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.dp * 1.6f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        if (i == 0) {
            float f4 = f - f3;
            float f5 = f2 - (0.1f * f3);
            canvas.drawLine(f4, f5, f + f3, f5, this.p);
            float f6 = f3 * 0.35f;
            canvas.drawLine(f - (f3 * 0.2f), f5, f - f6, f2 + (f3 * 0.6f), this.p);
            canvas.drawLine(f + (0.25f * f3), f5, f + (f3 * 0.3f), f2 + (0.45f * f3), this.p);
            canvas.drawLine(f4, f5, f - (1.1f * f3), f2 + f6, this.p);
        } else if (i == 1) {
            canvas.drawCircle(f, f2, 0.75f * f3, this.p);
            float f7 = f3 * 0.3f;
            canvas.drawLine(f - f3, f2, f - f7, f2, this.p);
            canvas.drawLine(f + f7, f2, f + f3, f2, this.p);
            canvas.drawLine(f, f2 - f3, f, f2 - f7, this.p);
            canvas.drawLine(f, f2 + f7, f, f2 + f3, this.p);
        } else if (i == 2) {
            for (int i3 = -1; i3 <= 1; i3++) {
                float f8 = (i3 * f3 * 0.6f) + f;
                float f9 = 0.22f * f3;
                float f10 = 0.8f * f3;
                this.rf.set(f8 - f9, f2 - f10, f8 + f9, f2 + f10);
                float f11 = f3 * 0.2f;
                canvas.drawRoundRect(this.rf, f11, f11, this.p);
            }
        } else if (i == 3) {
            shield(canvas, f, f2, f3, i2);
        } else if (i == 4) {
            float f12 = 0.55f * f3;
            this.rf.set(f - f3, f2 - f12, f + f3, f12 + f2);
            canvas.drawOval(this.rf, this.p);
            canvas.drawCircle(f, f2, f3 * 0.3f, this.p);
        }
        this.p.setStrokeCap(Paint.Cap.BUTT);
        this.p.setStyle(Paint.Style.FILL);
    }

    private String colA() {
        return "koltso".equals(this.mode) ? "Выжил" : "serdce".equals(this.mode) ? "Донёс" : "Трофеи";
    }

    private String colB() {
        return "koltso".equals(this.mode) ? "Камень" : "serdce".equals(this.mode) ? "Подобрал" : "Спас";
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v0 */
    /* JADX WARN: Type inference failed for: r15v1, types: [boolean] */
    /* JADX WARN: Type inference failed for: r15v3 */
    private void drawBoard(Canvas canvas, float f, float f2) {
        int i;
        float f3;
        int i2;
        float f4;
        float f5;
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(-939524096);
        canvas.drawRect(0.0f, 0.0f, f, f2, this.p);
        ?? r15 = 1;
        int i3 = 2;
        int i4 = this.myTeam == 2 ? 2 : 1;
        float f6 = this.dp;
        float min = Math.min(420.0f * f6, (f - (f6 * 48.0f)) / 2.0f);
        float f7 = this.dp;
        float f8 = f7 * 40.0f;
        float f9 = f7 * 21.0f;
        String upperCase = modeName(this.mode).toUpperCase(Locale.ROOT);
        int[] iArr = this.score;
        int i5 = 3 - i4;
        String str = upperCase + " · " + iArr[i4] + " : " + iArr[i5];
        float f10 = f / 2.0f;
        float f11 = this.dp;
        text(canvas, str, f10, f8 - (f11 * 12.0f), 18.0f * f11, this.accent, true, Paint.Align.CENTER);
        int i6 = 0;
        while (i6 < i3) {
            int i7 = i6 == 0 ? i4 : i5;
            float f12 = this.dp * 12.0f;
            float f13 = i6 == 0 ? (f10 - f12) - min : f10 + f12;
            int teamColor = teamColor(i7);
            float f14 = f13 + min;
            this.rf.set(f13, f8, f14, (this.dp * 24.0f) + f8);
            this.p.setColor(alpha(teamColor, 0.25f));
            canvas.drawRect(this.rf, this.p);
            String fit = fit(teamName(i7), this.dp * 14.0f, r15, 0.5f * min);
            float f15 = this.dp;
            text(canvas, fit, (f15 * 8.0f) + f13, (f15 * 17.0f) + f8, f15 * 14.0f, teamColor, true, Paint.Align.LEFT);
            float f16 = this.dp;
            int i8 = 4;
            float[] fArr = new float[4];
            fArr[0] = min - (150.0f * f16);
            fArr[r15] = min - (110.0f * f16);
            fArr[i3] = min - (66.0f * f16);
            fArr[3] = min - (f16 * 14.0f);
            String[] strArr = {"У", "С", colA(), colB()};
            int i9 = 0;
            while (i9 < i8) {
                String str2 = strArr[i9];
                float f17 = fArr[i9] + f13;
                float f18 = this.dp;
                text(canvas, str2, f17, (f18 * 17.0f) + f8, f18 * 10.5f, ASH, true, Paint.Align.RIGHT);
                i9++;
                i8 = i8;
                fArr = fArr;
            }
            int i10 = i8;
            float[] fArr2 = fArr;
            ArrayList<Row> arrayList = new ArrayList();
            for (Row row : this.rows) {
                if (row.team == i7) {
                    arrayList.add(row);
                }
            }
            Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.WarHud$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return WarHud.this.m1776lambda$drawBoard$0$rustalkeranomalyWarHud((WarHud.Row) obj, (WarHud.Row) obj2);
                }
            });
            float f19 = (this.dp * 24.0f) + f8 + f9;
            float f20 = f19;
            for (Row row2 : arrayList) {
                if (f20 > f2 - (this.dp * 10.0f)) {
                    break;
                }
                if (row2.me) {
                    this.p.setColor(822083583);
                    float f21 = this.dp;
                    f5 = f14;
                    f3 = f8;
                    i2 = i6;
                    f4 = f13;
                    i = i3;
                    canvas.drawRect(f4, (f20 - f9) + (f21 * 5.0f), f5, (f21 * 5.0f) + f20, this.p);
                } else {
                    i = i3;
                    f3 = f8;
                    i2 = i6;
                    f4 = f13;
                    f5 = f14;
                }
                int i11 = row2.alive ? BONE : ASH;
                String fit2 = fit(row2.name, this.dp * 12.5f, row2.me, fArr2[0] - (this.dp * 30.0f));
                float f22 = this.dp;
                int i12 = i;
                text(canvas, fit2, f4 + (f22 * 8.0f), f20, f22 * 12.5f, i11, row2.me, Paint.Align.LEFT);
                int[] iArr2 = {row2.k, row2.d, row2.a, row2.b};
                int i13 = 0;
                while (i13 < i10) {
                    text(canvas, String.valueOf(iArr2[i13]), fArr2[i13] + f4, f20, this.dp * 12.5f, i13 == i12 ? this.accent : i11, i13 == i12, Paint.Align.RIGHT);
                    i13++;
                }
                f20 += f9;
                f14 = f5;
                i3 = i12;
                i6 = i2;
                f13 = f4;
                f8 = f3;
            }
            i6++;
            i3 = i3;
            f8 = f8;
            r15 = 1;
        }
        float f23 = this.dp;
        text(canvas, "коснитесь, чтобы закрыть", f10, f2 - (12.0f * f23), f23 * 11.0f, ASH, false, Paint.Align.CENTER);
    }

    /* renamed from: lambda$drawBoard$0$ru-stalker-anomaly-WarHud, reason: not valid java name */
    /* synthetic */ int m1776lambda$drawBoard$0$rustalkeranomalyWarHud(Row row, Row row2) {
        return score(row2) - score(row);
    }

    private int score(Row row) {
        int i;
        int i2;
        if ("koltso".equals(this.mode)) {
            i = (row.k * 2) + (row.a * 3);
            i2 = row.b * IC_FIST;
        } else if ("serdce".equals(this.mode)) {
            i = (row.a * 10) + (row.b * 2);
            i2 = row.k;
        } else {
            i = (row.a * 3) + (row.b * 2);
            i2 = row.k;
        }
        return i + i2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r29v0 */
    /* JADX WARN: Type inference failed for: r29v1 */
    /* JADX WARN: Type inference failed for: r29v3 */
    private void drawEnd(Canvas canvas, float f, float f2, long j) {
        String str;
        float f3;
        String str2;
        String str3;
        float f4;
        int i;
        Row row;
        float[] fArr;
        float f5;
        String str4;
        String str5;
        int i2;
        int i3;
        char c;
        float min = Math.min(1.0f, ((j - this.endAt) - 1400) / 600.0f);
        int i4 = this.myTeamRow;
        if (i4 != 0) {
            this.myTeam = i4;
        }
        int i5 = this.myTeam == 2 ? 2 : 1;
        int i6 = this.winner;
        boolean z = false;
        if (i6 == 0) {
            int[] iArr = this.score;
            int i7 = iArr[1];
            int i8 = iArr[2];
            i6 = i7 > i8 ? 1 : i8 > i7 ? 2 : 0;
        }
        boolean z2 = i6 == i5;
        boolean z3 = i6 == 0;
        int i9 = z3 ? BONE : z2 ? -23462 : FOE;
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(alpha(-435878135, min));
        int i10 = i9;
        canvas.drawRect(0.0f, 0.0f, f, f2, this.p);
        float f6 = f / 2.0f;
        this.p.setShader(new RadialGradient(f6, f2 * 0.28f, f * 0.5f, alpha(i10, min * 0.22f), 0, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, f, f2, this.p);
        this.p.setShader(null);
        if (z3) {
            str = null;
        } else {
            str = z2 ? "war_victory" : "war_defeat";
        }
        Bitmap art = art(str);
        if (art != null) {
            float min2 = Math.min(f, f2) * 0.34f;
            float f7 = min2 / 2.0f;
            f3 = 0.24f;
            float f8 = f2 * 0.24f;
            this.tmp.set(f6 - f7, f8 - (0.78f * min2), f6 + f7, f8 + (min2 * 0.22f));
            this.p.setAlpha((int) (200.0f * min));
            canvas.drawBitmap(art, (Rect) null, this.tmp, this.p);
            this.p.setAlpha(255);
        } else {
            f3 = 0.24f;
        }
        float f9 = this.dp * 54.0f;
        this.tp.setLetterSpacing(0.12f);
        if (z3) {
            str2 = "НИЧЬЯ";
        } else {
            str2 = z2 ? "ПОБЕДА" : "ПОРАЖЕНИЕ";
        }
        float f10 = f2 * f3;
        text(canvas, str2, f6, f10, f9, alpha(i10, min), true, Paint.Align.CENTER);
        this.tp.setLetterSpacing(0.0f);
        String teamName = teamName(i5);
        int[] iArr2 = this.score;
        int i11 = 3 - i5;
        String str6 = teamName + "   " + iArr2[i5] + " : " + iArr2[i11] + "   " + teamName(i11);
        float f11 = this.dp;
        text(canvas, str6, f6, (30.0f * f11) + f10, 17.0f * f11, alpha(BONE, min), true, Paint.Align.CENTER);
        String modeName = modeName(this.mode);
        float f12 = this.dp;
        float f13 = 12.0f;
        Canvas canvas2 = canvas;
        text(canvas2, modeName, f6, (50.0f * f12) + f10, f12 * 12.0f, alpha(this.accent, min), true, Paint.Align.CENTER);
        ArrayList arrayList = new ArrayList(this.rows);
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.WarHud$$ExternalSyntheticLambda1
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return WarHud.this.m1777lambda$drawEnd$1$rustalkeranomalyWarHud((WarHud.Row) obj, (WarHud.Row) obj2);
            }
        });
        float f14 = f2 * 0.62f;
        float min3 = Math.min(this.dp * 170.0f, f / 4.0f);
        int[] iArr3 = {1, 0, 2};
        float[] fArr2 = {0.0f, this.dp * 26.0f, 0.0f};
        String[] strArr = {"ЛУЧШИЙ БОЕЦ", "ВТОРОЙ", "ТРЕТИЙ"};
        int i12 = 0;
        for (int i13 = 3; i12 < i13; i13 = 3) {
            int i14 = iArr3[i12];
            if (i14 >= arrayList.size()) {
                i = i12;
                fArr = fArr2;
                f4 = f13;
                c = 2;
            } else {
                Row row2 = (Row) arrayList.get(i14);
                f4 = f13;
                float f15 = this.dp;
                float f16 = min3 / 2.0f;
                float f17 = (f6 + ((i12 - 1) * (min3 + (f15 * f4)))) - f16;
                float f18 = (f14 - (60.0f * f15)) - fArr2[i14 == 0 ? 1 : z];
                this.rf.set(f17, f18, f17 + min3, f14 + (f15 * 34.0f));
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(alpha(-535816160, min));
                RectF rectF = this.rf;
                float f19 = this.dp;
                i = i12;
                canvas2.drawRoundRect(rectF, f19 * 6.0f, f19 * 6.0f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth((i14 == 0 ? 2 : 1) * this.dp);
                this.p.setColor(alpha(i14 == 0 ? -23462 : teamColor(row2.team), min));
                RectF rectF2 = this.rf;
                float f20 = this.dp;
                canvas2.drawRoundRect(rectF2, f20 * 6.0f, f20 * 6.0f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                if (i14 != 0) {
                    row = row2;
                    fArr = fArr2;
                    f5 = f17;
                    str4 = " убийств · ";
                    str5 = " ";
                    i2 = i14;
                    i3 = ASH;
                    c = 2;
                } else {
                    float f21 = this.dp;
                    float f22 = (16.0f * f21) + f18;
                    float f23 = f21 * 9.0f;
                    int alpha = alpha(-23462, min);
                    fArr = fArr2;
                    str5 = " ";
                    str4 = " убийств · ";
                    row = row2;
                    c = 2;
                    f5 = f17;
                    i2 = i14;
                    i3 = ASH;
                    icon(canvas2, IC_CROWN, f17 + f16, f22, f23, alpha, j);
                }
                String str7 = strArr[i2];
                float f24 = f5 + f16;
                int i15 = i2 == 0 ? 38 : 20;
                float f25 = this.dp;
                text(canvas, str7, f24, (i15 * f25) + f18, 10.5f * f25, alpha(i3, min), true, Paint.Align.CENTER);
                String str8 = row.name;
                float f26 = this.dp;
                String fit = fit(str8, f26 * 15.0f, true, min3 - (f26 * f4));
                int i16 = i2 == 0 ? 58 : 40;
                float f27 = this.dp;
                text(canvas, fit, f24, f18 + (i16 * f27), f27 * 15.0f, alpha(teamColor(row.team), min), true, Paint.Align.CENTER);
                String str9 = row.k + str4 + colA().toLowerCase(Locale.ROOT) + str5 + row.a;
                float f28 = this.dp;
                z = false;
                String fit2 = fit(str9, f28 * 11.0f, false, min3 - (f28 * f4));
                float f29 = this.dp;
                text(canvas, fit2, f24, f14 + (22.0f * f29), f29 * 11.0f, alpha(BONE, min), false, Paint.Align.CENTER);
            }
            i12 = i + 1;
            canvas2 = canvas;
            fArr2 = fArr;
            f13 = f4;
        }
        Iterator<Row> it = this.rows.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Row next = it.next();
            if (next.me) {
                String str10 = "Вы: " + next.k + " убийств · " + next.d + " смертей · " + colA().toLowerCase(Locale.ROOT) + " " + next.a + " · " + colB().toLowerCase(Locale.ROOT) + " " + next.b;
                float f30 = this.dp;
                text(canvas, str10, f6, f14 + (64.0f * f30), f30 * 13.0f, alpha(BONE, min), true, Paint.Align.CENTER);
                break;
            }
        }
        Iterator<Row> it2 = this.rows.iterator();
        while (true) {
            if (!it2.hasNext()) {
                str3 = "Итог боя уйдёт в рейтинг онлайн-боёв и войну кланов";
                break;
            }
            Row next2 = it2.next();
            if (next2.name != null && next2.name.startsWith("Боец Зоны")) {
                str3 = "Тренировка против бойцов Зоны — без рейтинга и статистики";
                break;
            }
        }
        String str11 = str3;
        float f31 = this.dp;
        text(canvas, str11, f6, f14 + (84.0f * f31), f31 * 11.0f, alpha(ASH, min), false, Paint.Align.CENTER);
        float f32 = this.dp;
        float f33 = (120.0f * f32) / 2.0f;
        this.endClose.set(f6 - f33, f2 - (52.0f * f32), f33 + f6, f2 - (f32 * 18.0f));
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.dp * 1.5f);
        this.p.setColor(alpha(this.accent, min));
        RectF rectF3 = this.endClose;
        float f34 = this.dp;
        canvas.drawRoundRect(rectF3, f34 * 6.0f, f34 * 6.0f, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float centerY = this.endClose.centerY();
        float f35 = this.dp;
        text(canvas, "ЗАКРЫТЬ", f6, centerY + (5.0f * f35), 14.0f * f35, alpha(BONE, min), true, Paint.Align.CENTER);
    }

    /* renamed from: lambda$drawEnd$1$ru-stalker-anomaly-WarHud, reason: not valid java name */
    /* synthetic */ int m1777lambda$drawEnd$1$rustalkeranomalyWarHud(Row row, Row row2) {
        return score(row2) - score(row);
    }
}
