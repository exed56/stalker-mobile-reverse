package ru.stalker.cop;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.security.SecureRandom;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TimeZone;
import java.util.TreeSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.cop.DownloadService;
import ru.stalker.cop.ModelView;
import ru.stalker.cop.MpHq;
import ru.stalker.cop.MpLobby;
import ru.stalker.cop.ShopApi;
import ru.stalker.cop.SkinView3D;

/* loaded from: classes.dex */
final class MpLobby {
    static final int ACC = -1754834;
    static final int ACC_DARK = -5235180;
    static final int ACC_HI = -38323;
    static final int ACC_ICON = -796204;
    static final int ACC_TEXT = -802117;
    private static final long BOTS_AFTER_MS = 15000;
    static final int DIM = -6641746;
    private static final long FIND_MS = 7000;
    static final int GOLD = -871885;
    static final int GREEN = -11740828;
    static final int ICE = -1511694;
    private static final long LAUNCH_GUARD_MS = 30000;
    static final int PANEL_BOTTOM = -268040698;
    static final int PANEL_TOP = -435352564;
    private static final String PREF_CHECKED = "mp_checked";
    private static final String PREF_MAP = "mp_map_";
    private static final String PREF_RESULT = "mp_result_seen";
    static final String PREF_SKIN = "mp_skin";
    private static final String PREF_TYPE = "mp_type";
    private static final long QUEUE_ANY_MS = 10000;
    static final int RED = -1754834;
    static final int RED_HI = -38323;
    private static final String RELAY_HOST = "5.181.108.174";
    private static final int RELAY_PORT = 5450;
    private static final int TAB_CUSTOM = 1;
    private static final int TAB_FIGHT = 0;
    private static final int TAB_FRIENDS = 4;
    private static final int TAB_GEAR = 3;
    private static final int TAB_TOP = 2;
    private static final long WAIT_HOST_MS = 150000;
    private final ImageView bg;
    private FrameLayout cardLayer;
    private Plate change;
    private JSONObject coop;
    private final Context ctx;
    private View fightRight;
    private MpHq.FighterPlate fighter;
    private Plate go;
    private ModelView hero;
    private View heroBox;
    private boolean heroFailed;
    private TextView heroName;
    private boolean heroNoGame;
    private String heroSkin;
    private final Host host;
    private JSONObject hq;
    private final FrameLayout hub;
    private long launchedAt;
    private MpHq.LiveTicker liveTicker;
    private int logSeq;
    private MapCard mapCard;
    private JSONObject me;
    private Plate modeHead;
    private final FrameLayout modes;
    private TextView onlineText;
    private LinearLayout partyList;
    private final SharedPreferences prefs;
    private boolean queueOwn;
    private long queueSince;
    private boolean queued;
    private Radar radar;
    private final FrameLayout root;
    private final FrameLayout search;
    private String searchRoom;
    private int searchSeq;
    private long searchStart;
    private TextView searchTime;
    private TextView searchTitle;
    private boolean searching;
    private TextView serverText;
    private SkinView3D skin3d;
    private JSONArray skinCatalog;
    private final FrameLayout stage;
    private final FrameLayout tabBody;
    private ScrollView tabScroll;
    private final TextView toast;
    private final TopBar top;
    private boolean topAll;
    private MpHq.TopStrip topStrip;
    private String type;
    private boolean visible;
    private ModelView vitrina;
    private long waitHostSince;
    static final Typeface COND = CopHome.COND;
    static final Typeface COND_REG = CopHome.COND_REG;
    private static final String[] TAB_NAMES = {"Бой", "Свои бои", "Рейтинг", "Снаряжение", "Друзья"};
    private static final int[] TAB_ICONS = {0, 1, 2, 3, 4};
    private static final Map<Integer, Bitmap> BITMAPS = new HashMap();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final StringBuilder log = new StringBuilder();
    private final String session = String.format(Locale.ROOT, "%016x", Long.valueOf(new SecureRandom().nextLong()));
    private long balance = -1;
    private final Set<String> ownedSkins = new HashSet();
    private int builtTab = -1;
    private String builtKey = "";
    private int online = -1;
    private int ping = -1;
    private int tab = 0;
    private final Plate[] menu = new Plate[TAB_NAMES.length];
    private final List<ModeCard> cards = new ArrayList();
    private final List<CheckRow> checks = new ArrayList();
    private final Runnable poll = new Runnable() { // from class: ru.stalker.cop.MpLobby.1
        @Override // java.lang.Runnable
        public void run() {
            if (MpLobby.this.visible) {
                if (!MpLobby.this.searching) {
                    MpLobby.this.refresh();
                }
                MpLobby.this.ui.postDelayed(this, MpLobby.BOTS_AFTER_MS);
            }
        }
    };
    private final Runnable clock = new Runnable() { // from class: ru.stalker.cop.MpLobby.3
        @Override // java.lang.Runnable
        public void run() {
            if (MpLobby.this.searching) {
                long elapsedRealtime = (SystemClock.elapsedRealtime() - MpLobby.this.searchStart) / 1000;
                MpLobby.this.searchTime.setText(String.format(Locale.ROOT, "%02d:%02d", Long.valueOf(elapsedRealtime / 60), Long.valueOf(elapsedRealtime % 60)));
                MpLobby.this.ui.postDelayed(this, 250L);
            }
        }
    };
    private final Runnable hideToast = new AnonymousClass5();

    /* JADX INFO: Access modifiers changed from: private */
    interface Done {
        void done(ShopApi.Reply reply);
    }

    interface Host {
        void back();

        File gameDir();

        void openSettings();

        void openSocial();

        void openTopup();

        File shopDir();

        String startCoop(JSONObject jSONObject, String str);

        void startMpDownload(List<String> list);
    }

    static /* synthetic */ void lambda$cancelSearch$68(ShopApi.Reply reply) {
    }

    static /* synthetic */ void lambda$launchMine$62(ShopApi.Reply reply) {
    }

    static /* synthetic */ void lambda$launchMine$65(ShopApi.Reply reply) {
    }

    static int tint(int i, int i2) {
        return (i & 16777215) | (i2 << 24);
    }

    MpLobby(Context context, Host host, SharedPreferences sharedPreferences) {
        this.ctx = context;
        this.host = host;
        this.prefs = sharedPreferences;
        String string = sharedPreferences.getString(PREF_TYPE, GameFiles.MP_TYPES[0][0]);
        this.type = string;
        if (GameFiles.mpTypeName(string) == null) {
            this.type = GameFiles.MP_TYPES[0][0];
        }
        FrameLayout frameLayout = new FrameLayout(context);
        this.root = frameLayout;
        frameLayout.setBackgroundColor(-16448508);
        frameLayout.setClickable(true);
        ImageView imageView = new ImageView(context);
        this.bg = imageView;
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        frameLayout.addView(imageView, match());
        View view = new View(context);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-1341848829, 805634819, 268763907, -2147155197}));
        frameLayout.addView(view, match());
        FrameLayout frameLayout2 = new FrameLayout(context);
        this.stage = frameLayout2;
        frameLayout2.setClipChildren(false);
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(px(800.0f), px(400.0f), 17));
        FrameLayout screen = screen();
        this.hub = screen;
        this.modes = screen();
        this.search = screen();
        this.tabBody = new FrameLayout(context);
        this.top = new TopBar(context);
        buildHub();
        buildModes();
        buildSearch();
        TextView label = CopHome.label(context, "", 12.0f, ICE, COND, 0.04f);
        this.toast = label;
        label.setGravity(17);
        label.setPadding(px(16.0f), px(9.0f), px(16.0f), px(10.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-267383282);
        gradientDrawable.setStroke(px(1.0f), -1754834);
        label.setBackground(gradientDrawable);
        label.setVisibility(8);
        label.setMaxWidth(px(560.0f));
        frameLayout.addView(label, new FrameLayout.LayoutParams(-2, -2, 81));
        ((FrameLayout.LayoutParams) label.getLayoutParams()).bottomMargin = px(18.0f);
        show(screen);
    }

    View view() {
        return this.root;
    }

    void onShow() {
        this.visible = true;
        this.launchedAt = 0L;
        SocialApi.init(this.ctx, this.host.shopDir());
        JSONObject jSONObject = this.me;
        String optString = jSONObject != null ? jSONObject.optString("nick") : "пока не загружен";
        String str = this.host.gameDir() != null ? "есть" : "НЕТ";
        String str2 = this.type;
        log("лобби открыто: профиль " + optString + ", игра " + str + ", режим " + str2 + ", карта " + map(str2) + (have(map(this.type)) ? "" : " (нет в копии)"));
        refresh();
        measurePing();
        this.ui.removeCallbacks(this.poll);
        this.ui.postDelayed(this.poll, BOTS_AFTER_MS);
    }

    void openSection(String str) {
        final int indexOf = Arrays.asList("fight", "custom", "top", "gear", "friends").indexOf(str);
        if (indexOf >= 0) {
            this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda61
                @Override // java.lang.Runnable
                public final void run() {
                    MpLobby.this.m2683lambda$openSection$0$rustalkercopMpLobby(indexOf);
                }
            });
        }
    }

    void onHide() {
        this.visible = false;
        this.ui.removeCallbacks(this.poll);
        if (this.searching) {
            cancelSearch(false);
        }
        log("лобби закрыто");
        flushLog("выход из лобби");
    }

    boolean back() {
        SkinView3D skinView3D = this.skin3d;
        if (skinView3D != null) {
            return skinView3D.back();
        }
        if (this.cardLayer != null) {
            closeCard();
            return true;
        }
        if (this.searching) {
            cancelSearch(true);
            return true;
        }
        if (this.modes.getVisibility() == 0 || this.search.getVisibility() == 0) {
            show(this.hub);
            return true;
        }
        if (this.tab == 0) {
            return false;
        }
        m2683lambda$openSection$0$rustalkercopMpLobby(0);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refresh() {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2693lambda$refresh$5$rustalkercopMpLobby();
            }
        });
    }

    /* renamed from: lambda$refresh$5$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2693lambda$refresh$5$rustalkercopMpLobby() {
        JSONObject jSONObject;
        final JSONObject jSONObject2;
        final JSONObject jSONObject3;
        JSONObject jSONObject4;
        JSONObject jSONObject5 = null;
        long j = -1;
        int i = -1;
        try {
            ShopApi.Reply reply = SocialApi.get("me?id=" + SocialApi.id(this.ctx));
            if (reply.body != null) {
                jSONObject4 = reply.ok() ? reply.body.optJSONObject("profile") : null;
                try {
                    JSONObject optJSONObject = reply.body.optJSONObject("counters");
                    i = optJSONObject != null ? optJSONObject.optInt("online", -1) : reply.body.optInt("online", -1);
                } catch (Exception e) {
                    e = e;
                    jSONObject = jSONObject5;
                    jSONObject5 = jSONObject4;
                    log("обновление: " + String.valueOf(e));
                    jSONObject2 = jSONObject;
                    jSONObject3 = jSONObject5;
                    final long j2 = j;
                    final int i2 = i;
                    this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda26
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m2692lambda$refresh$4$rustalkercopMpLobby(jSONObject3, jSONObject2, j2, i2);
                        }
                    });
                }
            } else {
                jSONObject4 = null;
            }
            ShopApi.Reply reply2 = ShopApi.get(this.host.shopDir(), "wallet?w=" + ShopApi.wallet(this.ctx));
            if (reply2.ok()) {
                j = reply2.body.optLong("balance", -1L);
                JSONArray optJSONArray = reply2.body.optJSONArray("skins");
                if (optJSONArray != null) {
                    final HashSet hashSet = new HashSet();
                    for (int i3 = 0; i3 < optJSONArray.length(); i3++) {
                        hashSet.add(optJSONArray.optString(i3));
                    }
                    this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda23
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m2689lambda$refresh$1$rustalkercopMpLobby(hashSet);
                        }
                    });
                }
            }
            if (this.skinCatalog == null) {
                ShopApi.Reply reply3 = ShopApi.get(this.host.shopDir(), "prices");
                if (reply3.ok() && reply3.body.optJSONArray("skins") != null) {
                    final JSONArray optJSONArray2 = reply3.body.optJSONArray("skins");
                    this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda24
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m2690lambda$refresh$2$rustalkercopMpLobby(optJSONArray2);
                        }
                    });
                }
            }
            if (jSONObject4 != null) {
                ShopApi.Reply reply4 = SocialApi.get("coop?me=" + jSONObject4.optString("id") + "&g=cop");
                if (reply4.ok()) {
                    jSONObject5 = reply4.body;
                }
            }
            ShopApi.Reply reply5 = SocialApi.get("mp?v=hq&g=cop" + (jSONObject4 != null ? "&me=" + jSONObject4.optString("id") : ""));
            if (reply5.ok()) {
                final JSONObject jSONObject6 = reply5.body;
                this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m2691lambda$refresh$3$rustalkercopMpLobby(jSONObject6);
                    }
                });
            }
            jSONObject2 = jSONObject5;
            jSONObject3 = jSONObject4;
        } catch (Exception e2) {
            e = e2;
            jSONObject = null;
        }
        final long j22 = j;
        final int i22 = i;
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2692lambda$refresh$4$rustalkercopMpLobby(jSONObject3, jSONObject2, j22, i22);
            }
        });
    }

    /* renamed from: lambda$refresh$1$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2689lambda$refresh$1$rustalkercopMpLobby(Set set) {
        this.ownedSkins.clear();
        this.ownedSkins.addAll(set);
    }

    /* renamed from: lambda$refresh$2$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2690lambda$refresh$2$rustalkercopMpLobby(JSONArray jSONArray) {
        this.skinCatalog = jSONArray;
    }

    /* renamed from: lambda$refresh$3$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2691lambda$refresh$3$rustalkercopMpLobby(JSONObject jSONObject) {
        this.hq = jSONObject;
    }

    /* renamed from: lambda$refresh$4$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2692lambda$refresh$4$rustalkercopMpLobby(JSONObject jSONObject, JSONObject jSONObject2, long j, int i) {
        if (jSONObject != null) {
            this.me = jSONObject;
        }
        if (jSONObject2 != null) {
            this.coop = jSONObject2;
        }
        if (j >= 0) {
            this.balance = j;
        }
        if (i >= 0) {
            this.online = i;
        }
        bindData();
    }

    private void measurePing() {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2682lambda$measurePing$7$rustalkercopMpLobby();
            }
        });
    }

    /* renamed from: lambda$measurePing$7$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2682lambda$measurePing$7$rustalkercopMpLobby() {
        final long j = Long.MAX_VALUE;
        for (int i = 0; i < 3; i++) {
            long elapsedRealtime = SystemClock.elapsedRealtime();
            try {
                Socket socket = new Socket();
                try {
                    socket.connect(new InetSocketAddress(RELAY_HOST, RELAY_PORT), 2500);
                    j = Math.min(j, SystemClock.elapsedRealtime() - elapsedRealtime);
                    socket.close();
                } catch (Throwable th) {
                    try {
                        socket.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Exception unused) {
                continue;
            }
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda44
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2681lambda$measurePing$6$rustalkercopMpLobby(j);
            }
        });
    }

    /* renamed from: lambda$measurePing$6$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2681lambda$measurePing$6$rustalkercopMpLobby(long j) {
        String str;
        int i = j == Long.MAX_VALUE ? -1 : (int) j;
        this.ping = i;
        if (i < 0) {
            str = "НЕТ СВЯЗИ";
        } else {
            str = i + " мс";
        }
        log("пинг до пересылки 5.181.108.174:5450: " + str);
        bindServer();
    }

    private void bindData() {
        this.top.bind(this.me, this.balance);
        refreshHero();
        bindHq();
        String map = map(this.type);
        this.modeHead.title = GameFiles.mpTypeName(this.type).toUpperCase(SocialViews.RU);
        this.modeHead.invalidate();
        this.mapCard.set(modeArt(this.type), GameFiles.dmMapName(map).toUpperCase(SocialViews.RU), !have(map));
        if (this.online >= 0) {
            SpannableString spannableString = new SpannableString("●  " + this.online + " В СЕТИ");
            spannableString.setSpan(new ForegroundColorSpan(GREEN), 0, 1, 0);
            this.onlineText.setText(spannableString);
        } else {
            this.onlineText.setText("");
        }
        for (ModeCard modeCard : this.cards) {
            modeCard.selected = modeCard.type.equals(this.type);
            modeCard.count = playersIn(modeCard.type);
            modeCard.invalidate();
        }
        bindParty();
        int i = this.tab;
        if (i == 0 || tabKey(i).equals(this.builtKey)) {
            return;
        }
        buildTab(this.tab);
    }

    private void bindHq() {
        JSONObject jSONObject = this.hq;
        JSONObject optJSONObject = (jSONObject == null || jSONObject.optJSONObject("me") == null) ? this.me : this.hq.optJSONObject("me");
        this.fighter.me = optJSONObject;
        MpHq.FighterPlate fighterPlate = this.fighter;
        JSONObject jSONObject2 = this.hq;
        fighterPlate.week = jSONObject2 == null ? null : jSONObject2.optJSONObject("myWeek");
        this.fighter.setVisibility((this.hq == null && this.me == null) ? 8 : 0);
        this.fighter.invalidate();
        MpHq.TopStrip topStrip = this.topStrip;
        JSONObject jSONObject3 = this.hq;
        topStrip.top = jSONObject3 == null ? null : jSONObject3.optJSONArray("top");
        this.topStrip.setVisibility(this.hq != null ? 0 : 8);
        this.topStrip.invalidate();
        MpHq.LiveTicker liveTicker = this.liveTicker;
        JSONObject jSONObject4 = this.hq;
        liveTicker.live = jSONObject4 != null ? jSONObject4.optJSONArray("live") : null;
        MpHq.LiveTicker liveTicker2 = this.liveTicker;
        JSONObject jSONObject5 = this.hq;
        liveTicker2.fighting = jSONObject5 == null ? 0 : jSONObject5.optInt("fighting");
        this.liveTicker.setVisibility(this.hq != null ? 0 : 8);
        this.liveTicker.invalidate();
        this.top.bindRank(optJSONObject);
        showResultOnce();
    }

    private void showResultOnce() {
        JSONObject jSONObject = this.hq;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("last");
        JSONObject jSONObject2 = this.hq;
        JSONObject optJSONObject2 = jSONObject2 != null ? jSONObject2.optJSONObject("me") : null;
        if (optJSONObject == null || optJSONObject2 == null || optJSONObject2.optJSONObject("mp") == null || this.cardLayer != null || this.searching) {
            return;
        }
        long optLong = optJSONObject.optLong("at");
        if (optLong <= this.prefs.getLong(PREF_RESULT, 0L) || System.currentTimeMillis() - optLong > 1800000) {
            return;
        }
        this.prefs.edit().putLong(PREF_RESULT, optLong).apply();
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackgroundColor(-268106748);
        frameLayout.setClickable(true);
        this.cardLayer = frameLayout;
        this.root.addView(frameLayout, match());
        FrameLayout frameLayout2 = new FrameLayout(this.ctx);
        frameLayout2.setClipChildren(false);
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(px(800.0f), px(400.0f), 17));
        Panel panel = new Panel(this.ctx);
        CopHome.put(frameLayout2, panel, 120.0f, 30.0f, 560.0f, 340.0f);
        TextView fit = fit(CopHome.label(this.ctx, "ИТОГИ БОЯ", 10.0f, ACC_TEXT, COND, 0.3f));
        fit.setGravity(17);
        CopHome.put(panel, fit, 0.0f, 8.0f, 560.0f, 16.0f);
        CopHome.put(panel, new MpHq.ResultView(this.ctx, optJSONObject, optJSONObject2.optJSONObject("mp").optLong("points")), 0.0f, 18.0f, 560.0f, 262.0f);
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_go, "ЕЩЁ БОЙ  ›");
        plate.textSp = 15.0f;
        final String optString = GameFiles.mpTypeName(optJSONObject.optString("mode")) != null ? optJSONObject.optString("mode") : this.type;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda52
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2699lambda$showResultOnce$8$rustalkercopMpLobby(optString, view);
            }
        });
        CopHome.put(panel, plate, 300.0f, 282.0f, 230.0f, 48.0f);
        Plate plate2 = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, "ЗАКРЫТЬ");
        plate2.textSp = 12.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda53
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2700lambda$showResultOnce$9$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(panel, plate2, 40.0f, 290.0f, 160.0f, 34.0f);
        frameLayout.setAlpha(0.0f);
        frameLayout.animate().alpha(1.0f).setDuration(220L).start();
    }

    /* renamed from: lambda$showResultOnce$8$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2699lambda$showResultOnce$8$rustalkercopMpLobby(String str, View view) {
        closeCard();
        startSearch(Collections.singleton(str));
    }

    /* renamed from: lambda$showResultOnce$9$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2700lambda$showResultOnce$9$rustalkercopMpLobby(View view) {
        closeCard();
    }

    private void bindServer() {
        String str;
        TextView textView = this.serverText;
        if (textView != null) {
            int i = this.ping;
            if (i > 0) {
                str = " · " + i + " МС";
            } else {
                str = "";
            }
            textView.setText("СЕРВЕР: ПЕТЕРБУРГ" + str);
        }
    }

    private int playersIn(String str) {
        JSONObject jSONObject = this.coop;
        if (jSONObject == null) {
            return 0;
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("open");
        int i = 0;
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            if (optJSONObject != null && str.equals(typeOf(optJSONObject.optString("mode")))) {
                i += optJSONObject.optInt("size", 1);
            }
        }
        JSONObject optJSONObject2 = this.coop.optJSONObject("mine");
        return (optJSONObject2 == null || !str.equals(typeOf(optJSONObject2.optString("mode")))) ? i : i + optJSONObject2.optInt("size", 1);
    }

    private static String typeOf(String str) {
        int indexOf = str == null ? -1 : str.indexOf(58);
        if (indexOf <= 0) {
            return null;
        }
        int i = indexOf + 1;
        if (str.startsWith("mp_", i) || GameFiles.isSpArena(str.substring(i))) {
            return str.substring(0, indexOf);
        }
        return null;
    }

    private List<String> maps(String str) {
        return GameFiles.mpMapsAll(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean have(String str) {
        return GameFiles.dmMapExists(this.host.gameDir(), str);
    }

    private String map(String str) {
        List<String> maps = maps(str);
        String string = this.prefs.getString(PREF_MAP + str, null);
        if (string != null && maps.contains(string)) {
            return string;
        }
        for (String str2 : maps) {
            if (have(str2) && !GameFiles.isSpArena(str2)) {
                return str2;
            }
        }
        return maps.isEmpty() ? "mp_pool" : maps.get(0);
    }

    private int modeArt(String str) {
        str.hashCode();
        switch (str) {
            case "ah":
                return ru.stalker.soc.R.drawable.cop__lb_mode3;
            case "cta":
                return ru.stalker.soc.R.drawable.cop__h_hero2;
            case "tdm":
                return ru.stalker.soc.R.drawable.cop__h_hero3;
            default:
                return ru.stalker.soc.R.drawable.cop__h_hero1;
        }
    }

    private void buildHub() {
        this.stage.addView(this.hub, match());
        final int i = 0;
        while (true) {
            String[] strArr = TAB_NAMES;
            if (i >= strArr.length) {
                break;
            }
            Plate plate = new Plate(this.ctx, i == 0 ? ru.stalker.soc.R.drawable.cop__lb_menu_on : ru.stalker.soc.R.drawable.cop__lb_menu_off, strArr[i].toUpperCase(SocialViews.RU));
            plate.icon = TAB_ICONS[i];
            plate.textSp = 13.5f;
            plate.align = 8388611;
            plate.textLeft = 0.3f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda64
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2644lambda$buildHub$10$rustalkercopMpLobby(i, view);
                }
            });
            this.menu[i] = plate;
            CopHome.put(this.hub, plate, -6.0f, (i * 44) + 52, 178.0f, 40.0f);
            i++;
        }
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setClipChildren(false);
        this.fightRight = frameLayout;
        Context context = this.ctx;
        Host host = this.host;
        Objects.requireNonNull(host);
        ModelView modelView = new ModelView(context, new MpLobby$$ExternalSyntheticLambda27(host));
        this.hero = modelView;
        modelView.transparent = true;
        this.hero.fps = 30;
        this.hero.weapon = 3;
        ModelView modelView2 = this.hero;
        modelView2.yaw = 28.0f;
        modelView2.baseYaw = 28.0f;
        this.hero.setListener(new ModelView.Listener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda67
            @Override // ru.stalker.cop.ModelView.Listener
            public final void shown(String str) {
                MpLobby.this.m2645lambda$buildHub$11$rustalkercopMpLobby(str);
            }
        });
        this.hero.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda68
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2646lambda$buildHub$12$rustalkercopMpLobby(view);
            }
        });
        if (!this.hero.supported()) {
            this.heroFailed = true;
        }
        CopHome.put(frameLayout, this.hero, 172.0f, 40.0f, 336.0f, 286.0f);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        Context context2 = this.ctx;
        Typeface typeface = COND;
        linearLayout.addView(fit(CopHome.label(context2, "ТВОЙ БОЕЦ", 9.5f, DIM, typeface, 0.26f)));
        TextView fit = fit(CopHome.label(this.ctx, "", 17.0f, ICE, typeface, 0.06f));
        this.heroName = fit;
        fit.setShadowLayer(px(4.0f), 0.0f, 0.0f, -16777216);
        linearLayout.addView(this.heroName);
        Plate plate2 = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, "СМЕНИТЬ ФОРМУ  ›");
        plate2.textSp = 9.5f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda69
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2647lambda$buildHub$13$rustalkercopMpLobby(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(118.0f), px(24.0f));
        layoutParams.topMargin = px(3.0f);
        linearLayout.addView(plate2, layoutParams);
        this.heroBox = linearLayout;
        if (this.heroFailed) {
            this.hero.setVisibility(8);
            linearLayout.setVisibility(8);
        }
        CopHome.put(frameLayout, linearLayout, 192.0f, 54.0f, 150.0f, 70.0f);
        Plate plate3 = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_mode_head, "");
        this.modeHead = plate3;
        plate3.textSp = 17.0f;
        this.modeHead.align = 8388611;
        this.modeHead.textLeft = 0.08f;
        this.modeHead.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda70
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2648lambda$buildHub$14$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(frameLayout, this.modeHead, 516.0f, 58.0f, 278.0f, 46.0f);
        MapCard mapCard = new MapCard(this.ctx);
        this.mapCard = mapCard;
        mapCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda71
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2649lambda$buildHub$15$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(frameLayout, this.mapCard, 500.0f, 110.0f, 294.0f, 96.0f);
        Plate plate4 = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, "СМЕНИТЬ  ›");
        this.change = plate4;
        plate4.textSp = 10.0f;
        this.change.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda72
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2650lambda$buildHub$16$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(frameLayout, this.change, 694.0f, 176.0f, 92.0f, 24.0f);
        Plate plate5 = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_go, "В БОЙ  ›");
        this.go = plate5;
        plate5.textSp = 34.0f;
        this.go.sub = "БЫСТРЫЙ ПОИСК";
        this.go.italic = true;
        this.go.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda73
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2651lambda$buildHub$17$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(frameLayout, this.go, 508.0f, 222.0f, 288.0f, 82.0f);
        TextView fit2 = fit(CopHome.label(this.ctx, "", 10.5f, ICE, typeface, 0.1f));
        this.onlineText = fit2;
        fit2.setGravity(8388629);
        CopHome.put(frameLayout, this.onlineText, 590.0f, 310.0f, 200.0f, 18.0f);
        MpHq.TopStrip topStrip = new MpHq.TopStrip(this.ctx);
        this.topStrip = topStrip;
        topStrip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda74
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2652lambda$buildHub$18$rustalkercopMpLobby(view);
            }
        });
        this.topStrip.setVisibility(8);
        CopHome.put(frameLayout, this.topStrip, 196.0f, 326.0f, 296.0f, 68.0f);
        MpHq.LiveTicker liveTicker = new MpHq.LiveTicker(this.ctx);
        this.liveTicker = liveTicker;
        liveTicker.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda65
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2653lambda$buildHub$19$rustalkercopMpLobby(view);
            }
        });
        this.liveTicker.setVisibility(8);
        CopHome.put(frameLayout, this.liveTicker, 500.0f, 334.0f, 294.0f, 52.0f);
        this.hub.addView(frameLayout, match());
        MpHq.FighterPlate fighterPlate = new MpHq.FighterPlate(this.ctx);
        this.fighter = fighterPlate;
        fighterPlate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda66
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2654lambda$buildHub$20$rustalkercopMpLobby(view);
            }
        });
        this.fighter.setVisibility(8);
        CopHome.put(this.hub, this.fighter, 4.0f, 278.0f, 170.0f, 116.0f);
        this.hub.addView(this.tabBody, match());
        this.tabBody.setVisibility(8);
    }

    /* renamed from: lambda$buildHub$10$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2644lambda$buildHub$10$rustalkercopMpLobby(int i, View view) {
        m2683lambda$openSection$0$rustalkercopMpLobby(i);
    }

    /* renamed from: lambda$buildHub$11$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2645lambda$buildHub$11$rustalkercopMpLobby(String str) {
        if (str == null) {
            return;
        }
        this.heroFailed = true;
        this.heroNoGame = this.host.gameDir() == null;
        this.hero.setVisibility(8);
        this.heroBox.setVisibility(8);
        if (this.tab == 0 && this.hub.getVisibility() == 0) {
            this.bg.setImageResource(ru.stalker.soc.R.drawable.cop__lb_bg);
        }
    }

    /* renamed from: lambda$buildHub$12$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2646lambda$buildHub$12$rustalkercopMpLobby(View view) {
        openWorn3D();
    }

    /* renamed from: lambda$buildHub$13$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2647lambda$buildHub$13$rustalkercopMpLobby(View view) {
        m2683lambda$openSection$0$rustalkercopMpLobby(3);
    }

    /* renamed from: lambda$buildHub$14$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2648lambda$buildHub$14$rustalkercopMpLobby(View view) {
        show(this.modes);
    }

    /* renamed from: lambda$buildHub$15$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2649lambda$buildHub$15$rustalkercopMpLobby(View view) {
        pickMap();
    }

    /* renamed from: lambda$buildHub$16$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2650lambda$buildHub$16$rustalkercopMpLobby(View view) {
        pickMap();
    }

    /* renamed from: lambda$buildHub$17$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2651lambda$buildHub$17$rustalkercopMpLobby(View view) {
        startSearch(Collections.singleton(this.type));
    }

    /* renamed from: lambda$buildHub$18$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2652lambda$buildHub$18$rustalkercopMpLobby(View view) {
        m2683lambda$openSection$0$rustalkercopMpLobby(2);
    }

    /* renamed from: lambda$buildHub$19$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2653lambda$buildHub$19$rustalkercopMpLobby(View view) {
        m2683lambda$openSection$0$rustalkercopMpLobby(1);
    }

    /* renamed from: lambda$buildHub$20$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2654lambda$buildHub$20$rustalkercopMpLobby(View view) {
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            showCard(jSONObject.optString("id"), this.fighter.me);
        } else {
            this.host.openSocial();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: selectTab, reason: merged with bridge method [inline-methods] */
    public void m2683lambda$openSection$0$rustalkercopMpLobby(int i) {
        this.tab = i;
        int i2 = 0;
        while (true) {
            Plate[] plateArr = this.menu;
            if (i2 >= plateArr.length) {
                break;
            }
            plateArr[i2].setImage(i2 == i ? ru.stalker.soc.R.drawable.cop__lb_menu_on : ru.stalker.soc.R.drawable.cop__lb_menu_off);
            this.menu[i2].invalidate();
            i2++;
        }
        if (i == 0) {
            this.tabBody.setVisibility(8);
            this.fightRight.setVisibility(0);
            this.bg.setImageResource(hubBg());
        } else {
            this.fightRight.setVisibility(8);
            this.tabBody.setVisibility(0);
            buildTab(i);
        }
    }

    private String tabKey(int i) {
        if (i == 1) {
            boolean z = this.me != null;
            JSONObject jSONObject = this.coop;
            String valueOf = jSONObject == null ? "" : String.valueOf(jSONObject.optJSONArray("open"));
            JSONObject jSONObject2 = this.hq;
            return i + "|" + z + "|" + valueOf + "|" + (jSONObject2 != null ? String.valueOf(jSONObject2.optJSONArray("live")) : "");
        }
        if (i == 3) {
            return i + "|" + (this.me != null) + "|" + this.balance + "|" + String.valueOf(new TreeSet(this.ownedSkins)) + "|" + (this.skinCatalog != null) + "|" + this.prefs.getString(PREF_SKIN, "");
        }
        return i + "|" + (this.me != null);
    }

    private void buildTab(int i) {
        ScrollView scrollView = this.tabScroll;
        final int scrollY = (scrollView == null || this.builtTab != i) ? 0 : scrollView.getScrollY();
        this.builtTab = i;
        this.builtKey = tabKey(i);
        this.tabBody.removeAllViews();
        Panel panel = new Panel(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(18.0f), px(12.0f), px(18.0f), px(12.0f));
        panel.addView(linearLayout, match());
        CopHome.put(this.tabBody, panel, 196.0f, 52.0f, 590.0f, 300.0f);
        linearLayout.addView(fit(CopHome.label(this.ctx, TAB_NAMES[i].toUpperCase(SocialViews.RU), 18.0f, ICE, COND, 0.12f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        final ScrollView scrollView2 = new ScrollView(this.ctx);
        scrollView2.setVerticalScrollBarEnabled(false);
        scrollView2.setVerticalFadingEdgeEnabled(true);
        scrollView2.setFadingEdgeLength(px(34.0f));
        scrollView2.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(scrollView2, layoutParams);
        this.tabScroll = scrollView2;
        if (scrollY > 0) {
            scrollView2.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    scrollView2.scrollTo(0, scrollY);
                }
            });
        }
        if (this.me == null) {
            linearLayout2.addView(note("Чтобы сражаться в сети, заведите сталкера — профиль общий с «Сталкерами»: ник, портрет и уровень."));
            linearLayout2.addView(action("СОЗДАТЬ СТАЛКЕРА", new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2660lambda$buildTab$22$rustalkercopMpLobby(view);
                }
            }));
            return;
        }
        if (i == 1) {
            buildCustom(linearLayout2);
            return;
        }
        if (i == 2) {
            buildTop(linearLayout2);
        } else if (i == 3) {
            buildGear(linearLayout2);
        } else {
            if (i != 4) {
                return;
            }
            buildFriends(linearLayout2);
        }
    }

    /* renamed from: lambda$buildTab$22$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2660lambda$buildTab$22$rustalkercopMpLobby(View view) {
        this.host.openSocial();
    }

    private void buildCustom(LinearLayout linearLayout) {
        JSONObject jSONObject = this.hq;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("live");
        if (optJSONArray != null && optJSONArray.length() > 0) {
            linearLayout.addView(header("СЕЙЧАС В БОЮ"));
            for (int i = 0; i < optJSONArray.length(); i++) {
                linearLayout.addView(liveRow(optJSONArray.optJSONObject(i)));
            }
            linearLayout.addView(header("ОТКРЫТЫЕ БОИ"));
        }
        linearLayout.addView(action("СОБРАТЬ БОЙ · " + GameFiles.mpTypeName(this.type).toUpperCase(SocialViews.RU) + " · " + GameFiles.dmMapName(map(this.type)).toUpperCase(SocialViews.RU), new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2638lambda$buildCustom$23$rustalkercopMpLobby(view);
            }
        }));
        JSONObject jSONObject2 = this.coop;
        JSONArray optJSONArray2 = jSONObject2 == null ? null : jSONObject2.optJSONArray("open");
        int i2 = 0;
        for (int i3 = 0; optJSONArray2 != null && i3 < optJSONArray2.length(); i3++) {
            final JSONObject optJSONObject = optJSONArray2.optJSONObject(i3);
            String typeOf = optJSONObject == null ? null : typeOf(optJSONObject.optString("mode"));
            if (typeOf != null) {
                int i4 = i2 + 1;
                String substring = optJSONObject.optString("mode").substring(typeOf.length() + 1);
                String mpTypeName = GameFiles.mpTypeName(typeOf);
                String dmMapName = GameFiles.dmMapName(substring);
                String optString = optJSONObject.optJSONObject("host") == null ? "" : optJSONObject.optJSONObject("host").optString("nick");
                View roomRow = roomRow(mpTypeName, dmMapName, optString, optJSONObject.optInt("size", 1) + "/" + optJSONObject.optInt("max", 8), new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda43
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m2639lambda$buildCustom$24$rustalkercopMpLobby(optJSONObject, view);
                    }
                });
                int rankIn = MpHq.rankIn(optJSONObject.optJSONObject("host"));
                if (rankIn >= 0 && (roomRow instanceof LinearLayout)) {
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(26.0f), px(26.0f));
                    layoutParams.rightMargin = px(8.0f);
                    ((LinearLayout) roomRow).addView(new MpHq.RankBadge(this.ctx, rankIn), 0, layoutParams);
                }
                linearLayout.addView(roomRow);
                i2 = i4;
            }
        }
        if (i2 == 0) {
            linearLayout.addView(note("Открытых боёв сейчас нет — соберите свой: он появится здесь у всех, и к нему подключатся."));
        }
    }

    /* renamed from: lambda$buildCustom$23$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2638lambda$buildCustom$23$rustalkercopMpLobby(View view) {
        if (ready()) {
            int beginSearchUi = beginSearchUi("СОБИРАЮ БОЙ");
            this.queueOwn = true;
            String str = this.type;
            createAndQueue(str, map(str), beginSearchUi);
        }
    }

    /* renamed from: lambda$buildCustom$24$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2639lambda$buildCustom$24$rustalkercopMpLobby(JSONObject jSONObject, View view) {
        if (ready()) {
            joinAndStart(jSONObject, beginSearchUi("ВХОЖУ В БОЙ"));
        }
    }

    private void buildTop(final LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        int i = 0;
        while (i < 2) {
            final boolean z = i == 1;
            Plate plate = new Plate(this.ctx, z == this.topAll ? ru.stalker.soc.R.drawable.cop__lb_menu_on : ru.stalker.soc.R.drawable.cop__lb_small, z ? "ВСЁ ВРЕМЯ" : "ЭТА НЕДЕЛЯ");
            plate.textSp = 11.5f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda35
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2661lambda$buildTop$25$rustalkercopMpLobby(z, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(124.0f), px(30.0f));
            layoutParams.rightMargin = px(8.0f);
            linearLayout2.addView(plate, layoutParams);
            i++;
        }
        TextView fit = fit(CopHome.label(this.ctx, "УБИЙСТВО +10 · ПОБЕДА +50 · ПЕРВАЯ ПОБЕДА ДНЯ +100 ОПЫТА", 9.0f, DIM, COND, 0.06f));
        fit.setGravity(8388629);
        linearLayout2.addView(fit, new LinearLayout.LayoutParams(0, px(30.0f), 1.0f));
        linearLayout.addView(linearLayout2);
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2663lambda$buildTop$27$rustalkercopMpLobby(linearLayout);
            }
        });
    }

    /* renamed from: lambda$buildTop$25$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2661lambda$buildTop$25$rustalkercopMpLobby(boolean z, View view) {
        this.topAll = z;
        buildTab(2);
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0060, code lost:
    
        r0 = 0;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* renamed from: lambda$buildTop$27$ru-stalker-cop-MpLobby, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2663lambda$buildTop$27$rustalkercopMpLobby(final android.widget.LinearLayout r9) {
        /*
            r8 = this;
            java.lang.String r0 = "id"
            java.lang.String r1 = "top?by=ks&g=all&p=all&me="
            java.lang.String r2 = "mp?v=top&p="
            r3 = 0
            boolean r4 = r8.topAll     // Catch: java.lang.Exception -> L5f
            if (r4 == 0) goto Le
            java.lang.String r4 = "all"
            goto L10
        Le:
            java.lang.String r4 = "week"
        L10:
            org.json.JSONObject r5 = r8.me     // Catch: java.lang.Exception -> L5f
            java.lang.String r5 = r5.optString(r0)     // Catch: java.lang.Exception -> L5f
            java.lang.StringBuilder r6 = new java.lang.StringBuilder     // Catch: java.lang.Exception -> L5f
            r6.<init>(r2)     // Catch: java.lang.Exception -> L5f
            r6.append(r4)     // Catch: java.lang.Exception -> L5f
            java.lang.String r2 = "&me="
            r6.append(r2)     // Catch: java.lang.Exception -> L5f
            r6.append(r5)     // Catch: java.lang.Exception -> L5f
            java.lang.String r2 = r6.toString()     // Catch: java.lang.Exception -> L5f
            ru.stalker.cop.ShopApi$Reply r2 = ru.stalker.cop.SocialApi.get(r2)     // Catch: java.lang.Exception -> L5f
            boolean r4 = r2.ok()     // Catch: java.lang.Exception -> L5f
            if (r4 == 0) goto L3a
            org.json.JSONObject r0 = r2.body     // Catch: java.lang.Exception -> L5f
            r7 = r3
            r3 = r0
            r0 = r7
            goto L60
        L3a:
            org.json.JSONObject r2 = r8.me     // Catch: java.lang.Exception -> L5f
            java.lang.String r0 = r2.optString(r0)     // Catch: java.lang.Exception -> L5f
            java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: java.lang.Exception -> L5f
            r2.<init>(r1)     // Catch: java.lang.Exception -> L5f
            r2.append(r0)     // Catch: java.lang.Exception -> L5f
            java.lang.String r0 = r2.toString()     // Catch: java.lang.Exception -> L5f
            ru.stalker.cop.ShopApi$Reply r0 = ru.stalker.cop.SocialApi.get(r0)     // Catch: java.lang.Exception -> L5f
            boolean r1 = r0.ok()     // Catch: java.lang.Exception -> L5f
            if (r1 == 0) goto L5f
            org.json.JSONObject r0 = r0.body     // Catch: java.lang.Exception -> L5f
            java.lang.String r1 = "list"
            org.json.JSONArray r0 = r0.optJSONArray(r1)     // Catch: java.lang.Exception -> L5f
            goto L60
        L5f:
            r0 = r3
        L60:
            android.os.Handler r1 = r8.ui
            ru.stalker.cop.MpLobby$$ExternalSyntheticLambda17 r2 = new ru.stalker.cop.MpLobby$$ExternalSyntheticLambda17
            r2.<init>()
            r1.post(r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.MpLobby.m2663lambda$buildTop$27$rustalkercopMpLobby(android.widget.LinearLayout):void");
    }

    /* JADX WARN: Code restructure failed: missing block: B:18:0x0059, code lost:
    
        r8.addView(note("Нет связи с сервером."));
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0062, code lost:
    
        return;
     */
    /* renamed from: lambda$buildTop$26$ru-stalker-cop-MpLobby, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2662lambda$buildTop$26$rustalkercopMpLobby(org.json.JSONObject r6, org.json.JSONArray r7, android.widget.LinearLayout r8) {
        /*
            r5 = this;
            int r0 = r5.tab
            r1 = 2
            if (r0 == r1) goto L7
            goto Laa
        L7:
            r0 = 0
            if (r6 != 0) goto L63
        La:
            if (r7 == 0) goto L57
            int r6 = r7.length()
            if (r0 >= r6) goto L57
            r6 = 50
            if (r0 >= r6) goto L57
            org.json.JSONObject r6 = r7.optJSONObject(r0)
            java.lang.String r1 = "profile"
            org.json.JSONObject r1 = r6.optJSONObject(r1)
            if (r1 == 0) goto L54
            java.lang.String r2 = "place"
            int r2 = r6.optInt(r2)
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            java.lang.String r4 = "#"
            r3.<init>(r4)
            r3.append(r2)
            java.lang.String r2 = r3.toString()
            java.lang.String r3 = "v"
            long r3 = r6.optLong(r3)
            java.lang.StringBuilder r6 = new java.lang.StringBuilder
            r6.<init>()
            r6.append(r3)
            java.lang.String r3 = " УБИТО"
            r6.append(r3)
            java.lang.String r6 = r6.toString()
            android.view.View r6 = r5.personRow(r1, r2, r6)
            r8.addView(r6)
        L54:
            int r0 = r0 + 1
            goto La
        L57:
            if (r7 != 0) goto Laa
            java.lang.String r6 = "Нет связи с сервером."
            android.widget.TextView r6 = r5.note(r6)
            r8.addView(r6)
            return
        L63:
            java.lang.String r7 = "mine"
            org.json.JSONObject r7 = r6.optJSONObject(r7)
            if (r7 == 0) goto L74
            r1 = 1
            android.view.View r7 = r5.rankRow(r7, r1)
            r8.addView(r7)
            goto L84
        L74:
            boolean r7 = r5.topAll
            if (r7 == 0) goto L7b
            java.lang.String r7 = "Вас ещё нет в рейтинге — сыграйте сетевой бой: очки дают убийства, победы и доигранные бои."
            goto L7d
        L7b:
            java.lang.String r7 = "На этой неделе вы ещё не сражались — каждый бой поднимает в таблице, лучшие видны в «Штабе» у всех."
        L7d:
            android.widget.TextView r7 = r5.note(r7)
            r8.addView(r7)
        L84:
            java.lang.String r7 = "list"
            org.json.JSONArray r6 = r6.optJSONArray(r7)
            r7 = r0
        L8b:
            if (r6 == 0) goto La1
            int r1 = r6.length()
            if (r7 >= r1) goto La1
            org.json.JSONObject r1 = r6.optJSONObject(r7)
            android.view.View r1 = r5.rankRow(r1, r0)
            r8.addView(r1)
            int r7 = r7 + 1
            goto L8b
        La1:
            if (r6 == 0) goto Lab
            int r6 = r6.length()
            if (r6 != 0) goto Laa
            goto Lab
        Laa:
            return
        Lab:
            java.lang.String r6 = "Таблица пока пуста — первый бой недели сразу выведет в лидеры."
            android.widget.TextView r6 = r5.note(r6)
            r8.addView(r6)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.MpLobby.m2662lambda$buildTop$26$rustalkercopMpLobby(org.json.JSONObject, org.json.JSONArray, android.widget.LinearLayout):void");
    }

    private View rankRow(JSONObject jSONObject, boolean z) {
        final JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        MpHq.RankRow rankRow = new MpHq.RankRow(this.ctx, jSONObject, z, -1754834);
        if (optJSONObject != null) {
            rankRow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2688lambda$rankRow$28$rustalkercopMpLobby(optJSONObject, view);
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams.topMargin = px(5.0f);
        rankRow.setLayoutParams(layoutParams);
        return rankRow;
    }

    /* renamed from: lambda$rankRow$28$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2688lambda$rankRow$28$rustalkercopMpLobby(JSONObject jSONObject, View view) {
        showCard(jSONObject.optString("id"), jSONObject);
    }

    private void buildGear(LinearLayout linearLayout) {
        int i;
        ArrayList arrayList;
        List<SkinView3D.Item> paidItems = paidItems();
        if (!paidItems.isEmpty()) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(184.0f));
            layoutParams.bottomMargin = px(8.0f);
            linearLayout.addView(showcase(paidItems), layoutParams);
        }
        linearLayout.addView(note("Форму видят все соперники в бою насмерть — и в экзоскелете тоже. В командных боях на вас форма вашей команды."));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView fit = fit(CopHome.label(this.ctx, "ЖЕТОНЫ: " + (this.balance >= 0 ? String.format(Locale.ROOT, "%,d", Long.valueOf(this.balance)).replace(',', ' ') : "—"), 13.0f, GOLD, COND, 0.06f));
        fit.setCompoundDrawablesRelativeWithIntrinsicBounds(new IconDrawable(this.ctx, 5, GOLD, 16.0f), (Drawable) null, (Drawable) null, (Drawable) null);
        fit.setCompoundDrawablePadding(px(6.0f));
        linearLayout2.addView(fit, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, "ПОПОЛНИТЬ");
        plate.textSp = 11.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2642lambda$buildGear$29$rustalkercopMpLobby(view);
            }
        });
        linearLayout2.addView(plate, new LinearLayout.LayoutParams(px(120.0f), px(34.0f)));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(6.0f);
        linearLayout.addView(linearLayout2, layoutParams2);
        String string = this.prefs.getString(PREF_SKIN, "free_1");
        ArrayList arrayList2 = new ArrayList();
        int i2 = 0;
        while (true) {
            JSONArray jSONArray = this.skinCatalog;
            if (jSONArray == null || i2 >= jSONArray.length()) {
                break;
            }
            JSONObject optJSONObject = this.skinCatalog.optJSONObject(i2);
            if (optJSONObject == null) {
                arrayList = arrayList2;
                i = i2;
            } else {
                i = i2;
                arrayList = arrayList2;
                arrayList.add(new SkinCard(this, this.ctx, optJSONObject.optString("id"), optJSONObject.optString("n"), optJSONObject.optString("d"), optJSONObject.optInt("p"), optJSONObject.optString("t", "base")));
            }
            i2 = i + 1;
            arrayList2 = arrayList;
        }
        ArrayList arrayList3 = arrayList2;
        Collections.sort(arrayList3, new Comparator() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda9
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return MpLobby.lambda$buildGear$30((MpLobby.SkinCard) obj, (MpLobby.SkinCard) obj2);
            }
        });
        if (!arrayList3.isEmpty()) {
            View header = header("ФОРМЫ ЗА ЖЕТОНЫ");
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.topMargin = px(10.0f);
            linearLayout.addView(header, layoutParams3);
            addSkinRows(linearLayout, arrayList3, string);
        } else if (this.skinCatalog == null) {
            linearLayout.addView(note("Загружаем формы из магазина…"));
        }
        ArrayList arrayList4 = new ArrayList();
        for (int i3 = 1; i3 <= 6; i3++) {
            arrayList4.add(new SkinCard(this, this.ctx, "free_" + i3, "Форма " + i3, "Обычная форма бойца.", 0, "free"));
        }
        View header2 = header("ОБЫЧНЫЕ");
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.topMargin = px(10.0f);
        linearLayout.addView(header2, layoutParams4);
        addSkinRows(linearLayout, arrayList4, string);
        View header3 = header("ПОРТРЕТ В ЛОББИ");
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams5.topMargin = px(12.0f);
        linearLayout.addView(header3, layoutParams5);
        int optInt = this.me.optInt("portrait", 1);
        final int i4 = 1;
        LinearLayout linearLayout3 = null;
        while (i4 <= 230) {
            if ((i4 - 1) % 10 == 0) {
                LinearLayout linearLayout4 = new LinearLayout(this.ctx);
                linearLayout4.setOrientation(0);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, px(54.0f));
                layoutParams6.topMargin = px(6.0f);
                linearLayout.addView(linearLayout4, layoutParams6);
                linearLayout3 = linearLayout4;
            }
            Portrait portrait = new Portrait(this.ctx);
            portrait.set(SocialArt.avatar(this.ctx, i4), i4 == optInt);
            portrait.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2643lambda$buildGear$31$rustalkercopMpLobby(i4, view);
                }
            });
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams7.rightMargin = px(6.0f);
            linearLayout3.addView(portrait, layoutParams7);
            i4++;
        }
    }

    /* renamed from: lambda$buildGear$29$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2642lambda$buildGear$29$rustalkercopMpLobby(View view) {
        this.host.openTopup();
    }

    static /* synthetic */ int lambda$buildGear$30(SkinCard skinCard, SkinCard skinCard2) {
        int i;
        int i2;
        if (Integer.compare(rankOrder(skinCard2.rank), rankOrder(skinCard.rank)) != 0) {
            i = rankOrder(skinCard2.rank);
            i2 = rankOrder(skinCard.rank);
        } else {
            i = skinCard2.price;
            i2 = skinCard.price;
        }
        return Integer.compare(i, i2);
    }

    /* renamed from: lambda$buildGear$31$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2643lambda$buildGear$31$rustalkercopMpLobby(int i, View view) {
        savePortrait(i);
    }

    private static int rankOrder(String str) {
        str.hashCode();
        switch (str) {
            case "legend":
                return 3;
            case "base":
                return 1;
            case "elite":
                return 2;
            default:
                return 0;
        }
    }

    private static String rankName(String str) {
        str.hashCode();
        switch (str) {
            case "legend":
                return "ЛЕГЕНДАРНАЯ";
            case "base":
                return "ОСОБАЯ";
            case "elite":
                return "ЭЛИТНАЯ";
            default:
                return "ОБЫЧНАЯ";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int rankColor(String str) {
        str.hashCode();
        switch (str) {
            case "legend":
                return GOLD;
            case "base":
                return -8406824;
            case "elite":
                return -38323;
            default:
                return DIM;
        }
    }

    private void addSkinRows(LinearLayout linearLayout, final List<SkinCard> list, String str) {
        LinearLayout linearLayout2 = null;
        for (int i = 0; i < list.size(); i++) {
            if (i % 4 == 0) {
                linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(150.0f));
                layoutParams.topMargin = px(6.0f);
                linearLayout.addView(linearLayout2, layoutParams);
            }
            final SkinCard skinCard = list.get(i);
            skinCard.owned = skinCard.price == 0 || this.ownedSkins.contains(skinCard.id);
            skinCard.worn = skinCard.id.equals(str);
            skinCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda51
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2636lambda$addSkinRows$32$rustalkercopMpLobby(list, skinCard, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams2.rightMargin = px(6.0f);
            linearLayout2.addView(skinCard, layoutParams2);
        }
        for (int size = list.size() % 4; size != 0 && size < 4; size++) {
            View view = new View(this.ctx);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams3.rightMargin = px(6.0f);
            linearLayout2.addView(view, layoutParams3);
        }
    }

    /* renamed from: lambda$addSkinRows$32$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2636lambda$addSkinRows$32$rustalkercopMpLobby(List list, SkinCard skinCard, View view) {
        open3D(list, skinCard);
    }

    private void open3D(List<SkinCard> list, SkinCard skinCard) {
        ArrayList arrayList = new ArrayList();
        for (SkinCard skinCard2 : list) {
            arrayList.add(new SkinView3D.Item(skinCard2.id, skinCard2.name, skinCard2.desc, skinCard2.price, skinCard2.rank));
        }
        openSkins(arrayList, list.indexOf(skinCard));
    }

    private void openWorn3D() {
        String string = this.prefs.getString(PREF_SKIN, "free_1");
        List<SkinView3D.Item> paidItems = paidItems();
        List<SkinView3D.Item> freeItems = freeItems();
        for (int i = 0; i < paidItems.size(); i++) {
            if (paidItems.get(i).id.equals(string)) {
                openSkins(paidItems, i);
                return;
            }
        }
        int i2 = 0;
        for (int i3 = 0; i3 < freeItems.size(); i3++) {
            if (freeItems.get(i3).id.equals(string)) {
                i2 = i3;
            }
        }
        openSkins(freeItems, i2);
    }

    private List<SkinView3D.Item> paidItems() {
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (true) {
            JSONArray jSONArray = this.skinCatalog;
            if (jSONArray == null || i >= jSONArray.length()) {
                break;
            }
            JSONObject optJSONObject = this.skinCatalog.optJSONObject(i);
            if (optJSONObject != null) {
                arrayList.add(new SkinView3D.Item(optJSONObject.optString("id"), optJSONObject.optString("n"), optJSONObject.optString("d"), optJSONObject.optInt("p"), optJSONObject.optString("t", "base")));
            }
            i++;
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda2
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return MpLobby.lambda$paidItems$33((SkinView3D.Item) obj, (SkinView3D.Item) obj2);
            }
        });
        return arrayList;
    }

    static /* synthetic */ int lambda$paidItems$33(SkinView3D.Item item, SkinView3D.Item item2) {
        int i;
        int i2;
        if (Integer.compare(rankOrder(item2.rank), rankOrder(item.rank)) != 0) {
            i = rankOrder(item2.rank);
            i2 = rankOrder(item.rank);
        } else {
            i = item2.price;
            i2 = item.price;
        }
        return Integer.compare(i, i2);
    }

    private List<SkinView3D.Item> freeItems() {
        ArrayList arrayList = new ArrayList();
        for (int i = 1; i <= 6; i++) {
            arrayList.add(new SkinView3D.Item("free_" + i, "Форма " + i, "Обычная форма бойца.", 0, "free"));
        }
        return arrayList;
    }

    private void openSkins(List<SkinView3D.Item> list, int i) {
        if (this.skin3d != null || list.isEmpty()) {
            return;
        }
        log("3D-витрина: " + list.get(Math.max(0, i)).id);
        this.skin3d = new SkinView3D(this.ctx, this.host.gameDir(), list, i, new SkinView3D.Actions() { // from class: ru.stalker.cop.MpLobby.2
            @Override // ru.stalker.cop.SkinView3D.Actions
            public boolean owned(SkinView3D.Item item) {
                return item.price == 0 || MpLobby.this.ownedSkins.contains(item.id);
            }

            @Override // ru.stalker.cop.SkinView3D.Actions
            public boolean worn(SkinView3D.Item item) {
                return item.id.equals(MpLobby.this.prefs.getString(MpLobby.PREF_SKIN, "free_1"));
            }

            @Override // ru.stalker.cop.SkinView3D.Actions
            public int balance() {
                return (int) MpLobby.this.balance;
            }

            @Override // ru.stalker.cop.SkinView3D.Actions
            public void buy(SkinView3D.Item item, Runnable runnable, Runnable runnable2) {
                MpLobby.this.buySkin(item.id, item.name, item.price, runnable, runnable2);
            }

            @Override // ru.stalker.cop.SkinView3D.Actions
            public void wear(SkinView3D.Item item) {
                MpLobby.this.wearSkin(item.id, item.name);
            }

            @Override // ru.stalker.cop.SkinView3D.Actions
            public void topup() {
                MpLobby.this.close3D();
                MpLobby.this.host.openTopup();
            }

            @Override // ru.stalker.cop.SkinView3D.Actions
            public void close() {
                MpLobby.this.close3D();
            }
        });
        ModelView modelView = this.hero;
        if (modelView != null) {
            modelView.setPaused(true);
        }
        ModelView modelView2 = this.vitrina;
        if (modelView2 != null) {
            modelView2.setPaused(true);
        }
        this.root.addView(this.skin3d, match());
        this.toast.bringToFront();
    }

    private View showcase(final List<SkinView3D.Item> list) {
        String str;
        ArrayList arrayList = new ArrayList();
        for (SkinView3D.Item item : list) {
            if ("legend".equals(item.rank) && !this.ownedSkins.contains(item.id)) {
                arrayList.add(item);
            }
        }
        if (arrayList.isEmpty()) {
            for (SkinView3D.Item item2 : list) {
                if (!this.ownedSkins.contains(item2.id)) {
                    arrayList.add(item2);
                }
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.add(list.get(0));
        }
        SkinView3D.Item item3 = (SkinView3D.Item) arrayList.get((int) (((System.currentTimeMillis() + TimeZone.getDefault().getOffset(System.currentTimeMillis())) / 86400000) % arrayList.size()));
        final int indexOf = list.indexOf(item3);
        int rankColor = SkinView3D.rankColor(item3.rank);
        int accentOf = SkinView3D.accentOf(item3.id, item3.rank, item3.price);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new ShowcaseBg(this.ctx, accentOf, rankColor), match());
        if (this.vitrina == null) {
            Context context = this.ctx;
            Host host = this.host;
            Objects.requireNonNull(host);
            ModelView modelView = new ModelView(context, new MpLobby$$ExternalSyntheticLambda27(host));
            this.vitrina = modelView;
            modelView.transparent = true;
            this.vitrina.fps = 30;
            this.vitrina.weapon = 3;
            ModelView modelView2 = this.vitrina;
            modelView2.yaw = 32.0f;
            modelView2.baseYaw = 32.0f;
            this.vitrina.setListener(new ModelView.Listener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda28
                @Override // ru.stalker.cop.ModelView.Listener
                public final void shown(String str2) {
                    MpLobby.this.m2701lambda$showcase$34$rustalkercopMpLobby(str2);
                }
            });
        }
        if (this.vitrina.getParent() != null) {
            ((ViewGroup) this.vitrina.getParent()).removeView(this.vitrina);
        }
        this.vitrina.setAccent(accentOf);
        this.vitrina.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2702lambda$showcase$35$rustalkercopMpLobby(list, indexOf, view);
            }
        });
        String visualOf = SkinView3D.visualOf(this.ctx, item3.id);
        if (visualOf != null) {
            this.vitrina.show(visualOf);
        }
        if (!this.vitrina.supported() || visualOf == null) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            int identifier = this.ctx.getResources().getIdentifier("cop__skin_" + item3.id, "drawable", "ru.stalker.soc");
            if (identifier != 0) {
                imageView.setImageBitmap(bitmap(this.ctx, identifier));
            }
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(px(210.0f), -1, 8388611));
        } else {
            frameLayout.addView(this.vitrina, new FrameLayout.LayoutParams(px(250.0f), -1, 8388611));
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(16);
        long currentTimeMillis = 86400000 - ((System.currentTimeMillis() + TimeZone.getDefault().getOffset(System.currentTimeMillis())) % 86400000);
        Typeface typeface = COND;
        linearLayout.addView(fit(CopHome.label(this.ctx, "★  ВИТРИНА ДНЯ  ·  " + ("НОВАЯ ЧЕРЕЗ " + (currentTimeMillis / 3600000) + " Ч " + ((currentTimeMillis / 60000) % 60) + " МИН"), 10.0f, GOLD, typeface, 0.18f)));
        TextView fit = fit(CopHome.label(this.ctx, item3.name.toUpperCase(SocialViews.RU), 28.0f, ICE, typeface, 0.05f));
        fit.setShadowLayer(px(6.0f), 0.0f, 0.0f, -16777216);
        linearLayout.addView(fit);
        linearLayout.addView(fit(CopHome.label(this.ctx, SkinView3D.rankName(item3.rank) + " ФОРМА  ·  ВИДНА ВСЕМ В БОЮ НАСМЕРТЬ", 10.5f, rankColor, typeface, 0.12f)));
        boolean contains = this.ownedSkins.contains(item3.id);
        boolean equals = item3.id.equals(this.prefs.getString(PREF_SKIN, "free_1"));
        Context context2 = this.ctx;
        if (equals) {
            str = "НАДЕТА";
        } else if (contains) {
            str = "НАДЕТЬ";
        } else {
            str = "КУПИТЬ ЗА " + item3.price + "  ›";
        }
        Plate plate = new Plate(context2, ru.stalker.soc.R.drawable.cop__lb_go, str);
        plate.textSp = 15.0f;
        plate.sub = contains ? null : "СМОТРЕТЬ В 3D";
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2703lambda$showcase$36$rustalkercopMpLobby(list, indexOf, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(230.0f), px(56.0f));
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(plate, layoutParams);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
        layoutParams2.leftMargin = px(240.0f);
        layoutParams2.rightMargin = px(12.0f);
        frameLayout.addView(linearLayout, layoutParams2);
        return frameLayout;
    }

    /* renamed from: lambda$showcase$34$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2701lambda$showcase$34$rustalkercopMpLobby(String str) {
        ModelView modelView;
        if (str == null || (modelView = this.vitrina) == null) {
            return;
        }
        modelView.setVisibility(4);
    }

    /* renamed from: lambda$showcase$35$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2702lambda$showcase$35$rustalkercopMpLobby(List list, int i, View view) {
        openSkins(list, i);
    }

    /* renamed from: lambda$showcase$36$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2703lambda$showcase$36$rustalkercopMpLobby(List list, int i, View view) {
        openSkins(list, i);
    }

    static final class ShowcaseBg extends View {
        private final int acc;
        private final Paint p;
        private final Path path;
        private final int rank;

        ShowcaseBg(Context context, int i, int i2) {
            super(context);
            this.p = new Paint(1);
            this.path = new Path();
            this.acc = i;
            this.rank = i2;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = height * 0.12f;
            this.path.reset();
            this.path.moveTo(0.0f, 0.0f);
            this.path.lineTo(width - f, 0.0f);
            this.path.lineTo(width, f);
            this.path.lineTo(width, height);
            this.path.lineTo(f, height);
            this.path.lineTo(0.0f, height - f);
            this.path.close();
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -267382252, -536475896, Shader.TileMode.CLAMP));
            canvas.drawPath(this.path, this.p);
            this.p.setShader(new RadialGradient(height * 0.7f, height * 0.62f, height * 1.1f, MpLobby.tint(this.acc, 136), MpLobby.tint(this.acc, 0), Shader.TileMode.CLAMP));
            canvas.drawPath(this.path, this.p);
            canvas.save();
            canvas.clipPath(this.path);
            this.p.setShader(null);
            this.p.setColor(218103807);
            this.p.setStrokeWidth(0.05f * height);
            float f2 = -height;
            while (f2 < width) {
                float f3 = height;
                canvas.drawLine(f2, f3, f2 + (0.6f * height), 0.0f, this.p);
                f2 += f3 * 0.22f;
                height = f3;
            }
            float f4 = height;
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.5f, f4 * 0.008f));
            this.p.setColor(MpLobby.tint(this.rank, 170));
            canvas.drawPath(this.path, this.p);
            this.p.setStrokeWidth(Math.max(3.0f, f4 * 0.02f));
            this.p.setColor(this.rank);
            float f5 = f4 * 0.16f;
            float f6 = 0.4f * f;
            canvas.drawLine(f6, 0.0f, f6 + (1.6f * f5), 0.0f, this.p);
            float f7 = f5 * 0.2f;
            canvas.drawLine(width, f + f7, width, f + (1.4f * f5), this.p);
            canvas.drawLine(width - (f5 * 1.8f), f4, width - f7, f4, this.p);
        }
    }

    private void refreshHero() {
        String str;
        String visualOf;
        ModelView modelView = this.hero;
        if (modelView == null) {
            return;
        }
        int i = 0;
        if (this.heroFailed && this.heroNoGame && modelView.supported() && this.host.gameDir() != null) {
            this.heroNoGame = false;
            this.heroFailed = false;
            this.heroSkin = null;
            this.hero.setVisibility(0);
            this.heroBox.setVisibility(0);
            if (this.tab == 0 && this.hub.getVisibility() == 0) {
                this.bg.setImageResource(hubBg());
            }
        }
        if (this.heroFailed) {
            return;
        }
        String string = this.prefs.getString(PREF_SKIN, "free_1");
        if (string.startsWith("free_")) {
            str = "Форма " + string.substring(5);
        } else {
            str = string;
        }
        String str2 = "free";
        int i2 = 0;
        while (true) {
            JSONArray jSONArray = this.skinCatalog;
            if (jSONArray == null || i >= jSONArray.length()) {
                break;
            }
            JSONObject optJSONObject = this.skinCatalog.optJSONObject(i);
            if (optJSONObject != null && string.equals(optJSONObject.optString("id"))) {
                str = optJSONObject.optString("n", str);
                str2 = optJSONObject.optString("t", "base");
                i2 = optJSONObject.optInt("p");
            }
            i++;
        }
        this.heroName.setText(str.toUpperCase(SocialViews.RU));
        this.heroName.setTextColor(i2 > 0 ? SkinView3D.rankColor(str2) : ICE);
        this.hero.setAccent(i2 > 0 ? SkinView3D.accentOf(string, str2, i2) : -1754834);
        if (string.equals(this.heroSkin) || (visualOf = SkinView3D.visualOf(this.ctx, string)) == null) {
            return;
        }
        this.heroSkin = string;
        this.hero.show(visualOf);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void close3D() {
        SkinView3D skinView3D = this.skin3d;
        if (skinView3D == null) {
            return;
        }
        skinView3D.release();
        this.root.removeView(this.skin3d);
        this.skin3d = null;
        ModelView modelView = this.hero;
        if (modelView != null) {
            modelView.setPaused(false);
        }
        ModelView modelView2 = this.vitrina;
        if (modelView2 != null) {
            modelView2.setPaused(false);
        }
        refreshHero();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void wearSkin(final String str, String str2) {
        this.prefs.edit().putString(PREF_SKIN, str).apply();
        log("форма бойца: " + str);
        if (this.me != null) {
            this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda39
                @Override // java.lang.Runnable
                public final void run() {
                    MpLobby.this.m2704lambda$wearSkin$37$rustalkercopMpLobby(str);
                }
            });
        }
        say("Форма «" + str2 + "» надета — её увидят в бою насмерть");
        if (this.tab == 3) {
            buildTab(3);
        }
        refreshHero();
    }

    /* renamed from: lambda$wearSkin$37$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2704lambda$wearSkin$37$rustalkercopMpLobby(String str) {
        try {
            SocialApi.post("mp", SocialApi.body("action", "skin", "skin", str, "w", ShopApi.wallet(this.ctx)));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buySkin(final String str, final String str2, final int i, final Runnable runnable, final Runnable runnable2) {
        final File shopDir = this.host.shopDir();
        final String wallet = ShopApi.wallet(this.ctx);
        log("покупка формы " + str + " за " + i);
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2665lambda$buySkin$39$rustalkercopMpLobby(wallet, str, i, shopDir, runnable, str2, runnable2);
            }
        });
    }

    /* renamed from: lambda$buySkin$39$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2665lambda$buySkin$39$rustalkercopMpLobby(String str, final String str2, final int i, File file, final Runnable runnable, final String str3, final Runnable runnable2) {
        ShopApi.Reply reply;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("w", str);
            jSONObject.put("s", "skin:" + str2);
            jSONObject.put("n", 1);
            jSONObject.put("p", i);
            reply = ShopApi.post(file, "buy", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        final ShopApi.Reply reply2 = reply;
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2664lambda$buySkin$38$rustalkercopMpLobby(reply2, i, str2, runnable, str3, runnable2);
            }
        });
    }

    /* renamed from: lambda$buySkin$38$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2664lambda$buySkin$38$rustalkercopMpLobby(ShopApi.Reply reply, int i, String str, Runnable runnable, String str2, Runnable runnable2) {
        if (reply != null && (reply.ok() || (reply.code == 409 && "owned".equals(reply.body.optString("error"))))) {
            if (reply.ok()) {
                this.balance = reply.body.optLong("balance", this.balance - i);
            }
            this.ownedSkins.add(str);
            log("форма " + str + " куплена");
            runnable.run();
            this.top.bind(this.me, this.balance);
            this.prefs.edit().putString(PREF_SKIN, str).apply();
            say("Форма «" + str2 + "» ваша и уже надета");
            if (this.tab == 3) {
                buildTab(3);
            }
            refreshHero();
            return;
        }
        runnable2.run();
        if (reply == null) {
            say("Нет связи с магазином — жетоны не списаны");
            return;
        }
        if (reply.code == 402) {
            this.balance = reply.body.optLong("balance", this.balance);
            runnable.run();
            this.host.openTopup();
        } else if (reply.code == 409) {
            say("Цена обновилась — откройте форму ещё раз");
            this.skinCatalog = null;
            refresh();
        } else if (reply.code == 403) {
            say("Кошелёк привязан к другому устройству — напишите в поддержку");
        } else if (reply.code == 429) {
            say("Слишком часто — подождите минуту");
        } else {
            say("Эта форма сейчас недоступна");
        }
    }

    private void savePortrait(int i) {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        final JSONObject body = SocialApi.body("nick", jSONObject.optString("nick"), "bio", this.me.optString("bio"), "faction", this.me.optString("faction"), "portrait", Integer.valueOf(i));
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2695lambda$savePortrait$41$rustalkercopMpLobby(body);
            }
        });
    }

    /* renamed from: lambda$savePortrait$41$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2695lambda$savePortrait$41$rustalkercopMpLobby(JSONObject jSONObject) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("me", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2694lambda$savePortrait$40$rustalkercopMpLobby(reply);
            }
        });
    }

    /* renamed from: lambda$savePortrait$40$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2694lambda$savePortrait$40$rustalkercopMpLobby(ShopApi.Reply reply) {
        if (reply == null || !reply.ok() || reply.body.optJSONObject("profile") == null) {
            say(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
            return;
        }
        this.me = reply.body.optJSONObject("profile");
        bindData();
        say("Облик бойца сохранён");
    }

    private void buildFriends(final LinearLayout linearLayout) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2641lambda$buildFriends$43$rustalkercopMpLobby(linearLayout);
            }
        });
    }

    /* renamed from: lambda$buildFriends$43$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2641lambda$buildFriends$43$rustalkercopMpLobby(final LinearLayout linearLayout) {
        final JSONArray jSONArray = null;
        try {
            ShopApi.Reply reply = SocialApi.get("friends?id=" + this.me.optString("id"));
            if (reply.ok()) {
                jSONArray = reply.body.optJSONArray("friends");
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2640lambda$buildFriends$42$rustalkercopMpLobby(jSONArray, linearLayout);
            }
        });
    }

    /* renamed from: lambda$buildFriends$42$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2640lambda$buildFriends$42$rustalkercopMpLobby(JSONArray jSONArray, LinearLayout linearLayout) {
        if (this.tab != 4) {
            return;
        }
        int i = 0;
        for (int i2 = 0; jSONArray != null && i2 < jSONArray.length(); i2++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i2);
            if (optJSONObject != null) {
                i++;
                int rankIn = MpHq.rankIn(optJSONObject);
                linearLayout.addView(personRow(optJSONObject, optJSONObject.optBoolean("online") ? "● В СЕТИ" : "", rankIn >= 0 ? MpHq.rankTitle(rankIn).toUpperCase(SocialViews.RU) + " · УР. " + optJSONObject.optInt("level", 1) : "УР. " + optJSONObject.optInt("level", 1)));
            }
        }
        if (jSONArray == null) {
            linearLayout.addView(note("Нет связи с сервером."));
        } else if (i == 0) {
            linearLayout.addView(note("Друзей пока нет — добавьте их в «Сталкерах»: потом зовите в бой из «Поиска боя»."));
        }
    }

    private void buildModes() {
        this.stage.addView(this.modes, match());
        int length = GameFiles.MP_TYPES.length;
        float f = ((800.0f - ((length * 152.0f) + ((length - 1) * 10.0f))) / 2.0f) + 6.0f;
        for (int i = 0; i < length; i++) {
            String[] strArr = GameFiles.MP_TYPES[i];
            final ModeCard modeCard = new ModeCard(this.ctx, strArr[0], strArr[1].toUpperCase(SocialViews.RU), modeArt(strArr[0]));
            modeCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2655lambda$buildModes$44$rustalkercopMpLobby(modeCard, view);
                }
            });
            this.cards.add(modeCard);
            CopHome.put(this.modes, modeCard, f + (i * 162.0f), 54.0f, 152.0f, 250.0f);
        }
        String[][] strArr2 = {new String[]{"СВОЙ БОЙ", String.valueOf(1)}, new String[]{"ОТКРЫТЫЕ БОИ", String.valueOf(9)}, new String[]{"ОТРЯД", String.valueOf(4)}};
        for (final int i2 = 0; i2 < 3; i2++) {
            Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, strArr2[i2][0]);
            plate.icon = Integer.parseInt(strArr2[i2][1]);
            plate.textSp = 11.5f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda32
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2656lambda$buildModes$45$rustalkercopMpLobby(i2, view);
                }
            });
            CopHome.put(this.modes, plate, (i2 * 158) + 18, 324.0f, 150.0f, 44.0f);
        }
        Plate plate2 = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_find, "НАЙТИ БОЙ  »");
        plate2.textSp = 24.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2657lambda$buildModes$46$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(this.modes, plate2, 506.0f, 312.0f, 282.0f, 64.0f);
    }

    /* renamed from: lambda$buildModes$44$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2655lambda$buildModes$44$rustalkercopMpLobby(ModeCard modeCard, View view) {
        boolean equals = this.type.equals(modeCard.type);
        setType(modeCard.type);
        if (equals) {
            show(this.hub);
        }
    }

    /* renamed from: lambda$buildModes$45$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2656lambda$buildModes$45$rustalkercopMpLobby(int i, View view) {
        if (i == 2) {
            this.host.openSocial();
        } else {
            show(this.hub);
            m2683lambda$openSection$0$rustalkercopMpLobby(1);
        }
    }

    /* renamed from: lambda$buildModes$46$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2657lambda$buildModes$46$rustalkercopMpLobby(View view) {
        startSearch(Collections.singleton(this.type));
    }

    private void setType(String str) {
        this.type = str;
        this.prefs.edit().putString(PREF_TYPE, str).apply();
        bindData();
    }

    private void pickMap() {
        List<String> maps = maps(this.type);
        final FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackgroundColor(-1342177280);
        frameLayout.setClickable(true);
        Panel panel = new Panel(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(16.0f), px(12.0f), px(16.0f), px(12.0f));
        panel.addView(linearLayout, match());
        linearLayout.addView(fit(CopHome.label(this.ctx, "КАРТА · " + GameFiles.mpTypeName(this.type).toUpperCase(SocialViews.RU), 16.0f, ICE, COND, 0.12f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.addView(linearLayout2);
        int i = -1;
        int i2 = 0;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(scrollView, layoutParams);
        String map = map(this.type);
        LinearLayout linearLayout3 = null;
        int i3 = 0;
        while (i3 < maps.size()) {
            if (i3 % 3 == 0) {
                linearLayout3 = new LinearLayout(this.ctx);
                linearLayout3.setOrientation(i2);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i, px(38.0f));
                layoutParams2.topMargin = px(6.0f);
                linearLayout2.addView(linearLayout3, layoutParams2);
            }
            final String str = maps.get(i3);
            boolean have = have(str);
            Context context = this.ctx;
            int i4 = str.equals(map) ? ru.stalker.soc.R.drawable.cop__lb_menu_on : ru.stalker.soc.R.drawable.cop__lb_small;
            String str2 = have ? "" : "↓ ";
            Plate plate = new Plate(context, i4, str2 + GameFiles.dmMapName(str).toUpperCase(SocialViews.RU));
            plate.textSp = 11.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda49
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2685lambda$pickMap$47$rustalkercopMpLobby(str, frameLayout, view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams3.rightMargin = px(6.0f);
            linearLayout3.addView(plate, layoutParams3);
            i3++;
            i = -1;
            i2 = 0;
        }
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda50
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2686lambda$pickMap$48$rustalkercopMpLobby(frameLayout, view);
            }
        });
        frameLayout.addView(panel, new FrameLayout.LayoutParams(px(560.0f), px(320.0f), 17));
        this.root.addView(frameLayout, match());
    }

    /* renamed from: lambda$pickMap$47$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2685lambda$pickMap$47$rustalkercopMpLobby(String str, FrameLayout frameLayout, View view) {
        this.prefs.edit().putString(PREF_MAP + this.type, str).apply();
        this.root.removeView(frameLayout);
        bindData();
    }

    /* renamed from: lambda$pickMap$48$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2686lambda$pickMap$48$rustalkercopMpLobby(FrameLayout frameLayout, View view) {
        this.root.removeView(frameLayout);
    }

    private void buildSearch() {
        this.stage.addView(this.search, match());
        Context context = this.ctx;
        Typeface typeface = COND;
        TextView fit = fit(CopHome.label(context, "СЕТЕВАЯ ИГРА", 22.0f, ICE, typeface, 0.06f));
        fit.setCompoundDrawablesRelativeWithIntrinsicBounds(new IconDrawable(this.ctx, 10, -1754834, 26.0f), (Drawable) null, (Drawable) null, (Drawable) null);
        fit.setCompoundDrawablePadding(px(10.0f));
        CopHome.put(this.search, fit, 18.0f, 10.0f, 300.0f, 32.0f);
        CopHome.put(this.search, CopHome.label(this.ctx, "ПРИПЯТЬ ЖДЁТ", 9.0f, -1754834, typeface, 0.2f), 54.0f, 38.0f, 200.0f, 14.0f);
        Panel panel = new Panel(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
        panel.addView(linearLayout, match());
        linearLayout.addView(header("ОТРЯД"));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        this.partyList = linearLayout2;
        linearLayout2.setOrientation(1);
        linearLayout.addView(this.partyList);
        CopHome.put(this.search, panel, 26.0f, 66.0f, 214.0f, 208.0f);
        Radar radar = new Radar(this.ctx);
        this.radar = radar;
        CopHome.put(this.search, radar, 282.0f, 42.0f, 236.0f, 236.0f);
        TextView fit2 = fit(CopHome.label(this.ctx, "ПОИСК БОЯ", 20.0f, ICE, typeface, 0.04f));
        this.searchTitle = fit2;
        fit2.setGravity(17);
        CopHome.put(this.search, this.searchTitle, 306.0f, 140.0f, 188.0f, 26.0f);
        TextView fit3 = fit(CopHome.label(this.ctx, "00:00", 24.0f, -38323, typeface, 0.04f));
        this.searchTime = fit3;
        fit3.setGravity(17);
        CopHome.put(this.search, this.searchTime, 330.0f, 168.0f, 140.0f, 30.0f);
        Panel panel2 = new Panel(this.ctx);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
        panel2.addView(linearLayout3, match());
        linearLayout3.addView(header("РЕЖИМЫ"));
        Set<String> stringSet = this.prefs.getStringSet(PREF_CHECKED, null);
        for (String[] strArr : GameFiles.MP_TYPES) {
            Context context2 = this.ctx;
            String str = strArr[0];
            final CheckRow checkRow = new CheckRow(context2, str, shortName(str));
            checkRow.on = stringSet == null ? strArr[0].equals(this.type) : stringSet.contains(strArr[0]);
            checkRow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda37
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2658lambda$buildSearch$49$rustalkercopMpLobby(checkRow, view);
                }
            });
            this.checks.add(checkRow);
            linearLayout3.addView(checkRow, new LinearLayout.LayoutParams(-1, px(30.0f)));
        }
        TextView fit4 = fit(CopHome.label(this.ctx, "СЕРВЕР: ПЕТЕРБУРГ", 10.0f, GREEN, COND, 0.06f));
        this.serverText = fit4;
        fit4.setCompoundDrawablesRelativeWithIntrinsicBounds(new IconDrawable(this.ctx, 11, GREEN, 14.0f), (Drawable) null, (Drawable) null, (Drawable) null);
        this.serverText.setCompoundDrawablePadding(px(6.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        linearLayout3.addView(this.serverText, layoutParams);
        CopHome.put(this.search, panel2, 560.0f, 76.0f, 214.0f, 196.0f);
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_cancel, "ОТМЕНА");
        plate.textSp = 20.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2659lambda$buildSearch$50$rustalkercopMpLobby(view);
            }
        });
        CopHome.put(this.search, plate, 296.0f, 300.0f, 208.0f, 54.0f);
    }

    /* renamed from: lambda$buildSearch$49$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2658lambda$buildSearch$49$rustalkercopMpLobby(CheckRow checkRow, View view) {
        checkRow.on = !checkRow.on;
        if (checked().isEmpty()) {
            checkRow.on = true;
        }
        checkRow.invalidate();
        this.prefs.edit().putStringSet(PREF_CHECKED, checked()).apply();
    }

    /* renamed from: lambda$buildSearch$50$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2659lambda$buildSearch$50$rustalkercopMpLobby(View view) {
        cancelSearch(true);
    }

    private static String shortName(String str) {
        str.hashCode();
        if (str.equals("ah")) {
            return "ОХОТА";
        }
        if (str.equals("cta")) {
            return "ЗАХВАТ";
        }
        return GameFiles.mpTypeName(str).toUpperCase(SocialViews.RU);
    }

    private Set<String> checked() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (CheckRow checkRow : this.checks) {
            if (checkRow.on) {
                linkedHashSet.add(checkRow.type);
            }
        }
        return linkedHashSet;
    }

    private void bindParty() {
        LinearLayout linearLayout = this.partyList;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        JSONObject jSONObject = this.me;
        if (jSONObject != null) {
            this.partyList.addView(memberRow(jSONObject, true));
        }
        JSONObject jSONObject2 = this.coop;
        JSONArray jSONArray = null;
        JSONObject optJSONObject = jSONObject2 == null ? null : jSONObject2.optJSONObject("mine");
        if (optJSONObject != null && typeOf(optJSONObject.optString("mode")) != null) {
            jSONArray = optJSONObject.optJSONArray("members");
        }
        for (int i = 0; jSONArray != null && i < jSONArray.length() && i < 2; i++) {
            JSONObject optJSONObject2 = jSONArray.optJSONObject(i);
            if (optJSONObject2 != null && this.me != null && !optJSONObject2.optString("id").equals(this.me.optString("id"))) {
                this.partyList.addView(memberRow(optJSONObject2, false));
            }
        }
        if (this.partyList.getChildCount() < 3) {
            Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, "+  ПОЗВАТЬ");
            plate.textSp = 12.0f;
            plate.align = 8388611;
            plate.textLeft = 0.12f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda46
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2637lambda$bindParty$51$rustalkercopMpLobby(view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(40.0f));
            layoutParams.topMargin = px(6.0f);
            this.partyList.addView(plate, layoutParams);
        }
    }

    /* renamed from: lambda$bindParty$51$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2637lambda$bindParty$51$rustalkercopMpLobby(View view) {
        this.host.openSocial();
    }

    private void startSearch(Set<String> set) {
        if (ready()) {
            for (CheckRow checkRow : this.checks) {
                checkRow.on = set.contains(checkRow.type);
                checkRow.invalidate();
            }
            this.prefs.edit().putStringSet(PREF_CHECKED, checked()).apply();
            log("быстрый поиск: режимы " + String.valueOf(checked()));
            m2670lambda$findStep$53$rustalkercopMpLobby(beginSearchUi("ПОИСК БОЯ"), checked());
        }
    }

    private int beginSearchUi(String str) {
        show(this.search);
        this.searching = true;
        this.searchStart = SystemClock.elapsedRealtime();
        this.searchRoom = null;
        this.queued = false;
        this.queueOwn = false;
        this.waitHostSince = 0L;
        this.searchTitle.setText(str);
        this.radar.spin = true;
        this.ui.removeCallbacks(this.clock);
        this.ui.post(this.clock);
        int i = this.searchSeq + 1;
        this.searchSeq = i;
        return i;
    }

    private boolean ready() {
        if (this.launchedAt != 0 && SystemClock.elapsedRealtime() - this.launchedAt < LAUNCH_GUARD_MS) {
            log("поиск не начат: игра уже запускается");
            say("Игра уже запускается");
            return false;
        }
        if (this.me == null) {
            say("Сначала заведите сталкера в «Сталкерах»");
            this.host.openSocial();
            return false;
        }
        if (this.host.gameDir() != null) {
            return true;
        }
        say("Сначала установите игру");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: findStep, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m2670lambda$findStep$53$rustalkercopMpLobby(final int i, final Set<String> set) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2672lambda$findStep$55$rustalkercopMpLobby(i, set);
            }
        });
    }

    /* renamed from: lambda$findStep$55$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2672lambda$findStep$55$rustalkercopMpLobby(final int i, final Set set) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("coop?me=" + this.me.optString("id") + "&g=cop");
            if (reply.ok()) {
                jSONObject = reply.body;
            }
        } catch (Exception e) {
            log("поиск: список боёв: " + String.valueOf(e));
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2671lambda$findStep$54$rustalkercopMpLobby(i, jSONObject, set);
            }
        });
    }

    /* renamed from: lambda$findStep$54$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2671lambda$findStep$54$rustalkercopMpLobby(final int i, JSONObject jSONObject, final Set set) {
        Set set2;
        long j;
        String str;
        JSONArray jSONArray;
        String typeOf;
        int i2;
        if (this.searching && i == this.searchSeq) {
            if (jSONObject != null) {
                this.coop = jSONObject;
            } else {
                log("поиск: список боёв не получен");
            }
            long elapsedRealtime = SystemClock.elapsedRealtime();
            JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("mine");
            String str2 = "СОПЕРНИК НАЙДЕН";
            if (this.queued && jSONObject != null) {
                JSONArray optJSONArray = optJSONObject == null ? null : optJSONObject.optJSONArray("members");
                if (optJSONObject == null || !optJSONObject.optString("id").equals(this.searchRoom)) {
                    log("свой бой " + this.searchRoom + " пропал с сервера — ищу заново");
                    this.queued = false;
                    this.queueOwn = false;
                    this.searchRoom = null;
                    this.searchStart = elapsedRealtime;
                    this.searchTitle.setText("ПОИСК БОЯ");
                } else if (optJSONArray != null && optJSONArray.length() > 0) {
                    log("в бой " + this.searchRoom + " вступил " + optJSONArray.optJSONObject(0).optString("nick") + " — запускаю игру");
                    this.queued = false;
                    this.searchTitle.setText("СОПЕРНИК НАЙДЕН");
                    bindParty();
                    m2677lambda$launchMine$64$rustalkercopMpLobby(i);
                    return;
                }
            }
            if (this.queued && optJSONObject != null && "host".equals(optJSONObject.optString("role")) && elapsedRealtime - this.queueSince >= BOTS_AFTER_MS && this.prefs.getBoolean("mp_bots", true)) {
                log("за 15 с никто не вступил в " + this.searchRoom + " — запускаю бой с ботами");
                this.queued = false;
                this.searchTitle.setText("БОЙ С БОТАМИ");
                bindParty();
                m2677lambda$launchMine$64$rustalkercopMpLobby(i);
                return;
            }
            boolean z = this.queued;
            if (z && this.queueOwn) {
                this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda76
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m2669lambda$findStep$52$rustalkercopMpLobby(i, set);
                    }
                }, 2000L);
                return;
            }
            if (!z || elapsedRealtime - this.queueSince < QUEUE_ANY_MS || this.prefs.getBoolean("mp_bots", true)) {
                set2 = set;
            } else {
                set2 = new LinkedHashSet();
                for (String[] strArr : GameFiles.MP_TYPES) {
                    set2.add(strArr[0]);
                }
            }
            long optLong = (!this.queued || optJSONObject == null) ? Long.MAX_VALUE : optJSONObject.optLong("at");
            JSONArray optJSONArray2 = jSONObject == null ? null : jSONObject.optJSONArray("open");
            int i3 = 0;
            int i4 = 0;
            int i5 = 0;
            JSONObject jSONObject2 = null;
            JSONObject jSONObject3 = null;
            while (true) {
                j = elapsedRealtime;
                long j2 = optLong;
                if (optJSONArray2 == null || i3 >= optJSONArray2.length()) {
                    break;
                }
                JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i3);
                if (optJSONObject2 == null) {
                    jSONArray = optJSONArray2;
                    typeOf = null;
                } else {
                    jSONArray = optJSONArray2;
                    typeOf = typeOf(optJSONObject2.optString("mode"));
                }
                String str3 = str2;
                int i6 = i3;
                if (typeOf != null) {
                    if (optJSONObject2.optInt("size", 1) < optJSONObject2.optInt("max", 8)) {
                        String substring = optJSONObject2.optString("mode").substring(optJSONObject2.optString("mode").indexOf(58) + 1);
                        if (!GameFiles.isSpArena(map(typeOf)) ? !GameFiles.isSpArena(substring) : substring.equals(map(typeOf))) {
                            if (optJSONObject2.optBoolean("ready")) {
                                i4++;
                            } else {
                                int i7 = i4;
                                if (optJSONObject2.optBoolean("queue")) {
                                    i5++;
                                }
                                i4 = i7;
                            }
                            if (set2.contains(typeOf)) {
                                if (optJSONObject2.optBoolean("ready")) {
                                    if (jSONObject3 == null || optJSONObject2.optInt("size") > jSONObject3.optInt("size")) {
                                        jSONObject3 = optJSONObject2;
                                    }
                                } else if (optJSONObject2.optBoolean("queue")) {
                                    long optLong2 = optJSONObject2.optLong("at");
                                    if (optLong2 <= j2 && ((optLong2 != j2 || this.searchRoom == null || optJSONObject2.optString("id").compareTo(this.searchRoom) <= 0) && (jSONObject2 == null || optLong2 < jSONObject2.optLong("at")))) {
                                        jSONObject2 = optJSONObject2;
                                    }
                                }
                            }
                            i3 = i6 + 1;
                            optJSONArray2 = jSONArray;
                            elapsedRealtime = j;
                            optLong = j2;
                            str2 = str3;
                        }
                    }
                    i2 = i4;
                } else {
                    i2 = i4;
                }
                i4 = i2;
                i3 = i6 + 1;
                optJSONArray2 = jSONArray;
                elapsedRealtime = j;
                optLong = j2;
                str2 = str3;
            }
            String str4 = str2;
            int i8 = i4;
            int i9 = i5;
            if (jSONObject3 == null) {
                jSONObject3 = jSONObject2;
            }
            if (jSONObject3 != null) {
                str = ", выбран " + jSONObject3.optString("id") + " " + jSONObject3.optString("mode") + " " + jSONObject3.optInt("size") + "/" + jSONObject3.optInt("max") + (jSONObject3.optBoolean("ready") ? "" : " (ждёт соперника)");
            } else {
                str = ", подходящих нет";
            }
            log("поиск: готовых боёв " + i8 + ", в очереди " + i9 + str);
            if (jSONObject3 == null) {
                if (this.queued || j - this.searchStart < FIND_MS) {
                    this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda77
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m2670lambda$findStep$53$rustalkercopMpLobby(i, set);
                        }
                    }, 2000L);
                    return;
                }
                String str5 = (String) new ArrayList(set).get((int) (Math.random() * r2.size()));
                log("поиск: за 7 с готовых боёв нет — собираю свой и жду соперника");
                createAndQueue(str5, GameFiles.isSpArena(map(str5)) ? map(str5) : randomMap(str5), i);
                return;
            }
            this.searchTitle.setText(jSONObject3.optBoolean("ready") ? "БОЙ НАЙДЕН" : str4);
            if (this.queued) {
                log("ухожу из своего боя " + this.searchRoom + " в " + jSONObject3.optString("id"));
            }
            this.queued = false;
            this.searchRoom = null;
            joinAndStart(jSONObject3, i);
        }
    }

    private String randomMap(String str) {
        ArrayList arrayList = new ArrayList();
        for (String str2 : maps(str)) {
            if (have(str2) && !GameFiles.isSpArena(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList.isEmpty() ? map(str) : (String) arrayList.get((int) (Math.random() * arrayList.size()));
    }

    private void joinAndStart(JSONObject jSONObject, final int i) {
        log("вход в бой " + jSONObject.optString("id") + " " + jSONObject.optString("mode"));
        post(SocialApi.body("action", "join", "room", jSONObject.optString("id")), new Done() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda11
            @Override // ru.stalker.cop.MpLobby.Done
            public final void done(ShopApi.Reply reply) {
                MpLobby.this.m2674lambda$joinAndStart$57$rustalkercopMpLobby(i, reply);
            }
        });
    }

    /* renamed from: lambda$joinAndStart$57$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2674lambda$joinAndStart$57$rustalkercopMpLobby(final int i, ShopApi.Reply reply) {
        String str;
        if (this.searching && i == this.searchSeq) {
            if (reply == null || !reply.ok()) {
                if (reply == null) {
                    str = "нет связи";
                } else {
                    str = reply.code + " " + SocialApi.error(reply);
                }
                log("вход: отказ " + str);
                say(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
                this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda47
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m2673lambda$joinAndStart$56$rustalkercopMpLobby(i);
                    }
                }, 1500L);
                return;
            }
            m2677lambda$launchMine$64$rustalkercopMpLobby(i);
        }
    }

    /* renamed from: lambda$joinAndStart$56$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2673lambda$joinAndStart$56$rustalkercopMpLobby(int i) {
        m2670lambda$findStep$53$rustalkercopMpLobby(i, checked());
    }

    private void createAndQueue(final String str, final String str2, final int i) {
        log("сбор боя в очередь " + str + ":" + str2 + (have(str2) ? "" : " (карту нужно скачать)"));
        StringBuilder sb = new StringBuilder();
        sb.append(str);
        sb.append(":");
        sb.append(str2);
        post(SocialApi.body("action", "create", "open", true, "mode", sb.toString(), "proto", 3), new Done() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda40
            @Override // ru.stalker.cop.MpLobby.Done
            public final void done(ShopApi.Reply reply) {
                MpLobby.this.m2668lambda$createAndQueue$60$rustalkercopMpLobby(i, str, str2, reply);
            }
        });
    }

    /* renamed from: lambda$createAndQueue$60$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2668lambda$createAndQueue$60$rustalkercopMpLobby(final int i, final String str, final String str2, ShopApi.Reply reply) {
        String str3;
        if (this.searching && i == this.searchSeq) {
            if (reply == null || !reply.ok()) {
                if (reply == null) {
                    str3 = "нет связи";
                } else {
                    str3 = reply.code + " " + SocialApi.error(reply);
                }
                log("сбор: отказ " + str3);
                if (reply != null && reply.code == 429) {
                    this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m2666lambda$createAndQueue$58$rustalkercopMpLobby(i, str, str2);
                        }
                    }, 5000L);
                    return;
                }
                say(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
                stopSearchUi();
                flushLog("ошибка сбора");
                return;
            }
            JSONObject optJSONObject = reply.body == null ? null : reply.body.optJSONObject("room");
            this.searchRoom = optJSONObject != null ? optJSONObject.optString("id", null) : null;
            this.queued = true;
            this.queueSince = SystemClock.elapsedRealtime();
            this.searchTitle.setText("ЖДУ СОПЕРНИКА");
            log("жду соперника: бой " + this.searchRoom + " в очереди");
            if (!have(str2) && !DownloadService.state.running) {
                this.host.startMpDownload(Collections.singletonList(str2));
            }
            this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MpLobby.this.m2667lambda$createAndQueue$59$rustalkercopMpLobby(i);
                }
            }, 2000L);
        }
    }

    /* renamed from: lambda$createAndQueue$58$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2666lambda$createAndQueue$58$rustalkercopMpLobby(int i, String str, String str2) {
        if (this.searching && i == this.searchSeq) {
            createAndQueue(str, str2, i);
        }
    }

    /* renamed from: lambda$createAndQueue$59$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2667lambda$createAndQueue$59$rustalkercopMpLobby(int i) {
        m2670lambda$findStep$53$rustalkercopMpLobby(i, checked());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: launchMine, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m2677lambda$launchMine$64$rustalkercopMpLobby(final int i) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda45
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2679lambda$launchMine$67$rustalkercopMpLobby(i);
            }
        });
    }

    /* renamed from: lambda$launchMine$67$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2679lambda$launchMine$67$rustalkercopMpLobby(final int i) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("coop?me=" + this.me.optString("id") + "&g=cop");
            if (reply.ok()) {
                jSONObject = reply.body;
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2678lambda$launchMine$66$rustalkercopMpLobby(i, jSONObject);
            }
        });
    }

    /* renamed from: lambda$launchMine$66$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2678lambda$launchMine$66$rustalkercopMpLobby(final int i, JSONObject jSONObject) {
        String str;
        if (this.searching && i == this.searchSeq) {
            JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("mine");
            if (optJSONObject == null) {
                log("своя комната не найдена (распущена?) — ищу другой бой");
                say("Бой распущен — ищу другой");
                m2670lambda$findStep$53$rustalkercopMpLobby(i, checked());
                return;
            }
            this.coop = jSONObject;
            if ("host".equals(optJSONObject.optString("role"))) {
                this.searchRoom = optJSONObject.optString("id");
            }
            String dmMap = CoopApi.dmMap(optJSONObject.optString("mode"));
            if (dmMap != null && !have(dmMap)) {
                downloadThen(dmMap, new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda54
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m2675lambda$launchMine$61$rustalkercopMpLobby(i);
                    }
                });
                return;
            }
            if (!"host".equals(optJSONObject.optString("role")) && optJSONObject.optBoolean("waitReady") && !optJSONObject.optBoolean("ready")) {
                long elapsedRealtime = SystemClock.elapsedRealtime();
                if (this.waitHostSince == 0) {
                    this.waitHostSince = elapsedRealtime;
                    log("жду командира: комната " + optJSONObject.optString("id") + " ещё не открыта на пересылке");
                    say("Соперник найден! Командир загружает карту — обычно до минуты. Не отменяйте поиск");
                }
                if (elapsedRealtime - this.waitHostSince <= WAIT_HOST_MS) {
                    this.searchTitle.setText("КОМАНДИР ГРУЗИТ БОЙ");
                    this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda57
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m2677lambda$launchMine$64$rustalkercopMpLobby(i);
                        }
                    }, 2500L);
                    return;
                }
                log("командир не открыл бой за 150 с — ухожу и ищу другой");
                this.waitHostSince = 0L;
                post(SocialApi.body("action", "leave", "room", optJSONObject.optString("id")), new Done() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda55
                    @Override // ru.stalker.cop.MpLobby.Done
                    public final void done(ShopApi.Reply reply) {
                        MpLobby.lambda$launchMine$62(reply);
                    }
                });
                this.searchStart = elapsedRealtime;
                this.searchTitle.setText("ПОИСК БОЯ");
                this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda56
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m2676lambda$launchMine$63$rustalkercopMpLobby(i);
                    }
                }, 1500L);
                return;
            }
            this.waitHostSince = 0L;
            log("запуск игры: комната " + optJSONObject.optString("id") + " " + optJSONObject.optString("mode") + ", роль " + optJSONObject.optString("role") + ", игроков " + optJSONObject.optInt("size") + "/" + optJSONObject.optInt("max") + ", пересылка " + optJSONObject.optString("relay"));
            String optString = optJSONObject.optString("id");
            boolean equals = "host".equals(optJSONObject.optString("role"));
            this.searchRoom = null;
            stopSearchUi();
            show(this.hub);
            this.launchedAt = SystemClock.elapsedRealtime();
            String startCoop = this.host.startCoop(optJSONObject, this.me.optString("nick"));
            if (startCoop == null) {
                flushLog("запуск боя");
                return;
            }
            this.launchedAt = 0L;
            if (equals) {
                str = " — распускаю свой бой " + optString;
            } else {
                str = "";
            }
            log("запуск не начался: " + startCoop + str);
            say(startCoop);
            if (equals) {
                post(SocialApi.body("action", "leave", "room", optString), new Done() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda58
                    @Override // ru.stalker.cop.MpLobby.Done
                    public final void done(ShopApi.Reply reply) {
                        MpLobby.lambda$launchMine$65(reply);
                    }
                });
            }
            flushLog("ошибка запуска");
        }
    }

    /* renamed from: lambda$launchMine$63$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2676lambda$launchMine$63$rustalkercopMpLobby(int i) {
        m2670lambda$findStep$53$rustalkercopMpLobby(i, checked());
    }

    private void downloadThen(final String str, final Runnable runnable) {
        DownloadService.State state = DownloadService.state;
        if (state.running && !"mp".equals(state.mod)) {
            log("карта " + str + ": занята другой загрузкой");
            say("Сейчас идёт другая загрузка — дождитесь её окончания");
            stopSearchUi();
            return;
        }
        log("карта " + str + ": скачиваю");
        if (!state.running) {
            this.host.startMpDownload(Collections.singletonList(str));
        }
        this.searchTitle.setText("КАРТА «" + GameFiles.dmMapName(str).toUpperCase(SocialViews.RU) + "»");
        this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.MpLobby.4
            @Override // java.lang.Runnable
            public void run() {
                String str2;
                if (MpLobby.this.searching) {
                    DownloadService.State state2 = DownloadService.state;
                    if (MpLobby.this.have(str)) {
                        MpLobby.this.log("карта " + str + ": скачана");
                        runnable.run();
                        return;
                    }
                    if (!state2.running && state2.error != null) {
                        MpLobby.this.log("карта " + str + ": ошибка загрузки: " + state2.error);
                        MpLobby.this.say(state2.error);
                        MpLobby.this.stopSearchUi();
                        MpLobby.this.flushLog("ошибка загрузки карты");
                        return;
                    }
                    long j = state2.done;
                    long j2 = state2.total;
                    TextView textView = MpLobby.this.searchTime;
                    if (j2 > 0) {
                        str2 = Math.round((j * 100.0f) / j2) + "%";
                    } else {
                        str2 = "…";
                    }
                    textView.setText(str2);
                    MpLobby.this.ui.postDelayed(this, 500L);
                }
            }
        }, 500L);
    }

    private void cancelSearch(boolean z) {
        String str;
        String str2 = this.searchRoom;
        if (str2 != null) {
            str = ", распускаю свой бой " + str2;
        } else {
            str = "";
        }
        log("поиск отменён" + str);
        flushLog("отмена поиска");
        this.searchSeq = this.searchSeq + 1;
        stopSearchUi();
        if (str2 != null) {
            post(SocialApi.body("action", "leave", "room", str2), new Done() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda4
                @Override // ru.stalker.cop.MpLobby.Done
                public final void done(ShopApi.Reply reply) {
                    MpLobby.lambda$cancelSearch$68(reply);
                }
            });
        }
        this.searchRoom = null;
        this.queued = false;
        if (z) {
            show(this.hub);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopSearchUi() {
        this.searching = false;
        this.radar.spin = false;
        this.ui.removeCallbacks(this.clock);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void log(String str) {
        synchronized (this.log) {
            if (this.log.length() < 60000) {
                StringBuilder sb = this.log;
                sb.append(new SimpleDateFormat("HH:mm:ss.SSS", Locale.ROOT).format(new Date()));
                sb.append(' ');
                sb.append(str);
                sb.append('\n');
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void flushLog(String str) {
        if (this.me == null) {
            return;
        }
        synchronized (this.log) {
            if (this.log.length() == 0) {
                return;
            }
            String sb = this.log.toString();
            this.log.setLength(0);
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("model", Build.MANUFACTURER + " " + Build.MODEL);
                jSONObject.put("android", Build.VERSION.RELEASE);
                jSONObject.put("soc", Build.VERSION.SDK_INT >= 31 ? Build.SOC_MODEL : Build.HARDWARE);
            } catch (Exception unused) {
            }
            String str2 = "";
            try {
                str2 = this.ctx.getPackageManager().getPackageInfo(this.ctx.getPackageName(), 0).versionName;
            } catch (Exception unused2) {
            }
            String str3 = str2;
            String str4 = this.session;
            int i = this.logSeq;
            this.logSeq = i + 1;
            final JSONObject body = SocialApi.body("session", str4, "seq", Integer.valueOf(i), "reason", str, "launcher", str3, "device", jSONObject, "events", sb);
            this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda63
                @Override // java.lang.Runnable
                public final void run() {
                    SocialApi.post("mp-log", body);
                }
            });
        }
    }

    private void post(final JSONObject jSONObject, final Done done) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda60
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2687lambda$post$71$rustalkercopMpLobby(jSONObject, done);
            }
        });
    }

    /* renamed from: lambda$post$71$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2687lambda$post$71$rustalkercopMpLobby(JSONObject jSONObject, final Done done) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("coop", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.Done.this.done(reply);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void show(FrameLayout frameLayout) {
        FrameLayout frameLayout2;
        FrameLayout[] frameLayoutArr = {this.hub, this.modes, this.search};
        for (int i = 0; i < 3; i++) {
            FrameLayout frameLayout3 = frameLayoutArr[i];
            frameLayout3.setVisibility(frameLayout3 == frameLayout ? 0 : 8);
        }
        if (this.top.getParent() != null) {
            ((ViewGroup) this.top.getParent()).removeView(this.top);
        }
        if (frameLayout != this.search) {
            frameLayout2 = frameLayout;
            CopHome.put(frameLayout2, this.top, 0.0f, 0.0f, 800.0f, 44.0f);
        } else {
            frameLayout2 = frameLayout;
        }
        this.bg.setImageResource((frameLayout2 == this.hub && this.tab == 0) ? hubBg() : ru.stalker.soc.R.drawable.cop__h_hero1);
        frameLayout2.setAlpha(0.0f);
        frameLayout2.animate().alpha(1.0f).setDuration(180L).start();
    }

    private int hubBg() {
        return this.heroFailed ? ru.stalker.soc.R.drawable.cop__lb_bg : ru.stalker.soc.R.drawable.cop__lb_bg3d;
    }

    private FrameLayout screen() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setClipChildren(false);
        frameLayout.setVisibility(8);
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void say(String str) {
        this.toast.setText(str);
        this.toast.setVisibility(0);
        this.toast.setAlpha(1.0f);
        this.ui.removeCallbacks(this.hideToast);
        this.ui.postDelayed(this.hideToast, 3000L);
    }

    /* renamed from: ru.stalker.cop.MpLobby$5, reason: invalid class name */
    class AnonymousClass5 implements Runnable {
        AnonymousClass5() {
        }

        /* renamed from: lambda$run$0$ru-stalker-cop-MpLobby$5, reason: not valid java name */
        /* synthetic */ void m2705lambda$run$0$rustalkercopMpLobby$5() {
            MpLobby.this.toast.setVisibility(8);
        }

        @Override // java.lang.Runnable
        public void run() {
            MpLobby.this.toast.animate().alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: ru.stalker.cop.MpLobby$5$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MpLobby.AnonymousClass5.this.m2705lambda$run$0$rustalkercopMpLobby$5();
                }
            }).start();
        }
    }

    private TextView note(String str) {
        TextView label = CopHome.label(this.ctx, str, 11.5f, DIM, COND_REG, 0.02f);
        label.setPadding(0, px(4.0f), 0, px(6.0f));
        return label;
    }

    private View action(String str, View.OnClickListener onClickListener) {
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_go, str);
        plate.textSp = 13.0f;
        plate.setOnClickListener(onClickListener);
        plate.setLayoutParams(new LinearLayout.LayoutParams(-1, px(46.0f)));
        return plate;
    }

    private TextView header(String str) {
        TextView fit = fit(CopHome.label(this.ctx, str, 16.0f, ICE, COND, 0.1f));
        fit.setCompoundDrawablesRelativeWithIntrinsicBounds(new Bar(this.ctx), (Drawable) null, (Drawable) null, (Drawable) null);
        fit.setCompoundDrawablePadding(px(6.0f));
        fit.setPadding(0, 0, 0, px(4.0f));
        return fit;
    }

    private View roomRow(String str, String str2, String str3, String str4, View.OnClickListener onClickListener) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(10.0f), 0, px(6.0f), 0);
        linearLayout.setBackground(rowBg());
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        Context context = this.ctx;
        String str5 = str.toUpperCase(SocialViews.RU) + " · " + str2.toUpperCase(SocialViews.RU);
        Typeface typeface = COND;
        linearLayout2.addView(fit(CopHome.label(context, str5, 12.5f, ICE, typeface, 0.04f)));
        linearLayout2.addView(fit(CopHome.label(this.ctx, "Командир: " + str3, 10.0f, DIM, COND_REG, 0.02f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(CopHome.label(this.ctx, str4, 12.0f, ICE, typeface, 0.04f));
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.cop__lb_small, "ВОЙТИ");
        plate.textSp = 11.0f;
        plate.setOnClickListener(onClickListener);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(88.0f), px(30.0f));
        layoutParams.leftMargin = px(10.0f);
        linearLayout.addView(plate, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams2.topMargin = px(6.0f);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    /* JADX WARN: Code restructure failed: missing block: B:24:0x0120, code lost:
    
        if (r11.length() <= 4) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0122, code lost:
    
        r1.append((java.lang.CharSequence) "   +").append((java.lang.CharSequence) java.lang.String.valueOf(r11.length() - 4));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private android.view.View liveRow(org.json.JSONObject r11) {
        /*
            Method dump skipped, instructions count: 365
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.MpLobby.liveRow(org.json.JSONObject):android.view.View");
    }

    /* renamed from: lambda$liveRow$72$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2680lambda$liveRow$72$rustalkercopMpLobby(JSONObject jSONObject, View view) {
        showCard(jSONObject.optString("id"), jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCard(final String str, JSONObject jSONObject) {
        if (str == null || str.isEmpty()) {
            return;
        }
        closeCard();
        final FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackgroundColor(-268106748);
        frameLayout.setClickable(true);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m2696lambda$showCard$73$rustalkercopMpLobby(view);
            }
        });
        this.cardLayer = frameLayout;
        this.root.addView(frameLayout, match());
        FrameLayout frameLayout2 = new FrameLayout(this.ctx);
        frameLayout2.setClipChildren(false);
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(px(800.0f), px(400.0f), 17));
        final Panel panel = new Panel(this.ctx);
        CopHome.put(frameLayout2, panel, 110.0f, 34.0f, 580.0f, 332.0f);
        fillCard(panel, jSONObject, null);
        frameLayout.setAlpha(0.0f);
        frameLayout.animate().alpha(1.0f).setDuration(160L).start();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2698lambda$showCard$75$rustalkercopMpLobby(str, frameLayout, panel);
            }
        });
    }

    /* renamed from: lambda$showCard$73$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2696lambda$showCard$73$rustalkercopMpLobby(View view) {
        closeCard();
    }

    /* renamed from: lambda$showCard$75$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2698lambda$showCard$75$rustalkercopMpLobby(String str, final FrameLayout frameLayout, final Panel panel) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("mp?v=card&id=" + str);
            if (reply.ok()) {
                jSONObject = reply.body;
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m2697lambda$showCard$74$rustalkercopMpLobby(frameLayout, jSONObject, panel);
            }
        });
    }

    /* renamed from: lambda$showCard$74$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2697lambda$showCard$74$rustalkercopMpLobby(FrameLayout frameLayout, JSONObject jSONObject, Panel panel) {
        if (this.cardLayer != frameLayout || jSONObject == null) {
            return;
        }
        fillCard(panel, jSONObject.optJSONObject("profile"), jSONObject);
    }

    private void closeCard() {
        FrameLayout frameLayout = this.cardLayer;
        if (frameLayout == null) {
            return;
        }
        this.root.removeView(frameLayout);
        this.cardLayer = null;
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x0198  */
    /* JADX WARN: Removed duplicated region for block: B:101:0x0184  */
    /* JADX WARN: Removed duplicated region for block: B:102:0x017a  */
    /* JADX WARN: Removed duplicated region for block: B:103:0x013f  */
    /* JADX WARN: Removed duplicated region for block: B:104:0x0122  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0115  */
    /* JADX WARN: Removed duplicated region for block: B:106:0x00c1  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x00a7  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0105  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x011f  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x013b  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0178  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0182  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0196  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x01ac  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x01bf  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x01ca  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x01dd  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x01f2  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0217 A[LOOP:0: B:49:0x0213->B:51:0x0217, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x02a9  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x02de  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0311  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0346  */
    /* JADX WARN: Removed duplicated region for block: B:73:0x03ac  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x03bf  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x034c  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0314  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x02e8  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x02ab  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x01f5  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x01e0  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x01cd  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x01c2  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x01af  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void fillCard(ru.stalker.cop.MpLobby.Panel r33, final org.json.JSONObject r34, org.json.JSONObject r35) {
        /*
            Method dump skipped, instructions count: 1011
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.MpLobby.fillCard(ru.stalker.cop.MpLobby$Panel, org.json.JSONObject, org.json.JSONObject):void");
    }

    private View personRow(final JSONObject jSONObject, String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(8.0f), 0, px(10.0f), 0);
        linearLayout.setBackground(rowBg());
        if (str != null && !str.isEmpty()) {
            TextView label = CopHome.label(this.ctx, str, 11.0f, str.startsWith("●") ? GREEN : -38323, COND, 0.04f);
            label.setMinWidth(px(46.0f));
            linearLayout.addView(label);
        }
        Portrait portrait = new Portrait(this.ctx);
        portrait.set(SocialArt.avatar(this.ctx, jSONObject.optInt("portrait", 1)), false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(32.0f), px(32.0f));
        layoutParams.rightMargin = px(10.0f);
        linearLayout.addView(portrait, layoutParams);
        int rankIn = MpHq.rankIn(jSONObject);
        if (rankIn >= 0) {
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(22.0f), px(22.0f));
            layoutParams2.rightMargin = px(6.0f);
            linearLayout.addView(new MpHq.RankBadge(this.ctx, rankIn), layoutParams2);
        }
        Context context = this.ctx;
        String optString = jSONObject.optString("nick");
        int nickColor = HubViews.nickColor(jSONObject, ICE);
        Typeface typeface = COND;
        linearLayout.addView(fit(CopHome.label(context, optString, 13.0f, nickColor, typeface, 0.04f)), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(CopHome.label(this.ctx, str2, 11.0f, DIM, typeface, 0.06f));
        if (rankIn >= 0) {
            linearLayout.setClickable(true);
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$$ExternalSyntheticLambda34
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m2684lambda$personRow$76$rustalkercopMpLobby(jSONObject, view);
                }
            });
        }
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams3.topMargin = px(5.0f);
        linearLayout.setLayoutParams(layoutParams3);
        return linearLayout;
    }

    /* renamed from: lambda$personRow$76$ru-stalker-cop-MpLobby, reason: not valid java name */
    /* synthetic */ void m2684lambda$personRow$76$rustalkercopMpLobby(JSONObject jSONObject, View view) {
        showCard(jSONObject.optString("id"), jSONObject);
    }

    private View memberRow(JSONObject jSONObject, boolean z) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(6.0f), 0, px(8.0f), 0);
        linearLayout.setBackground(rowBg());
        Portrait portrait = new Portrait(this.ctx);
        portrait.set(SocialArt.avatar(this.ctx, jSONObject.optInt("portrait", 1)), false);
        portrait.online = true;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(36.0f), px(36.0f));
        layoutParams.rightMargin = px(8.0f);
        linearLayout.addView(portrait, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        Context context = this.ctx;
        String upperCase = jSONObject.optString("nick").toUpperCase(SocialViews.RU);
        Typeface typeface = COND;
        linearLayout2.addView(fit(CopHome.label(context, upperCase, 13.0f, ICE, typeface, 0.04f)));
        int rankIn = MpHq.rankIn(jSONObject);
        Context context2 = this.ctx;
        if (rankIn >= 0) {
            str = MpHq.rankTitle(rankIn).toUpperCase(SocialViews.RU) + " · ";
        } else {
            str = "";
        }
        linearLayout2.addView(fit(CopHome.label(context2, str + "УР. " + level(jSONObject), 9.5f, rankIn >= 0 ? MpHq.rankColor(rankIn) : DIM, typeface, 0.06f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (z) {
            linearLayout.addView(new View(this.ctx) { // from class: ru.stalker.cop.MpLobby.8
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 12, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.42f, -868018, this.pp);
                }
            }, new LinearLayout.LayoutParams(px(22.0f), px(22.0f)));
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(44.0f));
        layoutParams2.topMargin = px(6.0f);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    private Drawable rowBg() {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-870968300, -1727132403});
        gradientDrawable.setStroke(px(1.0f), 872415231);
        return gradientDrawable;
    }

    static int level(JSONObject jSONObject) {
        int optInt = jSONObject.optInt("level", 0);
        return optInt > 0 ? optInt : levelOf(jSONObject.optLong("xp"));
    }

    static long levelStart(int i) {
        return Math.round(Math.pow(Math.max(0, i - 1), 1.75d) * 100.0d);
    }

    static int levelOf(long j) {
        int i = 1;
        while (i < 100) {
            int i2 = i + 1;
            if (levelStart(i2) > j) {
                break;
            }
            i = i2;
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(CopHome.dp(this.ctx, f));
    }

    static int shade(int i, float f, int i2) {
        return Math.round((i & 255) * f) | (i2 << 24) | (Math.round(((i >> 16) & 255) * f) << 16) | (Math.round(((i >> 8) & 255) * f) << 8);
    }

    static TextView fit(TextView textView) {
        textView.setSingleLine(true);
        textView.setMaxLines(1);
        textView.setAutoSizeTextTypeUniformWithConfiguration(7, Math.max(8, Math.round(textView.getTextSize() / textView.getResources().getDisplayMetrics().scaledDensity)), 1, 2);
        return textView;
    }

    static void shrink(Paint paint, String str, float f) {
        float measureText = paint.measureText(str);
        if (measureText <= f || f <= 0.0f) {
            return;
        }
        paint.setTextSize((paint.getTextSize() * f) / measureText);
    }

    private static FrameLayout.LayoutParams match() {
        return new FrameLayout.LayoutParams(-1, -1);
    }

    static final class Plate extends View {
        int align;
        private Bitmap bmp;
        private final RectF dst;
        int icon;
        boolean italic;
        private final Paint p;
        private float press;
        private final Rect src;
        String sub;
        float textLeft;
        float textSp;
        String title;

        Plate(Context context, int i, String str) {
            super(context);
            this.icon = -1;
            this.align = 17;
            this.textSp = 14.0f;
            this.textLeft = 0.1f;
            this.p = new Paint(3);
            this.src = new Rect();
            this.dst = new RectF();
            this.title = str;
            setImage(i);
            setClickable(true);
        }

        void setImage(int i) {
            this.bmp = MpLobby.bitmap(getContext(), i);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                this.press = 1.0f;
                invalidate();
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                this.press = 0.0f;
                invalidate();
            }
            return super.onTouchEvent(motionEvent);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            Canvas canvas2;
            float f3;
            float width = getWidth();
            float height = getHeight();
            if (this.bmp != null) {
                int min = Math.min(this.bmp.getWidth() / 3, Math.round(this.bmp.getHeight() * 0.9f));
                float min2 = Math.min(min * (height / r2.getHeight()), width / 3.0f);
                this.p.setAlpha(255);
                this.src.set(0, 0, min, this.bmp.getHeight());
                this.dst.set(0.0f, 0.0f, min2, height);
                canvas.drawBitmap(this.bmp, this.src, this.dst, this.p);
                this.src.set(min, 0, this.bmp.getWidth() - min, this.bmp.getHeight());
                float f4 = width - min2;
                this.dst.set(min2, 0.0f, f4, height);
                canvas.drawBitmap(this.bmp, this.src, this.dst, this.p);
                this.src.set(this.bmp.getWidth() - min, 0, this.bmp.getWidth(), this.bmp.getHeight());
                this.dst.set(f4, 0.0f, width, height);
                canvas.drawBitmap(this.bmp, this.src, this.dst, this.p);
            }
            if (this.press > 0.0f) {
                this.p.setColor(872415231);
                canvas.drawRect(0.04f * width, height * 0.12f, 0.96f * width, 0.88f * height, this.p);
            }
            float applyDimension = TypedValue.applyDimension(2, this.textSp, getResources().getDisplayMetrics());
            float f5 = height * 0.42f;
            this.p.setTypeface(this.italic ? Typeface.create(MpLobby.COND, 3) : MpLobby.COND);
            this.p.setTextSize(applyDimension);
            this.p.setLetterSpacing(0.06f);
            String str = this.title;
            if (str == null) {
                str = "";
            }
            String str2 = str;
            float min3 = Math.min(0.55f * height, 0.12f * width);
            if (this.align == 8388611) {
                f = ((1.0f - this.textLeft) * width) - min3;
                if (this.icon >= 0) {
                    f2 = f5 * 0.25f;
                }
                f2 = 0.0f;
            } else {
                f = width - (min3 * 2.0f);
                if (this.icon >= 0) {
                    f2 = f5 * 1.3f;
                }
                f2 = 0.0f;
            }
            MpLobby.shrink(this.p, str2, f - f2);
            float measureText = this.p.measureText(str2);
            float f6 = this.sub == null ? height / 2.0f : 0.43f * height;
            if (this.align == 8388611) {
                int i = this.icon;
                if (i >= 0) {
                    Icons.draw(canvas, i, (this.textLeft * width) - (0.9f * f5), height / 2.0f, f5 / 2.0f, this.press > 0.0f ? -1 : MpLobby.ACC_ICON, this.p);
                }
                f3 = (this.textLeft * width) + (this.icon >= 0 ? f5 * 0.25f : 0.0f);
                canvas2 = canvas;
            } else {
                int i2 = this.icon;
                float f7 = i2 >= 0 ? 1.3f * f5 : 0.0f;
                float f8 = (((width - measureText) - f7) / 2.0f) + f7;
                if (i2 >= 0) {
                    canvas2 = canvas;
                    Icons.draw(canvas2, i2, f8 - (0.75f * f5), height / 2.0f, f5 / 2.0f, MpLobby.ACC_ICON, this.p);
                } else {
                    canvas2 = canvas;
                }
                f3 = f8;
            }
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShadowLayer(applyDimension * 0.25f, 0.0f, 0.06f * applyDimension, -872415232);
            this.p.setColor(MpLobby.ICE);
            canvas2.drawText(str2, f3, f6 - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
            if (this.sub != null) {
                this.p.setTypeface(MpLobby.COND);
                this.p.setTextSize(applyDimension * 0.3f);
                this.p.setLetterSpacing(0.14f);
                this.p.setColor(MpLobby.ACC_TEXT);
                MpLobby.shrink(this.p, this.sub, width - (min3 * 2.0f));
                canvas2.drawText(this.sub, (width - this.p.measureText(this.sub)) / 2.0f, height * 0.8f, this.p);
            }
            this.p.clearShadowLayer();
        }
    }

    final class MapCard extends View {
        private Bitmap bmp;
        private final Path clip;
        private boolean download;
        private String name;
        private final Paint p;

        MapCard(Context context) {
            super(context);
            this.name = "";
            this.p = new Paint(3);
            this.clip = new Path();
            setClickable(true);
        }

        void set(int i, String str, boolean z) {
            this.bmp = MpLobby.bitmap(getContext(), i);
            this.name = str;
            this.download = z;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = height * 0.18f;
            this.clip.reset();
            this.clip.moveTo(f, 0.0f);
            this.clip.lineTo(width, 0.0f);
            this.clip.lineTo(width - f, height);
            this.clip.lineTo(0.0f, height);
            this.clip.close();
            canvas.save();
            canvas.clipPath(this.clip);
            if (this.bmp != null) {
                float max = Math.max(width / r2.getWidth(), height / this.bmp.getHeight());
                float width2 = this.bmp.getWidth() * max;
                float height2 = this.bmp.getHeight() * max;
                float f2 = (height - height2) * 0.4f;
                canvas.drawBitmap(this.bmp, (Rect) null, new RectF((width - width2) / 2.0f, f2, (width2 + width) / 2.0f, height2 + f2), this.p);
            }
            this.p.setShader(new LinearGradient(0.0f, height * 0.4f, 0.0f, height, 0, -536870912, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(height * 0.025f);
            this.p.setColor(MpLobby.tint(-1754834, 136));
            canvas.drawPath(this.clip, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(height * 0.2f);
            this.p.setLetterSpacing(0.04f);
            this.p.setColor(MpLobby.ICE);
            this.p.setShadowLayer(height * 0.05f, 0.0f, 0.0f, -16777216);
            String str = this.download ? "↓ " : "";
            String str2 = str + this.name;
            float f3 = f * 0.9f;
            MpLobby.shrink(this.p, str2, (width * 0.6f) - f3);
            canvas.drawText(str2, f3, height * 0.86f, this.p);
            this.p.clearShadowLayer();
        }
    }

    final class ModeCard extends View {
        private final Bitmap bmp;
        private final Path clip;
        int count;
        private final Paint p;
        boolean selected;
        private final long t0;
        final String title;
        final String type;

        ModeCard(Context context, String str, String str2, int i) {
            super(context);
            this.p = new Paint(3);
            this.clip = new Path();
            this.t0 = SystemClock.uptimeMillis();
            this.type = str;
            this.title = str2;
            this.bmp = MpLobby.bitmap(context, i);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = width * 0.16f;
            float f2 = this.selected ? 0.0f : 0.035f * width;
            this.clip.reset();
            this.clip.moveTo(f + f2, f2);
            this.clip.lineTo(width - f2, f2);
            float f3 = width - f;
            float f4 = height - f2;
            this.clip.lineTo(f3 - f2, f4);
            this.clip.lineTo(f2, f4);
            this.clip.close();
            if (this.selected) {
                float sin = (((float) Math.sin((SystemClock.uptimeMillis() - this.t0) / 380.0d)) * 0.5f) + 0.5f;
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(width * 0.05f);
                this.p.setColor(MpLobby.tint(-1754834, Math.round((sin * 70.0f) + 60.0f)));
                canvas.drawPath(this.clip, this.p);
                postInvalidateOnAnimation();
            }
            canvas.save();
            canvas.clipPath(this.clip);
            if (this.bmp != null) {
                float max = Math.max(width / r2.getWidth(), height / this.bmp.getHeight());
                float width2 = this.bmp.getWidth() * max;
                float height2 = this.bmp.getHeight() * max;
                this.p.setColorFilter(this.selected ? null : new PorterDuffColorFilter(1711276032, PorterDuff.Mode.SRC_ATOP));
                canvas.drawBitmap(this.bmp, (Rect) null, new RectF((width - width2) / 2.0f, (height - height2) / 2.0f, (width2 + width) / 2.0f, (height2 + height) / 2.0f), this.p);
                this.p.setColorFilter(null);
            }
            this.p.setStyle(Paint.Style.FILL);
            float f5 = height * 0.32f;
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, f5, -536870912, 0, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, f5, this.p);
            float f6 = height * 0.78f;
            this.p.setShader(new LinearGradient(0.0f, f6, 0.0f, height, 0, -436207616, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, f6, width, height, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(this.selected ? width * 0.02f : 0.008f * width);
            this.p.setColor(this.selected ? -38323 : 1442840575);
            canvas.drawPath(this.clip, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(width * 0.1f);
            this.p.setLetterSpacing(0.02f);
            this.p.setColor(MpLobby.ICE);
            this.p.setShadowLayer(0.02f * width, 0.0f, 0.0f, -16777216);
            List<String> wrap = wrap(this.title, f3 - (width * 0.12f));
            for (int i = 0; i < wrap.size(); i++) {
                float f7 = i;
                canvas.drawText(wrap.get(i), ((width * 0.05f) + f) - ((f7 * f) * 0.12f), (height * 0.1f) + (f7 * width * 0.115f), this.p);
            }
            this.p.setTextSize(width * 0.075f);
            this.p.setColor(-3550506);
            int i2 = this.count;
            String str = i2 > 0 ? i2 + " " + MpLobby.players(i2) : "ЖДЁТ ИГРОКОВ";
            MpLobby.shrink(this.p, str, width * 0.62f);
            float f8 = width * 0.14f;
            float f9 = height * 0.93f;
            Icons.draw(canvas, 4, f8, f9, width * 0.045f, -3550506, this.p);
            this.p.setStyle(Paint.Style.FILL);
            canvas.drawText(str, 0.22f * width, f9 - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
            this.p.clearShadowLayer();
        }

        private List<String> wrap(String str, float f) {
            ArrayList arrayList = new ArrayList();
            String str2 = "";
            for (String str3 : str.split(" ")) {
                String str4 = str2.isEmpty() ? str3 : str2 + " " + str3;
                if (this.p.measureText(str4) <= f || str2.isEmpty()) {
                    str2 = str4;
                } else {
                    arrayList.add(str2);
                    str2 = str3;
                }
            }
            if (!str2.isEmpty()) {
                arrayList.add(str2);
            }
            Iterator it = arrayList.iterator();
            float f2 = 0.0f;
            while (it.hasNext()) {
                f2 = Math.max(f2, this.p.measureText((String) it.next()));
            }
            if (f2 > f) {
                Paint paint = this.p;
                paint.setTextSize((paint.getTextSize() * f) / f2);
            }
            return arrayList;
        }
    }

    static Bitmap bitmap(Context context, int i) {
        Map<Integer, Bitmap> map = BITMAPS;
        Bitmap bitmap = map.get(Integer.valueOf(i));
        if (bitmap != null) {
            return bitmap;
        }
        Bitmap decodeResource = BitmapFactory.decodeResource(context.getResources(), i);
        if (decodeResource != null) {
            map.put(Integer.valueOf(i), decodeResource);
        }
        return decodeResource;
    }

    static String players(int i) {
        int i2 = i % 100;
        int i3 = i % 10;
        if (i2 >= 11 && i2 <= 14) {
            return "ИГРОКОВ";
        }
        if (i3 == 1) {
            return "ИГРОК";
        }
        if (i3 < 2 || i3 > 4) {
            return "ИГРОКОВ";
        }
        return "ИГРОКА";
    }

    static final class Radar extends View {
        private final float[][] blips;
        private final Paint p;
        boolean spin;
        private final long t0;

        Radar(Context context) {
            super(context);
            this.p = new Paint(1);
            this.t0 = SystemClock.uptimeMillis();
            this.blips = new float[][]{new float[]{0.55f, 0.6f}, new float[]{0.3f, 2.4f}, new float[]{0.75f, 4.1f}, new float[]{0.45f, 5.3f}};
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float min = (Math.min(width, height) / 2.0f) * 0.94f;
            float uptimeMillis = (SystemClock.uptimeMillis() - this.t0) / 1000.0f;
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new RadialGradient(f, f2, min, new int[]{MpLobby.shade(-1754834, 0.14f, 240), MpLobby.shade(-1754834, 0.08f, 240), MpLobby.shade(-1754834, 0.035f, 240)}, new float[]{0.0f, 0.7f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawCircle(f, f2, min, this.p);
            this.p.setShader(null);
            float f3 = this.spin ? (uptimeMillis * 110.0f) % 360.0f : 300.0f;
            canvas.save();
            canvas.rotate(f3, f, f2);
            int i = -38323;
            this.p.setShader(new SweepGradient(f, f2, new int[]{MpLobby.tint(-1754834, 0), MpLobby.tint(-1754834, 0), MpLobby.tint(-1754834, 102), MpLobby.tint(-38323, 204)}, new float[]{0.0f, 0.7f, 0.95f, 1.0f}));
            canvas.drawCircle(f, f2, min, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setColor(MpLobby.tint(-1754834, 85));
            this.p.setStrokeWidth(0.008f * min);
            float[] fArr = {0.3f, 0.55f, 0.8f};
            for (int i2 = 0; i2 < 3; i2++) {
                canvas.drawCircle(f, f2, fArr[i2] * min, this.p);
            }
            canvas.drawLine(f - min, f2, f + min, f2, this.p);
            canvas.drawLine(f, f2 - min, f, f2 + min, this.p);
            float f4 = min * 0.012f;
            this.p.setStrokeWidth(f4);
            this.p.setColor(MpLobby.tint(-1754834, 153));
            for (int i3 = 0; i3 < 72; i3++) {
                double radians = Math.toRadians(i3 * 5);
                float f5 = i3 % 6 == 0 ? 0.9f : 0.95f;
                canvas.drawLine(f + (((float) Math.cos(radians)) * min * f5), f2 + (((float) Math.sin(radians)) * min * f5), (((float) Math.cos(radians)) * min) + f, f2 + (((float) Math.sin(radians)) * min), this.p);
            }
            this.p.setStrokeWidth(0.03f * min);
            this.p.setColor(-1754834);
            this.p.setShadowLayer(min * 0.08f, 0.0f, 0.0f, -38323);
            canvas.drawCircle(f, f2, min, this.p);
            this.p.clearShadowLayer();
            if (this.spin) {
                this.p.setStyle(Paint.Style.FILL);
                float[][] fArr2 = this.blips;
                int length = fArr2.length;
                int i4 = 0;
                while (i4 < length) {
                    float[] fArr3 = fArr2[i4];
                    float degrees = (((f3 - ((float) Math.toDegrees(fArr3[1]))) % 360.0f) + 360.0f) % 360.0f;
                    if (degrees <= 160.0f) {
                        this.p.setColor(MpLobby.tint(i, Math.round((1.0f - (degrees / 160.0f)) * 255.0f)));
                        canvas.drawCircle((((float) Math.cos(fArr3[1])) * min * fArr3[0]) + f, f2 + (((float) Math.sin(fArr3[1])) * min * fArr3[0]), min * 0.035f, this.p);
                    }
                    i4++;
                    i = -38323;
                }
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(f4);
            this.p.setColor(-38323);
            double radians2 = Math.toRadians(f3);
            canvas.drawLine(f, f2, (((float) Math.cos(radians2)) * min) + f, f2 + (((float) Math.sin(radians2)) * min), this.p);
            if (this.spin || isShown()) {
                postInvalidateOnAnimation();
            }
        }
    }

    final class TopBar extends FrameLayout {
        private final TextView coins;
        private final TextView lvl;
        private final TextView nick;
        private final Portrait portrait;
        private final MpHq.RankBadge rank;
        private final TextView rankSub;
        private final TextView rankText;
        private final XpBar xp;

        TopBar(Context context) {
            super(context);
            setClipChildren(false);
            View view = new View(context) { // from class: ru.stalker.cop.MpLobby.TopBar.1
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 8, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.3f, MpLobby.ICE, this.pp);
                }
            };
            view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$TopBar$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MpLobby.TopBar.this.m2706lambda$new$0$rustalkercopMpLobby$TopBar(view2);
                }
            });
            CopHome.put(this, view, 0.0f, 6.0f, 30.0f, 32.0f);
            Portrait portrait = new Portrait(context);
            this.portrait = portrait;
            portrait.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$TopBar$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MpLobby.TopBar.this.m2707lambda$new$1$rustalkercopMpLobby$TopBar(view2);
                }
            });
            CopHome.put(this, portrait, 32.0f, 5.0f, 34.0f, 34.0f);
            TextView fit = MpLobby.fit(CopHome.label(context, "", 16.0f, MpLobby.ICE, MpLobby.COND, 0.06f));
            this.nick = fit;
            CopHome.put(this, fit, 76.0f, 13.0f, 110.0f, 22.0f);
            CopHome.put(this, new View(context) { // from class: ru.stalker.cop.MpLobby.TopBar.2
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 7, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.45f, -1754834, this.pp);
                }
            }, 190.0f, 10.0f, 24.0f, 24.0f);
            TextView fit2 = MpLobby.fit(CopHome.label(context, "", 11.0f, MpLobby.ICE, MpLobby.COND, 0.08f));
            this.lvl = fit2;
            CopHome.put(this, fit2, 220.0f, 8.0f, 90.0f, 16.0f);
            XpBar xpBar = new XpBar(context);
            this.xp = xpBar;
            CopHome.put(this, xpBar, 220.0f, 26.0f, 110.0f, 5.0f);
            MpHq.RankBadge rankBadge = new MpHq.RankBadge(context, 0);
            this.rank = rankBadge;
            rankBadge.setVisibility(8);
            CopHome.put(this, rankBadge, 342.0f, 5.0f, 34.0f, 34.0f);
            TextView fit3 = MpLobby.fit(CopHome.label(context, "", 12.5f, MpLobby.ICE, MpLobby.COND, 0.1f));
            this.rankText = fit3;
            CopHome.put(this, fit3, 380.0f, 7.0f, 170.0f, 18.0f);
            TextView fit4 = MpLobby.fit(CopHome.label(context, "", 9.5f, MpLobby.DIM, MpLobby.COND, 0.06f));
            this.rankSub = fit4;
            CopHome.put(this, fit4, 380.0f, 25.0f, 200.0f, 14.0f);
            View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$TopBar$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MpLobby.TopBar.this.m2708lambda$new$2$rustalkercopMpLobby$TopBar(view2);
                }
            };
            rankBadge.setOnClickListener(onClickListener);
            fit3.setOnClickListener(onClickListener);
            CopHome.put(this, new View(context) { // from class: ru.stalker.cop.MpLobby.TopBar.3
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 5, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.45f, -1525686, this.pp);
                }
            }, 652.0f, 10.0f, 24.0f, 24.0f);
            TextView fit5 = MpLobby.fit(CopHome.label(context, "", 15.0f, MpLobby.ICE, MpLobby.COND, 0.04f));
            this.coins = fit5;
            CopHome.put(this, fit5, 682.0f, 13.0f, 70.0f, 20.0f);
            View view2 = new View(context) { // from class: ru.stalker.cop.MpLobby.TopBar.4
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 6, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.4f, MpLobby.ICE, this.pp);
                }
            };
            view2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.MpLobby$TopBar$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    MpLobby.TopBar.this.m2709lambda$new$3$rustalkercopMpLobby$TopBar(view3);
                }
            });
            CopHome.put(this, view2, 758.0f, 8.0f, 30.0f, 28.0f);
            setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-536542461, 328451}));
        }

        /* renamed from: lambda$new$0$ru-stalker-cop-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m2706lambda$new$0$rustalkercopMpLobby$TopBar(View view) {
            if (MpLobby.this.back()) {
                return;
            }
            MpLobby.this.host.back();
        }

        /* renamed from: lambda$new$1$ru-stalker-cop-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m2707lambda$new$1$rustalkercopMpLobby$TopBar(View view) {
            MpLobby.this.m2683lambda$openSection$0$rustalkercopMpLobby(3);
            MpLobby mpLobby = MpLobby.this;
            mpLobby.show(mpLobby.hub);
        }

        /* renamed from: lambda$new$2$ru-stalker-cop-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m2708lambda$new$2$rustalkercopMpLobby$TopBar(View view) {
            if (MpLobby.this.me != null) {
                MpLobby mpLobby = MpLobby.this;
                mpLobby.showCard(mpLobby.me.optString("id"), MpLobby.this.fighter.me);
            }
        }

        /* renamed from: lambda$new$3$ru-stalker-cop-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m2709lambda$new$3$rustalkercopMpLobby$TopBar(View view) {
            MpLobby.this.host.openSettings();
        }

        void bind(JSONObject jSONObject, long j) {
            if (jSONObject == null) {
                this.portrait.set(SocialArt.avatar(getContext(), 1), false);
                this.nick.setText("ГОСТЬ");
                this.lvl.setText("НЕТ ПРОФИЛЯ");
                this.xp.k = 0.0f;
            } else {
                this.portrait.set(SocialArt.avatar(getContext(), jSONObject.optInt("portrait", 1)), false);
                this.nick.setText(jSONObject.optString("nick").toUpperCase(SocialViews.RU));
                long optLong = jSONObject.optLong("xp");
                int level = MpLobby.level(jSONObject);
                this.lvl.setText("УР. " + level);
                long levelStart = MpLobby.levelStart(level);
                this.xp.k = MpLobby.levelStart(level + 1) > levelStart ? Math.max(0.0f, Math.min(1.0f, (optLong - levelStart) / (r1 - levelStart))) : 1.0f;
            }
            this.xp.invalidate();
            this.coins.setText(j >= 0 ? String.format(Locale.ROOT, "%,d", Long.valueOf(j)).replace(',', ' ') : "—");
        }

        void bindRank(JSONObject jSONObject) {
            JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("mp");
            String str = "";
            if (optJSONObject == null) {
                this.rank.setVisibility(8);
                this.rankText.setText("");
                this.rankSub.setText("");
                return;
            }
            int rankOf = MpHq.rankOf(optJSONObject.optLong("points"));
            this.rank.idx = rankOf;
            this.rank.setVisibility(0);
            this.rank.invalidate();
            this.rankText.setText(MpHq.rankTitle(rankOf).toUpperCase(SocialViews.RU));
            this.rankText.setTextColor(MpHq.rankColor(rankOf));
            JSONObject optJSONObject2 = MpLobby.this.hq != null ? MpLobby.this.hq.optJSONObject("myWeek") : null;
            TextView textView = this.rankSub;
            String num = MpHq.num(optJSONObject.optLong("points"));
            if (optJSONObject2 != null) {
                str = "  ·  #" + optJSONObject2.optInt("place") + " НЕДЕЛИ";
            }
            textView.setText(num + " ОЧК. БОЯ" + str);
        }
    }

    static final class XpBar extends View {
        float k;
        private final Paint p;

        XpBar(Context context) {
            super(context);
            this.p = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            this.p.setColor(1442840575);
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, MpLobby.ACC_DARK, -38323, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width * this.k, height, this.p);
            this.p.setShader(null);
        }
    }

    final class SkinCard extends View {
        boolean big;
        final String desc;
        final String id;
        final String name;
        boolean owned;
        private final Paint paint;
        final int price;
        final String rank;
        private final RectF rect;
        private final Bitmap shot;
        boolean worn;

        SkinCard(MpLobby mpLobby, Context context, String str, String str2, String str3, int i, String str4) {
            this(context, str, str2, str3, i, str4, false);
        }

        SkinCard(Context context, String str, String str2, String str3, int i, String str4, boolean z) {
            super(context);
            Bitmap bitmap;
            this.paint = new Paint(3);
            this.rect = new RectF();
            this.big = z;
            this.id = str;
            this.name = str2;
            this.desc = str3;
            this.price = i;
            this.rank = str4;
            int identifier = context.getResources().getIdentifier("cop__skin_" + str, "drawable", "ru.stalker.soc");
            if (identifier != 0) {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inSampleSize = z ? 1 : 2;
                try {
                    bitmap = BitmapFactory.decodeResource(context.getResources(), identifier, options);
                } catch (Throwable unused) {
                }
                this.shot = bitmap;
            }
            bitmap = null;
            this.shot = bitmap;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            char c;
            int i2;
            float f;
            float f2;
            float f3;
            float f4;
            float f5;
            int i3;
            int px;
            String str;
            Canvas canvas2 = canvas;
            float width = getWidth();
            float height = getHeight();
            float px2 = MpLobby.this.px(6.0f);
            int rankColor = MpLobby.rankColor(this.rank);
            boolean equals = "legend".equals(this.rank);
            boolean equals2 = "elite".equals(this.rank);
            boolean z = this.price > 0;
            this.rect.set(0.0f, 0.0f, width, height);
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -14538965, -15855598, Shader.TileMode.CLAMP));
            canvas2.drawRoundRect(this.rect, px2, px2, this.paint);
            if (z) {
                this.paint.setShader(new RadialGradient(width / 2.0f, height * 0.62f, Math.max(width, height) * 0.62f, MpLobby.tint(rankColor, equals ? 102 : equals2 ? 76 : 48), MpLobby.tint(rankColor, 0), Shader.TileMode.CLAMP));
                canvas2.drawRoundRect(this.rect, px2, px2, this.paint);
            }
            this.paint.setShader(null);
            float px3 = this.big ? 0.0f : MpLobby.this.px(30.0f);
            Bitmap bitmap = this.shot;
            if (bitmap != null) {
                float width2 = bitmap.getWidth();
                float height2 = this.shot.getHeight();
                i = 16777215;
                float f6 = height - px3;
                float px4 = f6 - MpLobby.this.px(6.0f);
                float min = Math.min((width - MpLobby.this.px(4.0f)) / width2, px4 / height2);
                float f7 = width2 * min;
                float f8 = height2 * min;
                float f9 = (width - f7) / 2.0f;
                float px5 = MpLobby.this.px(4.0f) + (px4 - f8);
                canvas2.save();
                canvas2.clipRect(MpLobby.this.px(2.0f), MpLobby.this.px(2.0f), width - MpLobby.this.px(2.0f), f6);
                canvas2.drawBitmap(this.shot, (Rect) null, new RectF(f9, px5, f7 + f9, f8 + px5), this.paint);
                canvas2.restore();
                f = px2;
                i2 = rankColor;
                c = 0;
            } else {
                i = 16777215;
                this.paint.setColor((rankColor & 16777215) | 1073741824);
                float f10 = width / 2.0f;
                float px6 = MpLobby.this.px(14.0f);
                c = 0;
                float px7 = (height - px3) - MpLobby.this.px(12.0f);
                canvas2.drawCircle(f10, (0.12f * px7) + px6, 0.1f * px7, this.paint);
                float f11 = 0.17f * px7;
                canvas2.drawRoundRect(new RectF(f10 - f11, (0.25f * px7) + px6, f11 + f10, px6 + (0.68f * px7)), MpLobby.this.px(6.0f), MpLobby.this.px(6.0f), this.paint);
                float f12 = px7 * 0.13f;
                float f13 = (0.66f * px7) + px6;
                float f14 = 0.03f * px7;
                i2 = rankColor;
                float f15 = px7 + px6;
                f = px2;
                canvas2.drawRect(f10 - f12, f13, f10 - f14, f15, this.paint);
                canvas2 = canvas;
                canvas2.drawRect(f10 + f14, f13, f10 + f12, f15, this.paint);
            }
            if (equals && !this.big) {
                float uptimeMillis = (SystemClock.uptimeMillis() % 3400) / 3400.0f;
                if (uptimeMillis < 0.42f) {
                    float f16 = ((-width) * 0.7f) + (2.4f * width * (uptimeMillis / 0.42f));
                    int i4 = i;
                    this.paint.setShader(new LinearGradient(f16, 0.0f, f16 + (0.45f * width), height * 0.6f, new int[]{i4, 1191178952, i4}, (float[]) null, Shader.TileMode.CLAMP));
                    canvas2.drawRoundRect(this.rect, f, f, this.paint);
                    this.paint.setShader(null);
                }
                postInvalidateOnAnimation();
            }
            if (this.big) {
                f2 = 10.0f;
                f3 = height;
                f4 = 2.0f;
                f5 = width;
                i3 = i2;
            } else {
                float f17 = height - px3;
                this.paint.setShader(new LinearGradient(0.0f, f17 - MpLobby.this.px(18.0f), 0.0f, height, 0, -268435456, Shader.TileMode.CLAMP));
                f3 = height;
                f = f;
                i3 = i2;
                canvas2.drawRect(0.0f, f17 - MpLobby.this.px(18.0f), width, f3, this.paint);
                f5 = width;
                this.paint.setShader(null);
                this.paint.setColor(MpLobby.ICE);
                this.paint.setTypeface(MpLobby.COND);
                this.paint.setTextAlign(Paint.Align.CENTER);
                float px8 = MpLobby.this.px(12.0f);
                this.paint.setTextSize(px8);
                String upperCase = this.name.toUpperCase(SocialViews.RU);
                while (this.paint.measureText(upperCase) > f5 - MpLobby.this.px(8.0f) && px8 > MpLobby.this.px(8.0f)) {
                    px8 -= MpLobby.this.px(0.5f);
                    this.paint.setTextSize(px8);
                }
                f4 = 2.0f;
                float f18 = f5 / 2.0f;
                canvas2.drawText(upperCase, f18, f3 - MpLobby.this.px(16.0f), this.paint);
                f2 = 10.0f;
                this.paint.setTextSize(MpLobby.this.px(10.0f));
                if (this.worn) {
                    this.paint.setColor(MpLobby.GREEN);
                    canvas2.drawText("НАДЕТА", f18, f3 - MpLobby.this.px(5.0f), this.paint);
                } else if (this.owned) {
                    this.paint.setColor(MpLobby.DIM);
                    canvas2.drawText(this.price > 0 ? "КУПЛЕНА" : "НАДЕТЬ", f18, f3 - MpLobby.this.px(5.0f), this.paint);
                } else {
                    this.paint.setColor(MpLobby.GOLD);
                    canvas2.drawText(this.price + " ЖЕТОНОВ", f18, f3 - MpLobby.this.px(5.0f), this.paint);
                }
                if (z) {
                    if (equals) {
                        str = "ЛЕГЕНДА";
                    } else {
                        str = equals2 ? "ЭЛИТА" : "ОСОБАЯ";
                    }
                    this.paint.setTextSize(MpLobby.this.px(8.5f));
                    this.paint.setTextAlign(Paint.Align.LEFT);
                    float measureText = this.paint.measureText(str);
                    this.paint.setColor(MpLobby.tint(i3, 230));
                    canvas2.drawRoundRect(new RectF(MpLobby.this.px(6.0f), MpLobby.this.px(8.0f), MpLobby.this.px(6.0f) + measureText + MpLobby.this.px(10.0f), MpLobby.this.px(21.0f)), MpLobby.this.px(2.0f), MpLobby.this.px(2.0f), this.paint);
                    this.paint.setColor(-16053235);
                    canvas2.drawText(str, MpLobby.this.px(11.0f), MpLobby.this.px(18.0f), this.paint);
                }
                this.paint.setTextAlign(Paint.Align.RIGHT);
                this.paint.setTextSize(MpLobby.this.px(10.0f));
                this.paint.setColor(MpLobby.tint(z ? i3 : MpLobby.ICE, 204));
                canvas2.drawText("3D", f5 - MpLobby.this.px(7.0f), f17 - MpLobby.this.px(6.0f), this.paint);
                this.paint.setTextAlign(Paint.Align.CENTER);
            }
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(i3);
            canvas2.drawRoundRect(new RectF(MpLobby.this.px(f2), 0.0f, f5 - MpLobby.this.px(f2), MpLobby.this.px(3.0f)), MpLobby.this.px(1.5f), MpLobby.this.px(1.5f), this.paint);
            this.paint.setStyle(Paint.Style.STROKE);
            Paint paint = this.paint;
            if (this.worn) {
                px = MpLobby.this.px(f4);
            } else {
                MpLobby mpLobby = MpLobby.this;
                px = equals ? mpLobby.px(1.6f) : mpLobby.px(1.0f);
            }
            paint.setStrokeWidth(px);
            this.paint.setColor(this.worn ? MpLobby.GREEN : equals ? MpLobby.tint(MpLobby.GOLD, 208) : equals2 ? MpLobby.tint(i3, 144) : 822083583);
            this.rect.inset(MpLobby.this.px(0.5f), MpLobby.this.px(0.5f));
            canvas2.drawRoundRect(this.rect, f, f, this.paint);
            if (equals && !this.worn) {
                this.paint.setStrokeWidth(MpLobby.this.px(2.2f));
                this.paint.setColor(MpLobby.GOLD);
                float px9 = MpLobby.this.px(12.0f);
                float px10 = MpLobby.this.px(1.5f);
                float f19 = f3 - px10;
                float f20 = f19 - px9;
                canvas2.drawLine(px10, f20, px10, f19, this.paint);
                canvas.drawLine(px10, f19, px10 + px9, f19, this.paint);
                float f21 = f5 - px10;
                canvas.drawLine(f21 - px9, f19, f21, f19, this.paint);
                canvas.drawLine(f21, f19, f21, f20, this.paint);
            }
            if (this.owned || this.big) {
                return;
            }
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(MpLobby.this.px(1.4f));
            this.paint.setColor(MpLobby.GOLD);
            float px11 = f5 - MpLobby.this.px(15.0f);
            float px12 = MpLobby.this.px(12.0f);
            canvas.drawArc(new RectF(px11 - MpLobby.this.px(4.0f), px12 - MpLobby.this.px(5.0f), MpLobby.this.px(4.0f) + px11, MpLobby.this.px(3.0f) + px12), 180.0f, 180.0f, false, this.paint);
            this.paint.setStyle(Paint.Style.FILL);
            canvas.drawRoundRect(new RectF(px11 - MpLobby.this.px(5.5f), px12 - MpLobby.this.px(1.0f), px11 + MpLobby.this.px(5.5f), px12 + MpLobby.this.px(7.0f)), MpLobby.this.px(1.5f), MpLobby.this.px(1.5f), this.paint);
        }
    }

    static final class Portrait extends View {
        private Bitmap bmp;
        boolean online;
        private final Paint p;
        private boolean sel;

        Portrait(Context context) {
            super(context);
            this.p = new Paint(3);
            setClickable(true);
        }

        void set(Bitmap bitmap, boolean z) {
            this.bmp = bitmap;
            this.sel = z;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height);
            float f = (width - min) / 2.0f;
            float f2 = (height - min) / 2.0f;
            Bitmap bitmap = this.bmp;
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, (Rect) null, new RectF(f, f2, f + min, f2 + min), this.p);
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth((this.sel ? 0.08f : 0.04f) * min);
            this.p.setColor(this.sel ? -38323 : MpLobby.tint(-1754834, 170));
            canvas.drawRect(f, f2, f + min, f2 + min, this.p);
            this.p.setStyle(Paint.Style.FILL);
            if (this.online) {
                this.p.setColor(MpLobby.GREEN);
                float f3 = 0.86f * min;
                canvas.drawCircle(f + f3, f2 + f3, min * 0.1f, this.p);
            }
        }
    }

    static final class CheckRow extends View {
        final String name;
        boolean on;
        private final Paint p;
        final String type;

        CheckRow(Context context, String str, String str2) {
            super(context);
            this.p = new Paint(1);
            this.type = str;
            this.name = str2;
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float height = getHeight();
            float f = 0.62f * height;
            float f2 = (height - f) / 2.0f;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(0.06f * height);
            this.p.setColor(this.on ? -38323 : -1996488705);
            float f3 = height * 0.08f;
            float f4 = f3 + f;
            canvas.drawRect(f3, f2, f4, f2 + f, this.p);
            boolean z = this.on;
            int i = MpLobby.ICE;
            if (z) {
                this.p.setColor(MpLobby.ICE);
                this.p.setStrokeWidth(f3);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                float f5 = f3 + (f * 0.42f);
                float f6 = f2 + (0.75f * f);
                canvas.drawLine(f3 + (0.2f * f), f2 + (0.52f * f), f5, f6, this.p);
                canvas.drawLine(f5, f6, f3 + (0.82f * f), f2 + (f * 0.25f), this.p);
            }
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(0.42f * height);
            this.p.setLetterSpacing(0.04f);
            Paint paint = this.p;
            if (!this.on) {
                i = MpLobby.DIM;
            }
            paint.setColor(i);
            float f7 = f4 + (0.35f * height);
            MpLobby.shrink(this.p, this.name, (getWidth() - f7) - (0.1f * height));
            canvas.drawText(this.name, f7, (height / 2.0f) - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
        }
    }

    static final class Panel extends FrameLayout {
        private final Paint p;
        private final Path path;

        Panel(Context context) {
            super(context);
            this.p = new Paint(1);
            this.path = new Path();
            setWillNotDraw(false);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height) * 0.07f;
            this.path.reset();
            this.path.moveTo(0.0f, 0.0f);
            this.path.lineTo(width - min, 0.0f);
            this.path.lineTo(width, min);
            this.path.lineTo(width, height);
            this.path.lineTo(min, height);
            this.path.lineTo(0.0f, height - min);
            this.path.close();
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, MpLobby.PANEL_TOP, MpLobby.PANEL_BOTTOM, Shader.TileMode.CLAMP));
            canvas.drawPath(this.path, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.0f, 0.004f * width));
            this.p.setColor(MpLobby.tint(-1754834, 136));
            canvas.drawPath(this.path, this.p);
            this.p.setStrokeWidth(Math.max(2.0f, 0.01f * width));
            this.p.setColor(-1754834);
            canvas.drawLine(min * 0.6f, 0.0f, width * 0.32f, 0.0f, this.p);
        }
    }

    static final class Bar extends Drawable {
        private final int h;
        private final Paint p;
        private final int w;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -1;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        Bar(Context context) {
            Paint paint = new Paint();
            this.p = paint;
            this.w = Math.round(CopHome.dp(context, 3.0f));
            this.h = Math.round(CopHome.dp(context, 18.0f));
            paint.setColor(-1754834);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            canvas.drawRect(getBounds(), this.p);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.w;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.h;
        }
    }

    static final class Dot extends Drawable {
        private final Paint p;
        private final int s;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        Dot(Context context, int i) {
            Paint paint = new Paint(1);
            this.p = paint;
            this.s = Math.round(CopHome.dp(context, 7.0f));
            paint.setColor(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            canvas.drawCircle(bounds.exactCenterX(), bounds.exactCenterY(), this.s / 2.0f, this.p);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.s;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.s;
        }
    }

    static final class IconDrawable extends Drawable {
        private final int color;
        private final int kind;
        private final Paint p = new Paint(1);
        private final int s;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        IconDrawable(Context context, int i, int i2, float f) {
            this.kind = i;
            this.color = i2;
            this.s = Math.round(CopHome.dp(context, f));
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            Icons.draw(canvas, this.kind, bounds.exactCenterX(), bounds.exactCenterY(), this.s * 0.45f, this.color, this.p);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.s;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.s;
        }
    }

    static final class Icons {
        static final int BACK = 8;
        static final int BARS = 2;
        static final int CHEVRON = 7;
        static final int COIN = 5;
        static final int CROSSHAIR = 0;
        static final int CROWN = 12;
        static final int GEAR = 6;
        static final int GLOBE = 9;
        static final int PACK = 3;
        static final int PEOPLE = 4;
        static final int RIFLES = 1;
        static final int SIGNAL = 11;
        static final int TREFOIL = 10;

        Icons() {
        }

        static void draw(Canvas canvas, int i, float f, float f2, float f3, int i2, Paint paint) {
            Paint paint2 = paint;
            paint2.setShader(null);
            paint2.setColor(i2);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(0.16f * f3);
            paint2.setStrokeCap(Paint.Cap.ROUND);
            paint2.setStrokeJoin(Paint.Join.ROUND);
            Path path = new Path();
            int i3 = 0;
            switch (i) {
                case 0:
                    canvas.drawCircle(f, f2, 0.7f * f3, paint2);
                    float f4 = f3 * 0.35f;
                    canvas.drawLine(f - f3, f2, f - f4, f2, paint2);
                    paint2 = paint;
                    canvas.drawLine(f + f4, f2, f + f3, f2, paint2);
                    canvas.drawLine(f, f2 - f3, f, f2 - f4, paint2);
                    canvas.drawLine(f, f2 + f4, f, f2 + f3, paint2);
                    paint2.setStyle(Paint.Style.FILL);
                    canvas.drawCircle(f, f2, f3 * 0.12f, paint2);
                    break;
                case 1:
                    float f5 = f3 * 0.8f;
                    float f6 = f2 - f5;
                    float f7 = f2 + f3;
                    paint2 = paint;
                    canvas.drawLine(f - f3, f6, f + f5, f7, paint2);
                    canvas.drawLine(f + f3, f6, f - f5, f7, paint2);
                    float f8 = f3 * 0.65f;
                    float f9 = f2 - (0.2f * f3);
                    float f10 = f3 * 0.35f;
                    float f11 = f2 - (f3 * 0.5f);
                    canvas.drawLine(f - f8, f9, f - f10, f11, paint2);
                    canvas.drawLine(f + f8, f9, f + f10, f11, paint2);
                    break;
                case 2:
                    paint2.setStyle(Paint.Style.FILL);
                    float f12 = f3 * 0.45f;
                    float f13 = f2 + f3;
                    canvas.drawRect(f - f3, f2 + (f3 * 0.1f), f - f12, f13, paint2);
                    float f14 = f3 * 0.28f;
                    paint2 = paint;
                    canvas.drawRect(f - f14, f2 - (f3 * 0.4f), f + f14, f13, paint2);
                    canvas.drawRect(f + f12, f2 - f3, f + f3, f13, paint2);
                    break;
                case 3:
                    float f15 = 0.75f * f3;
                    float f16 = f - f15;
                    float f17 = f15 + f;
                    float f18 = 0.25f * f3;
                    path.addRoundRect(new RectF(f16, f2 - (f3 * 0.55f), f17, f2 + f3), f18, f18, Path.Direction.CW);
                    canvas.drawPath(path, paint2);
                    float f19 = f3 * 0.35f;
                    canvas.drawArc(new RectF(f - f19, f2 - f3, f19 + f, f2 - (0.3f * f3)), 180.0f, 180.0f, false, paint2);
                    float f20 = f2 + (0.15f * f3);
                    paint2 = paint;
                    canvas.drawLine(f16, f20, f17, f20, paint2);
                    break;
                case 4:
                    float f21 = f3 * 0.35f;
                    float f22 = 0.3f * f3;
                    canvas.drawCircle(f - f21, f2 - f21, f22, paint2);
                    canvas.drawCircle((f3 * 0.45f) + f, f2 - (f3 * 0.25f), 0.24f * f3, paint2);
                    float f23 = f3 * 0.05f;
                    canvas.drawArc(new RectF(f - f3, f2 + f23, f22 + f, (1.3f * f3) + f2), 180.0f, 180.0f, false, paint2);
                    paint2 = paint;
                    canvas.drawArc(new RectF(f + f23, (f3 * 0.1f) + f2, f + f3, (1.1f * f3) + f2), 200.0f, 140.0f, false, paint2);
                    break;
                case COIN /* 5 */:
                    paint2.setStyle(Paint.Style.FILL);
                    canvas.drawCircle(f, f2, f3, paint2);
                    paint2.setColor(-9759214);
                    drawTrefoil(canvas, f, f2, f3 * 0.62f, paint2);
                    break;
                case GEAR /* 6 */:
                    canvas.drawCircle(f, f2, 0.32f * f3, paint2);
                    while (i3 < BACK) {
                        double radians = Math.toRadians(i3 * 45);
                        canvas.drawLine((((float) Math.cos(radians)) * f3 * 0.62f) + f, (((float) Math.sin(radians)) * f3 * 0.62f) + f2, (((float) Math.cos(radians)) * f3) + f, (((float) Math.sin(radians)) * f3) + f2, paint2);
                        i3++;
                    }
                    canvas.drawCircle(f, f2, f3 * 0.65f, paint2);
                    break;
                case CHEVRON /* 7 */:
                    paint2.setStyle(Paint.Style.FILL);
                    while (i3 < 2) {
                        float f24 = (f2 - (f3 * 0.6f)) + (i3 * f3 * 0.65f);
                        path.reset();
                        float f25 = f - f3;
                        path.moveTo(f25, f24);
                        path.lineTo(f, (f3 * 0.55f) + f24);
                        float f26 = f + f3;
                        path.lineTo(f26, f24);
                        float f27 = (f3 * 0.35f) + f24;
                        path.lineTo(f26, f27);
                        path.lineTo(f, f24 + (0.9f * f3));
                        path.lineTo(f25, f27);
                        path.close();
                        canvas.drawPath(path, paint2);
                        i3++;
                    }
                    break;
                case BACK /* 8 */:
                    paint2.setStrokeWidth(f3 * 0.28f);
                    float f28 = f + (f3 * 0.4f);
                    float f29 = f - (f3 * 0.5f);
                    canvas.drawLine(f28, f2 - f3, f29, f2, paint2);
                    paint2 = paint;
                    canvas.drawLine(f29, f2, f28, f2 + f3, paint2);
                    break;
                case GLOBE /* 9 */:
                    canvas.drawCircle(f, f2, f3, paint2);
                    float f30 = f3 * 0.45f;
                    canvas.drawOval(new RectF(f - f30, f2 - f3, f30 + f, f2 + f3), paint2);
                    canvas.drawLine(f - f3, f2, f + f3, f2, paint2);
                    break;
                case TREFOIL /* 10 */:
                    paint2.setStyle(Paint.Style.STROKE);
                    paint2.setStrokeWidth(f3 * 0.12f);
                    canvas.drawCircle(f, f2, f3, paint2);
                    paint2.setStyle(Paint.Style.FILL);
                    drawTrefoil(canvas, f, f2, 0.78f * f3, paint2);
                    break;
                case SIGNAL /* 11 */:
                    paint2.setStyle(Paint.Style.FILL);
                    while (i3 < 4) {
                        float f31 = (f - f3) + (i3 * f3 * 0.55f);
                        float f32 = f2 + f3;
                        i3++;
                        canvas.drawRect(f31, f32 - ((i3 * f3) * 0.45f), (f3 * 0.35f) + f31, f32, paint2);
                    }
                    break;
                case CROWN /* 12 */:
                    paint2.setStyle(Paint.Style.FILL);
                    float f33 = f - f3;
                    float f34 = (0.6f * f3) + f2;
                    path.moveTo(f33, f34);
                    float f35 = f2 - (f3 * 0.5f);
                    path.lineTo(f33, f35);
                    float f36 = f3 * 0.45f;
                    path.lineTo(f - f36, f2);
                    path.lineTo(f, f2 - (f3 * 0.8f));
                    path.lineTo(f36 + f, f2);
                    float f37 = f + f3;
                    path.lineTo(f37, f35);
                    path.lineTo(f37, f34);
                    path.close();
                    canvas.drawPath(path, paint2);
                    break;
            }
            paint2.setStyle(Paint.Style.FILL);
        }

        private static void drawTrefoil(Canvas canvas, float f, float f2, float f3, Paint paint) {
            RectF rectF = new RectF(f - f3, f2 - f3, f + f3, f2 + f3);
            for (int i = 0; i < 3; i++) {
                canvas.drawArc(rectF, (i * 120) - 150, 60.0f, true, paint);
            }
            paint.setColor((paint.getColor() & 16777215) | (-16777216));
            canvas.drawCircle(f, f2, f3 * 0.2f, paint);
        }
    }
}
