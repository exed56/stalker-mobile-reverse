package ru.stalker.anomaly;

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
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.MpLobby;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class MpLobby {
    static final int ACC = -1140913;
    static final int ACC_DARK = -6268641;
    static final int ACC_HI = -16502;
    static final int ACC_ICON = -1122823;
    static final int ACC_TEXT = -1915659;
    static final int DIM = -6641746;
    private static final long FIND_MS = 7000;
    static final int GREEN = -11740828;
    static final int ICE = -1511694;
    static final int PANEL_BOTTOM = -268040698;
    static final int PANEL_TOP = -435352564;
    private static final String PREF_CHECKED = "mp_checked";
    private static final String PREF_MAP = "mp_map_";
    private static final String PREF_TYPE = "mp_type";
    static final int RED = -1140913;
    static final int RED_HI = -16502;
    private static final String RELAY_HOST = "5.181.108.174";
    private static final int RELAY_PORT = 5450;
    private static final boolean SOON = true;
    private static final int TAB_CUSTOM = 1;
    private static final int TAB_FIGHT = 0;
    private static final int TAB_FRIENDS = 4;
    private static final int TAB_GEAR = 3;
    private static final int TAB_TOP = 2;
    private final ImageView bg;
    private Plate change;
    private JSONObject coop;
    private final Context ctx;
    private View fightRight;
    private Plate go;
    private final Host host;
    private final FrameLayout hub;
    private int logSeq;
    private MapCard mapCard;
    private JSONObject me;
    private Plate modeHead;
    private final FrameLayout modes;
    private TextView onlineText;
    private LinearLayout partyList;
    private final SharedPreferences prefs;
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
    private final FrameLayout stage;
    private final FrameLayout tabBody;
    private final TextView toast;
    private final TopBar top;
    private String type;
    private boolean visible;
    static final Typeface COND = CsHome.COND;
    static final Typeface COND_REG = CsHome.COND_REG;
    private static final String[] TAB_NAMES = {"Бой", "Свои бои", "Рейтинг", "Снаряжение", "Друзья"};
    private static final int[] TAB_ICONS = {0, 1, 2, 3, 4};
    private static final Map<Integer, Bitmap> BITMAPS = new HashMap();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final StringBuilder log = new StringBuilder();
    private final String session = String.format(Locale.ROOT, "%016x", Long.valueOf(new SecureRandom().nextLong()));
    private long balance = -1;
    private int online = -1;
    private int ping = -1;
    private int tab = 0;
    private final Plate[] menu = new Plate[TAB_NAMES.length];
    private final List<ModeCard> cards = new ArrayList();
    private final List<CheckRow> checks = new ArrayList();
    private final Runnable poll = new Runnable() { // from class: ru.stalker.anomaly.MpLobby.1
        @Override // java.lang.Runnable
        public void run() {
            if (MpLobby.this.visible) {
                if (!MpLobby.this.searching) {
                    MpLobby.this.refresh();
                }
                MpLobby.this.ui.postDelayed(this, 15000L);
            }
        }
    };
    private final Runnable clock = new Runnable() { // from class: ru.stalker.anomaly.MpLobby.2
        @Override // java.lang.Runnable
        public void run() {
            if (MpLobby.this.searching) {
                long elapsedRealtime = (SystemClock.elapsedRealtime() - MpLobby.this.searchStart) / 1000;
                MpLobby.this.searchTime.setText(String.format(Locale.ROOT, "%02d:%02d", Long.valueOf(elapsedRealtime / 60), Long.valueOf(elapsedRealtime % 60)));
                MpLobby.this.ui.postDelayed(this, 250L);
            }
        }
    };
    private final Runnable hideToast = new AnonymousClass3();

    /* JADX INFO: Access modifiers changed from: private */
    interface Done {
        void done(ShopApi.Reply reply);
    }

    interface Host {
        void back();

        File gameDir();

        void openSettings();

        void openSocial();

        File shopDir();

        String startCoop(JSONObject jSONObject, String str);

        void startMpDownload(List<String> list);
    }

    static /* synthetic */ void lambda$cancelSearch$40(ShopApi.Reply reply) {
    }

    static /* synthetic */ void lambda$launchMine$37(ShopApi.Reply reply) {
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
        frameLayout.setClickable(SOON);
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
        TextView label = CsHome.label(context, "", 12.0f, ICE, COND, 0.04f);
        this.toast = label;
        label.setGravity(17);
        label.setPadding(px(16.0f), px(9.0f), px(16.0f), px(10.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-267383282);
        gradientDrawable.setStroke(px(1.0f), -1140913);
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
        this.visible = SOON;
        SocialApi.init(this.ctx, this.host.shopDir());
        JSONObject jSONObject = this.me;
        String optString = jSONObject != null ? jSONObject.optString("nick") : "пока не загружен";
        String str = this.host.gameDir() != null ? "есть" : "НЕТ";
        String str2 = this.type;
        log("лобби открыто: профиль " + optString + ", игра " + str + ", режим " + str2 + ", карта " + map(str2) + (have(map(this.type)) ? "" : " (нет в копии)"));
        refresh();
        measurePing();
        this.ui.removeCallbacks(this.poll);
        this.ui.postDelayed(this.poll, 15000L);
    }

    void openSection(String str) {
        final int indexOf = Arrays.asList("fight", "custom", "top", "gear", "friends").indexOf(str);
        if (indexOf >= 0) {
            this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MpLobby.this.m825lambda$openSection$0$rustalkeranomalyMpLobby(indexOf);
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
        if (this.searching) {
            cancelSearch(SOON);
            return SOON;
        }
        if (this.modes.getVisibility() == 0 || this.search.getVisibility() == 0) {
            show(this.hub);
            return SOON;
        }
        if (this.tab == 0) {
            return false;
        }
        m825lambda$openSection$0$rustalkeranomalyMpLobby(0);
        return SOON;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refresh() {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m830lambda$refresh$2$rustalkeranomalyMpLobby();
            }
        });
    }

    /* renamed from: lambda$refresh$2$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m830lambda$refresh$2$rustalkeranomalyMpLobby() {
        JSONObject jSONObject;
        JSONObject jSONObject2 = null;
        int i = -1;
        try {
            ShopApi.Reply reply = SocialApi.get("me?id=" + SocialApi.id(this.ctx));
            if (reply.body != null) {
                jSONObject = reply.ok() ? reply.body.optJSONObject("profile") : null;
                try {
                    JSONObject optJSONObject = reply.body.optJSONObject("counters");
                    i = optJSONObject != null ? optJSONObject.optInt("online", -1) : reply.body.optInt("online", -1);
                } catch (Exception e) {
                    e = e;
                    log("обновление: " + String.valueOf(e));
                    final JSONObject jSONObject3 = jSONObject2;
                    final long j = r4;
                    final int i2 = i;
                    final JSONObject jSONObject4 = jSONObject;
                    this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda31
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m829lambda$refresh$1$rustalkeranomalyMpLobby(jSONObject4, jSONObject3, j, i2);
                        }
                    });
                }
            } else {
                jSONObject = null;
            }
            ShopApi.Reply reply2 = ShopApi.get(this.host.shopDir(), "wallet?w=" + ShopApi.wallet(this.ctx));
            r4 = reply2.ok() ? reply2.body.optLong("balance", -1L) : -1L;
            if (jSONObject != null) {
                ShopApi.Reply reply3 = SocialApi.get("coop?me=" + jSONObject.optString("id") + "&g=anomaly");
                if (reply3.ok()) {
                    jSONObject2 = reply3.body;
                }
            }
        } catch (Exception e2) {
            e = e2;
            jSONObject = null;
        }
        final JSONObject jSONObject32 = jSONObject2;
        final long j2 = r4;
        final int i22 = i;
        final JSONObject jSONObject42 = jSONObject;
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m829lambda$refresh$1$rustalkeranomalyMpLobby(jSONObject42, jSONObject32, j2, i22);
            }
        });
    }

    /* renamed from: lambda$refresh$1$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m829lambda$refresh$1$rustalkeranomalyMpLobby(JSONObject jSONObject, JSONObject jSONObject2, long j, int i) {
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
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m824lambda$measurePing$4$rustalkeranomalyMpLobby();
            }
        });
    }

    /* renamed from: lambda$measurePing$4$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m824lambda$measurePing$4$rustalkeranomalyMpLobby() {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m823lambda$measurePing$3$rustalkeranomalyMpLobby(j);
            }
        });
    }

    /* renamed from: lambda$measurePing$3$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m823lambda$measurePing$3$rustalkeranomalyMpLobby(long j) {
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
        String map = map(this.type);
        this.modeHead.title = GameFiles.mpTypeName(this.type).toUpperCase(SocialViews.RU);
        this.modeHead.invalidate();
        this.mapCard.set(modeArt(this.type), GameFiles.dmMapName(map).toUpperCase(SocialViews.RU), have(map) ^ SOON);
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
        if (i != 0) {
            buildTab(i);
        }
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

    private static String mapOf(String str) {
        String typeOf = typeOf(str);
        if (typeOf == null) {
            return null;
        }
        return str.substring(typeOf.length() + 1);
    }

    private static String typeOf(String str) {
        int indexOf = str == null ? -1 : str.indexOf(58);
        if (indexOf <= 0 || !str.startsWith("mp_", indexOf + 1)) {
            return null;
        }
        return str.substring(0, indexOf);
    }

    private List<String> maps(String str) {
        return GameFiles.mpMapsAll(str);
    }

    private boolean have(String str) {
        return GameFiles.dmMapExists(this.host.gameDir(), str);
    }

    private String map(String str) {
        List<String> maps = maps(str);
        String string = this.prefs.getString(PREF_MAP + str, null);
        if (string != null && maps.contains(string)) {
            return string;
        }
        for (String str2 : maps) {
            if (have(str2)) {
                return str2;
            }
        }
        return maps.isEmpty() ? "mp_pool" : maps.get(0);
    }

    private int modeArt(String str) {
        str.hashCode();
        switch (str) {
            case "ah":
                return ru.stalker.soc.R.drawable.anomaly__lb_mode3;
            case "cta":
                return ru.stalker.soc.R.drawable.anomaly__an_hero2;
            case "tdm":
                return ru.stalker.soc.R.drawable.anomaly__an_hero3;
            default:
                return ru.stalker.soc.R.drawable.anomaly__an_hero1;
        }
    }

    private void buildHub() {
        this.stage.addView(this.hub, match());
        final int i = 0;
        while (true) {
            String[] strArr = TAB_NAMES;
            if (i < strArr.length) {
                Plate plate = new Plate(this.ctx, i == 0 ? ru.stalker.soc.R.drawable.anomaly__lb_menu_on : ru.stalker.soc.R.drawable.anomaly__lb_menu_off, strArr[i].toUpperCase(SocialViews.RU));
                plate.icon = TAB_ICONS[i];
                plate.textSp = 13.5f;
                plate.align = 8388611;
                plate.textLeft = 0.3f;
                plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m799lambda$buildHub$5$rustalkeranomalyMpLobby(i, view);
                    }
                });
                this.menu[i] = plate;
                CsHome.put(this.hub, plate, -6.0f, (i * 44) + 52, 178.0f, 40.0f);
                i++;
            } else {
                FrameLayout frameLayout = new FrameLayout(this.ctx);
                frameLayout.setClipChildren(false);
                this.fightRight = frameLayout;
                Plate plate2 = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_mode_head, "");
                this.modeHead = plate2;
                plate2.textSp = 17.0f;
                this.modeHead.align = 8388611;
                this.modeHead.textLeft = 0.08f;
                this.modeHead.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda2
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m800lambda$buildHub$6$rustalkeranomalyMpLobby(view);
                    }
                });
                CsHome.put(frameLayout, this.modeHead, 516.0f, 58.0f, 278.0f, 46.0f);
                MapCard mapCard = new MapCard(this.ctx);
                this.mapCard = mapCard;
                mapCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda3
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m801lambda$buildHub$7$rustalkeranomalyMpLobby(view);
                    }
                });
                CsHome.put(frameLayout, this.mapCard, 500.0f, 110.0f, 294.0f, 96.0f);
                Plate plate3 = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_small, "СМЕНИТЬ  ›");
                this.change = plate3;
                plate3.textSp = 10.0f;
                this.change.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda4
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m802lambda$buildHub$8$rustalkeranomalyMpLobby(view);
                    }
                });
                CsHome.put(frameLayout, this.change, 694.0f, 176.0f, 92.0f, 24.0f);
                Plate plate4 = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_go, "В БОЙ  ›");
                this.go = plate4;
                plate4.textSp = 34.0f;
                this.go.sub = "БЫСТРЫЙ ПОИСК";
                this.go.italic = SOON;
                this.go.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda5
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m803lambda$buildHub$9$rustalkeranomalyMpLobby(view);
                    }
                });
                CsHome.put(frameLayout, this.go, 508.0f, 222.0f, 288.0f, 82.0f);
                TextView fit = fit(CsHome.label(this.ctx, "", 10.5f, ICE, COND, 0.1f));
                this.onlineText = fit;
                fit.setGravity(8388629);
                CsHome.put(frameLayout, this.onlineText, 590.0f, 310.0f, 200.0f, 18.0f);
                this.hub.addView(frameLayout, match());
                this.hub.addView(this.tabBody, match());
                this.tabBody.setVisibility(8);
                return;
            }
        }
    }

    /* renamed from: lambda$buildHub$5$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m799lambda$buildHub$5$rustalkeranomalyMpLobby(int i, View view) {
        m825lambda$openSection$0$rustalkeranomalyMpLobby(i);
    }

    /* renamed from: lambda$buildHub$6$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m800lambda$buildHub$6$rustalkeranomalyMpLobby(View view) {
        show(this.modes);
    }

    /* renamed from: lambda$buildHub$7$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m801lambda$buildHub$7$rustalkeranomalyMpLobby(View view) {
        pickMap();
    }

    /* renamed from: lambda$buildHub$8$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m802lambda$buildHub$8$rustalkeranomalyMpLobby(View view) {
        pickMap();
    }

    /* renamed from: lambda$buildHub$9$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m803lambda$buildHub$9$rustalkeranomalyMpLobby(View view) {
        startSearch(Collections.singleton(this.type));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: selectTab, reason: merged with bridge method [inline-methods] */
    public void m825lambda$openSection$0$rustalkeranomalyMpLobby(int i) {
        this.tab = i;
        int i2 = 0;
        while (true) {
            Plate[] plateArr = this.menu;
            if (i2 >= plateArr.length) {
                break;
            }
            plateArr[i2].setImage(i2 == i ? ru.stalker.soc.R.drawable.anomaly__lb_menu_on : ru.stalker.soc.R.drawable.anomaly__lb_menu_off);
            this.menu[i2].invalidate();
            i2++;
        }
        if (i == 0) {
            this.tabBody.setVisibility(8);
            this.fightRight.setVisibility(0);
            this.bg.setImageResource(ru.stalker.soc.R.drawable.anomaly__lb_bg);
        } else {
            this.fightRight.setVisibility(8);
            this.tabBody.setVisibility(0);
            buildTab(i);
        }
    }

    private void buildTab(int i) {
        this.tabBody.removeAllViews();
        Panel panel = new Panel(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(18.0f), px(12.0f), px(18.0f), px(12.0f));
        panel.addView(linearLayout, match());
        CsHome.put(this.tabBody, panel, 196.0f, 52.0f, 590.0f, 300.0f);
        linearLayout.addView(fit(CsHome.label(this.ctx, TAB_NAMES[i].toUpperCase(SocialViews.RU), 18.0f, ICE, COND, 0.12f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(scrollView, layoutParams);
        if (this.me == null) {
            linearLayout2.addView(note("Чтобы сражаться в сети, заведите сталкера — профиль общий с «Сталкерами»: ник, портрет и уровень."));
            linearLayout2.addView(action("СОЗДАТЬ СТАЛКЕРА", new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda12
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m809lambda$buildTab$10$rustalkeranomalyMpLobby(view);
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

    /* renamed from: lambda$buildTab$10$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m809lambda$buildTab$10$rustalkeranomalyMpLobby(View view) {
        this.host.openSocial();
    }

    private void buildCustom(LinearLayout linearLayout) {
        linearLayout.addView(action("СОБРАТЬ БОЙ · " + GameFiles.mpTypeName(this.type).toUpperCase(SocialViews.RU) + " · " + GameFiles.dmMapName(map(this.type)).toUpperCase(SocialViews.RU), new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m794lambda$buildCustom$11$rustalkeranomalyMpLobby(view);
            }
        }));
        JSONObject jSONObject = this.coop;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("open");
        int i = 0;
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            final JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            String typeOf = optJSONObject == null ? null : typeOf(optJSONObject.optString("mode"));
            if (typeOf != null) {
                int i3 = i + 1;
                String substring = optJSONObject.optString("mode").substring(typeOf.length() + 1);
                String mpTypeName = GameFiles.mpTypeName(typeOf);
                String dmMapName = GameFiles.dmMapName(substring);
                String optString = optJSONObject.optJSONObject("host") == null ? "" : optJSONObject.optJSONObject("host").optString("nick");
                linearLayout.addView(roomRow(mpTypeName, dmMapName, optString, optJSONObject.optInt("size", 1) + "/" + optJSONObject.optInt("max", 8), new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda40
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MpLobby.this.m795lambda$buildCustom$12$rustalkeranomalyMpLobby(optJSONObject, view);
                    }
                }));
                i = i3;
            }
        }
        if (i == 0) {
            linearLayout.addView(note("Открытых боёв сейчас нет — соберите свой: он появится здесь у всех, и к нему подключатся."));
        }
    }

    /* renamed from: lambda$buildCustom$11$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m794lambda$buildCustom$11$rustalkeranomalyMpLobby(View view) {
        if (ready()) {
            String str = this.type;
            createAndStart(str, map(str), SOON, beginSearchUi("СОБИРАЮ БОЙ"));
        }
    }

    /* renamed from: lambda$buildCustom$12$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m795lambda$buildCustom$12$rustalkeranomalyMpLobby(JSONObject jSONObject, View view) {
        if (ready()) {
            joinAndStart(jSONObject, beginSearchUi("ВХОЖУ В БОЙ"));
        }
    }

    private void buildTop(final LinearLayout linearLayout) {
        linearLayout.addView(note("Лучшие бойцы — по числу убитых сталкеров во всех играх."));
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m811lambda$buildTop$14$rustalkeranomalyMpLobby(linearLayout);
            }
        });
    }

    /* renamed from: lambda$buildTop$14$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m811lambda$buildTop$14$rustalkeranomalyMpLobby(final LinearLayout linearLayout) {
        final JSONArray jSONArray = null;
        try {
            ShopApi.Reply reply = SocialApi.get("top?by=ks&g=all&p=all&me=" + this.me.optString("id"));
            if (reply.ok()) {
                jSONArray = reply.body.optJSONArray("list");
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m810lambda$buildTop$13$rustalkeranomalyMpLobby(jSONArray, linearLayout);
            }
        });
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0057, code lost:
    
        r8.addView(note("Нет связи с сервером."));
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0060, code lost:
    
        return;
     */
    /* renamed from: lambda$buildTop$13$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m810lambda$buildTop$13$rustalkeranomalyMpLobby(org.json.JSONArray r7, android.widget.LinearLayout r8) {
        /*
            r6 = this;
            int r0 = r6.tab
            r1 = 2
            if (r0 == r1) goto L6
            goto L60
        L6:
            r0 = 0
        L7:
            if (r7 == 0) goto L55
            int r1 = r7.length()
            if (r0 >= r1) goto L55
            r1 = 50
            if (r0 >= r1) goto L55
            org.json.JSONObject r1 = r7.optJSONObject(r0)
            java.lang.String r2 = "profile"
            org.json.JSONObject r2 = r1.optJSONObject(r2)
            if (r2 != 0) goto L20
            goto L52
        L20:
            java.lang.String r3 = "place"
            int r3 = r1.optInt(r3)
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            java.lang.String r5 = "#"
            r4.<init>(r5)
            r4.append(r3)
            java.lang.String r3 = r4.toString()
            java.lang.String r4 = "v"
            long r4 = r1.optLong(r4)
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            r1.append(r4)
            java.lang.String r4 = " УБИТО"
            r1.append(r4)
            java.lang.String r1 = r1.toString()
            android.view.View r1 = r6.personRow(r2, r3, r1)
            r8.addView(r1)
        L52:
            int r0 = r0 + 1
            goto L7
        L55:
            if (r7 != 0) goto L60
            java.lang.String r7 = "Нет связи с сервером."
            android.widget.TextView r7 = r6.note(r7)
            r8.addView(r7)
        L60:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.MpLobby.m810lambda$buildTop$13$rustalkeranomalyMpLobby(org.json.JSONArray, android.widget.LinearLayout):void");
    }

    private void buildGear(LinearLayout linearLayout) {
        linearLayout.addView(note("Облик бойца: портрет виден соперникам в лобби, в отряде и в «Сталкерах». Оружие и броню покупаете в бою."));
        int optInt = this.me.optInt("portrait", 1);
        LinearLayout linearLayout2 = null;
        final int i = 1;
        while (i <= 230) {
            if ((i - 1) % 10 == 0) {
                linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(54.0f));
                layoutParams.topMargin = px(6.0f);
                linearLayout.addView(linearLayout2, layoutParams);
            }
            Portrait portrait = new Portrait(this.ctx);
            portrait.set(SocialArt.avatar(this.ctx, i), i == optInt);
            portrait.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda29
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m798lambda$buildGear$15$rustalkeranomalyMpLobby(i, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams2.rightMargin = px(6.0f);
            linearLayout2.addView(portrait, layoutParams2);
            i++;
        }
    }

    /* renamed from: lambda$buildGear$15$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m798lambda$buildGear$15$rustalkeranomalyMpLobby(int i, View view) {
        savePortrait(i);
    }

    private void savePortrait(int i) {
        JSONObject jSONObject = this.me;
        if (jSONObject == null) {
            return;
        }
        final JSONObject body = SocialApi.body("nick", jSONObject.optString("nick"), "bio", this.me.optString("bio"), "faction", this.me.optString("faction"), "portrait", Integer.valueOf(i));
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m832lambda$savePortrait$17$rustalkeranomalyMpLobby(body);
            }
        });
    }

    /* renamed from: lambda$savePortrait$17$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m832lambda$savePortrait$17$rustalkeranomalyMpLobby(JSONObject jSONObject) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("me", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m831lambda$savePortrait$16$rustalkeranomalyMpLobby(reply);
            }
        });
    }

    /* renamed from: lambda$savePortrait$16$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m831lambda$savePortrait$16$rustalkeranomalyMpLobby(ShopApi.Reply reply) {
        if (reply == null || !reply.ok() || reply.body.optJSONObject("profile") == null) {
            say(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
            return;
        }
        this.me = reply.body.optJSONObject("profile");
        bindData();
        say("Облик бойца сохранён");
    }

    private void buildFriends(final LinearLayout linearLayout) {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m797lambda$buildFriends$19$rustalkeranomalyMpLobby(linearLayout);
            }
        });
    }

    /* renamed from: lambda$buildFriends$19$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m797lambda$buildFriends$19$rustalkeranomalyMpLobby(final LinearLayout linearLayout) {
        final JSONArray jSONArray = null;
        try {
            ShopApi.Reply reply = SocialApi.get("friends?id=" + this.me.optString("id"));
            if (reply.ok()) {
                jSONArray = reply.body.optJSONArray("friends");
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m796lambda$buildFriends$18$rustalkeranomalyMpLobby(jSONArray, linearLayout);
            }
        });
    }

    /* renamed from: lambda$buildFriends$18$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m796lambda$buildFriends$18$rustalkeranomalyMpLobby(JSONArray jSONArray, LinearLayout linearLayout) {
        if (this.tab != 4) {
            return;
        }
        int i = 0;
        for (int i2 = 0; jSONArray != null && i2 < jSONArray.length(); i2++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i2);
            if (optJSONObject != null) {
                i++;
                String str = optJSONObject.optBoolean("online") ? "● В СЕТИ" : "";
                linearLayout.addView(personRow(optJSONObject, str, "УР. " + optJSONObject.optInt("level", 1)));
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
            modeCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda41
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m804lambda$buildModes$20$rustalkeranomalyMpLobby(modeCard, view);
                }
            });
            this.cards.add(modeCard);
            CsHome.put(this.modes, modeCard, f + (i * 162.0f), 54.0f, 152.0f, 250.0f);
        }
        String[][] strArr2 = {new String[]{"СВОЙ БОЙ", String.valueOf(1)}, new String[]{"ОТКРЫТЫЕ БОИ", String.valueOf(9)}, new String[]{"ОТРЯД", String.valueOf(4)}};
        for (final int i2 = 0; i2 < 3; i2++) {
            Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_small, strArr2[i2][0]);
            plate.icon = Integer.parseInt(strArr2[i2][1]);
            plate.textSp = 11.5f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda42
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m805lambda$buildModes$21$rustalkeranomalyMpLobby(i2, view);
                }
            });
            CsHome.put(this.modes, plate, (i2 * 158) + 18, 324.0f, 150.0f, 44.0f);
        }
        Plate plate2 = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_find, "НАЙТИ БОЙ  »");
        plate2.textSp = 24.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda43
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m806lambda$buildModes$22$rustalkeranomalyMpLobby(view);
            }
        });
        CsHome.put(this.modes, plate2, 506.0f, 312.0f, 282.0f, 64.0f);
    }

    /* renamed from: lambda$buildModes$20$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m804lambda$buildModes$20$rustalkeranomalyMpLobby(ModeCard modeCard, View view) {
        boolean equals = this.type.equals(modeCard.type);
        setType(modeCard.type);
        if (equals) {
            show(this.hub);
        }
    }

    /* renamed from: lambda$buildModes$21$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m805lambda$buildModes$21$rustalkeranomalyMpLobby(int i, View view) {
        if (i == 2) {
            this.host.openSocial();
        } else {
            show(this.hub);
            m825lambda$openSection$0$rustalkeranomalyMpLobby(1);
        }
    }

    /* renamed from: lambda$buildModes$22$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m806lambda$buildModes$22$rustalkeranomalyMpLobby(View view) {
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
        frameLayout.setClickable(SOON);
        Panel panel = new Panel(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(16.0f), px(12.0f), px(16.0f), px(12.0f));
        panel.addView(linearLayout, match());
        linearLayout.addView(fit(CsHome.label(this.ctx, "КАРТА · " + GameFiles.mpTypeName(this.type).toUpperCase(SocialViews.RU), 16.0f, ICE, COND, 0.12f)));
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
            int i4 = str.equals(map) ? ru.stalker.soc.R.drawable.anomaly__lb_menu_on : ru.stalker.soc.R.drawable.anomaly__lb_small;
            String str2 = have ? "" : "↓ ";
            Plate plate = new Plate(context, i4, str2 + GameFiles.dmMapName(str).toUpperCase(SocialViews.RU));
            plate.textSp = 11.0f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m826lambda$pickMap$23$rustalkeranomalyMpLobby(str, frameLayout, view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams3.rightMargin = px(6.0f);
            linearLayout3.addView(plate, layoutParams3);
            i3++;
            i = -1;
            i2 = 0;
        }
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m827lambda$pickMap$24$rustalkeranomalyMpLobby(frameLayout, view);
            }
        });
        frameLayout.addView(panel, new FrameLayout.LayoutParams(px(560.0f), px(320.0f), 17));
        this.root.addView(frameLayout, match());
    }

    /* renamed from: lambda$pickMap$23$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m826lambda$pickMap$23$rustalkeranomalyMpLobby(String str, FrameLayout frameLayout, View view) {
        this.prefs.edit().putString(PREF_MAP + this.type, str).apply();
        this.root.removeView(frameLayout);
        bindData();
    }

    /* renamed from: lambda$pickMap$24$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m827lambda$pickMap$24$rustalkeranomalyMpLobby(FrameLayout frameLayout, View view) {
        this.root.removeView(frameLayout);
    }

    private void buildSearch() {
        this.stage.addView(this.search, match());
        Context context = this.ctx;
        Typeface typeface = COND;
        TextView fit = fit(CsHome.label(context, "СЕТЕВАЯ ИГРА", 22.0f, ICE, typeface, 0.06f));
        fit.setCompoundDrawablesRelativeWithIntrinsicBounds(new IconDrawable(this.ctx, 10, -1140913, 26.0f), (Drawable) null, (Drawable) null, (Drawable) null);
        fit.setCompoundDrawablePadding(px(10.0f));
        CsHome.put(this.search, fit, 18.0f, 10.0f, 300.0f, 32.0f);
        CsHome.put(this.search, CsHome.label(this.ctx, "ЗОНА ЖДЁТ", 9.0f, -1140913, typeface, 0.2f), 54.0f, 38.0f, 200.0f, 14.0f);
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
        CsHome.put(this.search, panel, 26.0f, 66.0f, 214.0f, 208.0f);
        Radar radar = new Radar(this.ctx);
        this.radar = radar;
        CsHome.put(this.search, radar, 282.0f, 42.0f, 236.0f, 236.0f);
        TextView fit2 = fit(CsHome.label(this.ctx, "ПОИСК БОЯ", 20.0f, ICE, typeface, 0.04f));
        this.searchTitle = fit2;
        fit2.setGravity(17);
        CsHome.put(this.search, this.searchTitle, 306.0f, 140.0f, 188.0f, 26.0f);
        TextView fit3 = fit(CsHome.label(this.ctx, "00:00", 24.0f, -16502, typeface, 0.04f));
        this.searchTime = fit3;
        fit3.setGravity(17);
        CsHome.put(this.search, this.searchTime, 330.0f, 168.0f, 140.0f, 30.0f);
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
            checkRow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m807lambda$buildSearch$25$rustalkeranomalyMpLobby(checkRow, view);
                }
            });
            this.checks.add(checkRow);
            linearLayout3.addView(checkRow, new LinearLayout.LayoutParams(-1, px(30.0f)));
        }
        TextView fit4 = fit(CsHome.label(this.ctx, "СЕРВЕР: ПЕТЕРБУРГ", 10.0f, GREEN, COND, 0.06f));
        this.serverText = fit4;
        fit4.setCompoundDrawablesRelativeWithIntrinsicBounds(new IconDrawable(this.ctx, 11, GREEN, 14.0f), (Drawable) null, (Drawable) null, (Drawable) null);
        this.serverText.setCompoundDrawablePadding(px(6.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        linearLayout3.addView(this.serverText, layoutParams);
        CsHome.put(this.search, panel2, 560.0f, 76.0f, 214.0f, 196.0f);
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_cancel, "ОТМЕНА");
        plate.textSp = 20.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MpLobby.this.m808lambda$buildSearch$26$rustalkeranomalyMpLobby(view);
            }
        });
        CsHome.put(this.search, plate, 296.0f, 300.0f, 208.0f, 54.0f);
    }

    /* renamed from: lambda$buildSearch$25$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m807lambda$buildSearch$25$rustalkeranomalyMpLobby(CheckRow checkRow, View view) {
        checkRow.on ^= SOON;
        if (checked().isEmpty()) {
            checkRow.on = SOON;
        }
        checkRow.invalidate();
        this.prefs.edit().putStringSet(PREF_CHECKED, checked()).apply();
    }

    /* renamed from: lambda$buildSearch$26$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m808lambda$buildSearch$26$rustalkeranomalyMpLobby(View view) {
        cancelSearch(SOON);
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
            this.partyList.addView(memberRow(jSONObject, SOON));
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
            Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_small, "+  ПОЗВАТЬ");
            plate.textSp = 12.0f;
            plate.align = 8388611;
            plate.textLeft = 0.12f;
            plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MpLobby.this.m793lambda$bindParty$27$rustalkeranomalyMpLobby(view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(40.0f));
            layoutParams.topMargin = px(6.0f);
            this.partyList.addView(plate, layoutParams);
        }
    }

    /* renamed from: lambda$bindParty$27$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m793lambda$bindParty$27$rustalkeranomalyMpLobby(View view) {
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
            m814lambda$findStep$28$rustalkeranomalyMpLobby(beginSearchUi("ПОИСК БОЯ"), checked());
        }
    }

    private int beginSearchUi(String str) {
        show(this.search);
        this.searching = SOON;
        this.searchStart = SystemClock.elapsedRealtime();
        this.searchRoom = null;
        this.searchTitle.setText(str);
        this.radar.spin = SOON;
        this.ui.removeCallbacks(this.clock);
        this.ui.post(this.clock);
        int i = this.searchSeq + 1;
        this.searchSeq = i;
        return i;
    }

    private boolean ready() {
        say("Сетевые бои в Anomaly скоро: готовим карты и правила под мод. Уже сейчас — в «Зове», «Тени» и «Небе»");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: findStep, reason: merged with bridge method [inline-methods] */
    public void m814lambda$findStep$28$rustalkeranomalyMpLobby(final int i, final Set<String> set) {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m816lambda$findStep$30$rustalkeranomalyMpLobby(i, set);
            }
        });
    }

    /* renamed from: lambda$findStep$30$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m816lambda$findStep$30$rustalkeranomalyMpLobby(final int i, final Set set) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("coop?me=" + this.me.optString("id") + "&g=anomaly");
            if (reply.ok()) {
                jSONObject = reply.body;
            }
        } catch (Exception e) {
            log("поиск: список боёв: " + String.valueOf(e));
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m815lambda$findStep$29$rustalkeranomalyMpLobby(i, jSONObject, set);
            }
        });
    }

    /* renamed from: lambda$findStep$29$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m815lambda$findStep$29$rustalkeranomalyMpLobby(final int i, JSONObject jSONObject, final Set set) {
        if (this.searching && i == this.searchSeq) {
            if (jSONObject != null) {
                this.coop = jSONObject;
            } else {
                log("поиск: список боёв не получен");
            }
            JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("open");
            JSONObject jSONObject2 = null;
            for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                String typeOf = optJSONObject == null ? null : typeOf(optJSONObject.optString("mode"));
                if (typeOf != null && set.contains(typeOf) && optJSONObject.optInt("size", 1) < optJSONObject.optInt("max", 8) && (jSONObject2 == null || optJSONObject.optInt("size") > jSONObject2.optInt("size"))) {
                    jSONObject2 = optJSONObject;
                }
            }
            log("поиск: открытых боёв " + (optJSONArray != null ? optJSONArray.length() : 0) + (jSONObject2 != null ? ", выбран " + jSONObject2.optString("id") + " " + jSONObject2.optString("mode") + " " + jSONObject2.optInt("size") + "/" + jSONObject2.optInt("max") : ", подходящих нет"));
            if (jSONObject2 != null) {
                this.searchTitle.setText("БОЙ НАЙДЕН");
                joinAndStart(jSONObject2, i);
            } else {
                if (SystemClock.elapsedRealtime() - this.searchStart >= FIND_MS) {
                    String str = (String) new ArrayList(set).get((int) (Math.random() * r11.size()));
                    this.searchTitle.setText("СОБИРАЮ БОЙ");
                    log("поиск: за 7 с боёв нет — собираю свой");
                    createAndStart(str, randomMap(str), SOON, i);
                    return;
                }
                this.ui.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda8
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m814lambda$findStep$28$rustalkeranomalyMpLobby(i, set);
                    }
                }, 2000L);
            }
        }
    }

    private String randomMap(String str) {
        ArrayList arrayList = new ArrayList();
        for (String str2 : maps(str)) {
            if (have(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList.isEmpty() ? map(str) : (String) arrayList.get((int) (Math.random() * arrayList.size()));
    }

    private void joinAndStart(JSONObject jSONObject, final int i) {
        log("вход в бой " + jSONObject.optString("id") + " " + jSONObject.optString("mode"));
        post(SocialApi.body("action", "join", "room", jSONObject.optString("id")), new Done() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda14
            @Override // ru.stalker.anomaly.MpLobby.Done
            public final void done(ShopApi.Reply reply) {
                MpLobby.this.m818lambda$joinAndStart$32$rustalkeranomalyMpLobby(i, reply);
            }
        });
    }

    /* renamed from: lambda$joinAndStart$32$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m818lambda$joinAndStart$32$rustalkeranomalyMpLobby(final int i, ShopApi.Reply reply) {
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
                this.ui.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m817lambda$joinAndStart$31$rustalkeranomalyMpLobby(i);
                    }
                }, 1500L);
                return;
            }
            m820lambda$launchMine$36$rustalkeranomalyMpLobby(i);
        }
    }

    /* renamed from: lambda$joinAndStart$31$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m817lambda$joinAndStart$31$rustalkeranomalyMpLobby(int i) {
        m814lambda$findStep$28$rustalkeranomalyMpLobby(i, checked());
    }

    private void createAndStart(final String str, final String str2, final boolean z, final int i) {
        log("сбор боя " + str + ":" + str2 + (have(str2) ? "" : " (карту нужно скачать)"));
        post(SocialApi.body("action", "create", "open", Boolean.valueOf(z), "mode", str + ":" + str2, "proto", 2), new Done() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda18
            @Override // ru.stalker.anomaly.MpLobby.Done
            public final void done(ShopApi.Reply reply) {
                MpLobby.this.m813lambda$createAndStart$34$rustalkeranomalyMpLobby(i, str, str2, z, reply);
            }
        });
    }

    /* renamed from: lambda$createAndStart$34$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m813lambda$createAndStart$34$rustalkeranomalyMpLobby(final int i, final String str, final String str2, final boolean z, ShopApi.Reply reply) {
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
                    this.ui.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda20
                        @Override // java.lang.Runnable
                        public final void run() {
                            MpLobby.this.m812lambda$createAndStart$33$rustalkeranomalyMpLobby(i, str, str2, z);
                        }
                    }, 5000L);
                    return;
                }
                say(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
                stopSearchUi();
                flushLog("ошибка сбора");
                return;
            }
            m820lambda$launchMine$36$rustalkeranomalyMpLobby(i);
        }
    }

    /* renamed from: lambda$createAndStart$33$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m812lambda$createAndStart$33$rustalkeranomalyMpLobby(int i, String str, String str2, boolean z) {
        if (this.searching && i == this.searchSeq) {
            createAndStart(str, str2, z, i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: launchMine, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m820lambda$launchMine$36$rustalkeranomalyMpLobby(final int i) {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m822lambda$launchMine$39$rustalkeranomalyMpLobby(i);
            }
        });
    }

    /* renamed from: lambda$launchMine$39$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m822lambda$launchMine$39$rustalkeranomalyMpLobby(final int i) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("coop?me=" + this.me.optString("id") + "&g=anomaly");
            if (reply.ok()) {
                jSONObject = reply.body;
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m821lambda$launchMine$38$rustalkeranomalyMpLobby(i, jSONObject);
            }
        });
    }

    /* renamed from: lambda$launchMine$38$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m821lambda$launchMine$38$rustalkeranomalyMpLobby(final int i, JSONObject jSONObject) {
        String str;
        if (this.searching && i == this.searchSeq) {
            JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("mine");
            if (optJSONObject == null) {
                log("своя комната не найдена (распущена?) — ищу другой бой");
                say("Бой распущен — ищу другой");
                m814lambda$findStep$28$rustalkeranomalyMpLobby(i, checked());
                return;
            }
            this.coop = jSONObject;
            if ("host".equals(optJSONObject.optString("role"))) {
                this.searchRoom = optJSONObject.optString("id");
            }
            String mapOf = mapOf(optJSONObject.optString("mode"));
            if (mapOf != null && !have(mapOf)) {
                downloadThen(mapOf, new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda35
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m819lambda$launchMine$35$rustalkeranomalyMpLobby(i);
                    }
                });
                return;
            }
            if (!"host".equals(optJSONObject.optString("role")) && optJSONObject.optBoolean("waitReady") && !optJSONObject.optBoolean("ready")) {
                this.searchTitle.setText("ЖДУ КОМАНДИРА");
                log("жду командира: комната " + optJSONObject.optString("id") + " ещё не открыта на пересылке");
                this.ui.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda36
                    @Override // java.lang.Runnable
                    public final void run() {
                        MpLobby.this.m820lambda$launchMine$36$rustalkeranomalyMpLobby(i);
                    }
                }, 2500L);
                return;
            }
            log("запуск игры: комната " + optJSONObject.optString("id") + " " + optJSONObject.optString("mode") + ", роль " + optJSONObject.optString("role") + ", игроков " + optJSONObject.optInt("size") + "/" + optJSONObject.optInt("max") + ", пересылка " + optJSONObject.optString("relay"));
            String optString = optJSONObject.optString("id");
            boolean equals = "host".equals(optJSONObject.optString("role"));
            this.searchRoom = null;
            stopSearchUi();
            show(this.hub);
            String startCoop = this.host.startCoop(optJSONObject, this.me.optString("nick"));
            if (startCoop != null) {
                if (equals) {
                    str = " — распускаю свой бой " + optString;
                } else {
                    str = "";
                }
                log("запуск не начался: " + startCoop + str);
                say(startCoop);
                if (equals) {
                    post(SocialApi.body("action", "leave", "room", optString), new Done() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda37
                        @Override // ru.stalker.anomaly.MpLobby.Done
                        public final void done(ShopApi.Reply reply) {
                            MpLobby.lambda$launchMine$37(reply);
                        }
                    });
                }
                flushLog("ошибка запуска");
                return;
            }
            flushLog("запуск боя");
        }
    }

    private void downloadThen(String str, Runnable runnable) {
        runnable.run();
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
            post(SocialApi.body("action", "leave", "room", str2), new Done() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda15
                @Override // ru.stalker.anomaly.MpLobby.Done
                public final void done(ShopApi.Reply reply) {
                    MpLobby.lambda$cancelSearch$40(reply);
                }
            });
        }
        this.searchRoom = null;
        if (z) {
            show(this.hub);
        }
    }

    private void stopSearchUi() {
        this.searching = false;
        this.radar.spin = false;
        this.ui.removeCallbacks(this.clock);
    }

    private void log(String str) {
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

    private void flushLog(String str) {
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
            this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    SocialApi.post("mp-log", body);
                }
            });
        }
    }

    private void post(final JSONObject jSONObject, final Done done) {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                MpLobby.this.m828lambda$post$43$rustalkeranomalyMpLobby(jSONObject, done);
            }
        });
    }

    /* renamed from: lambda$post$43$ru-stalker-anomaly-MpLobby, reason: not valid java name */
    /* synthetic */ void m828lambda$post$43$rustalkeranomalyMpLobby(JSONObject jSONObject, final Done done) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("coop", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$$ExternalSyntheticLambda24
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
            CsHome.put(frameLayout2, this.top, 0.0f, 0.0f, 800.0f, 44.0f);
        } else {
            frameLayout2 = frameLayout;
        }
        this.bg.setImageResource((frameLayout2 == this.hub && this.tab == 0) ? ru.stalker.soc.R.drawable.anomaly__lb_bg : ru.stalker.soc.R.drawable.anomaly__an_hero1);
        frameLayout2.setAlpha(0.0f);
        frameLayout2.animate().alpha(1.0f).setDuration(180L).start();
    }

    private FrameLayout screen() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setClipChildren(false);
        frameLayout.setVisibility(8);
        return frameLayout;
    }

    private void say(String str) {
        this.toast.setText(str);
        this.toast.setVisibility(0);
        this.toast.setAlpha(1.0f);
        this.ui.removeCallbacks(this.hideToast);
        this.ui.postDelayed(this.hideToast, 3000L);
    }

    /* renamed from: ru.stalker.anomaly.MpLobby$3, reason: invalid class name */
    class AnonymousClass3 implements Runnable {
        AnonymousClass3() {
        }

        /* renamed from: lambda$run$0$ru-stalker-anomaly-MpLobby$3, reason: not valid java name */
        /* synthetic */ void m833lambda$run$0$rustalkeranomalyMpLobby$3() {
            MpLobby.this.toast.setVisibility(8);
        }

        @Override // java.lang.Runnable
        public void run() {
            MpLobby.this.toast.animate().alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.MpLobby$3$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MpLobby.AnonymousClass3.this.m833lambda$run$0$rustalkeranomalyMpLobby$3();
                }
            }).start();
        }
    }

    private TextView note(String str) {
        TextView label = CsHome.label(this.ctx, str, 11.5f, DIM, COND_REG, 0.02f);
        label.setPadding(0, px(4.0f), 0, px(6.0f));
        return label;
    }

    private View action(String str, View.OnClickListener onClickListener) {
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_go, str);
        plate.textSp = 13.0f;
        plate.setOnClickListener(onClickListener);
        plate.setLayoutParams(new LinearLayout.LayoutParams(-1, px(46.0f)));
        return plate;
    }

    private TextView header(String str) {
        TextView fit = fit(CsHome.label(this.ctx, str, 16.0f, ICE, COND, 0.1f));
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
        linearLayout2.addView(fit(CsHome.label(context, str5, 12.5f, ICE, typeface, 0.04f)));
        linearLayout2.addView(fit(CsHome.label(this.ctx, "Командир: " + str3, 10.0f, DIM, COND_REG, 0.02f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(CsHome.label(this.ctx, str4, 12.0f, ICE, typeface, 0.04f));
        Plate plate = new Plate(this.ctx, ru.stalker.soc.R.drawable.anomaly__lb_small, "ВОЙТИ");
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

    private View personRow(JSONObject jSONObject, String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(8.0f), 0, px(10.0f), 0);
        linearLayout.setBackground(rowBg());
        if (str != null && !str.isEmpty()) {
            TextView label = CsHome.label(this.ctx, str, 11.0f, str.startsWith("●") ? GREEN : -16502, COND, 0.04f);
            label.setMinWidth(px(46.0f));
            linearLayout.addView(label);
        }
        Portrait portrait = new Portrait(this.ctx);
        portrait.set(SocialArt.avatar(this.ctx, jSONObject.optInt("portrait", 1)), false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(32.0f), px(32.0f));
        layoutParams.rightMargin = px(10.0f);
        linearLayout.addView(portrait, layoutParams);
        Context context = this.ctx;
        String optString = jSONObject.optString("nick");
        Typeface typeface = COND;
        linearLayout.addView(fit(CsHome.label(context, optString, 13.0f, ICE, typeface, 0.04f)), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(CsHome.label(this.ctx, str2, 11.0f, DIM, typeface, 0.06f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(42.0f));
        layoutParams2.topMargin = px(5.0f);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    private View memberRow(JSONObject jSONObject, boolean z) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(6.0f), 0, px(8.0f), 0);
        linearLayout.setBackground(rowBg());
        Portrait portrait = new Portrait(this.ctx);
        portrait.set(SocialArt.avatar(this.ctx, jSONObject.optInt("portrait", 1)), false);
        portrait.online = SOON;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(36.0f), px(36.0f));
        layoutParams.rightMargin = px(8.0f);
        linearLayout.addView(portrait, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        Context context = this.ctx;
        String upperCase = jSONObject.optString("nick").toUpperCase(SocialViews.RU);
        Typeface typeface = COND;
        linearLayout2.addView(fit(CsHome.label(context, upperCase, 13.0f, ICE, typeface, 0.04f)));
        linearLayout2.addView(fit(CsHome.label(this.ctx, "УР. " + level(jSONObject), 9.5f, DIM, typeface, 0.06f)));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (z) {
            linearLayout.addView(new View(this.ctx) { // from class: ru.stalker.anomaly.MpLobby.4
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

    private int px(float f) {
        return Math.round(CsHome.dp(this.ctx, f));
    }

    static int shade(int i, float f, int i2) {
        return Math.round((i & 255) * f) | (i2 << 24) | (Math.round(((i >> 16) & 255) * f) << 16) | (Math.round(((i >> 8) & 255) * f) << 8);
    }

    static TextView fit(TextView textView) {
        textView.setSingleLine(SOON);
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
            setClickable(MpLobby.SOON);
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
            String t = Lang.t(str);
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
            MpLobby.shrink(this.p, t, f - f2);
            float measureText = this.p.measureText(t);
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
            canvas2.drawText(t, f3, f6 - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
            if (this.sub != null) {
                this.p.setTypeface(MpLobby.COND);
                this.p.setTextSize(applyDimension * 0.3f);
                this.p.setLetterSpacing(0.14f);
                this.p.setColor(MpLobby.ACC_TEXT);
                String t2 = Lang.t(this.sub);
                MpLobby.shrink(this.p, t2, width - (min3 * 2.0f));
                canvas2.drawText(t2, (width - this.p.measureText(t2)) / 2.0f, height * 0.8f, this.p);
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
            setClickable(MpLobby.SOON);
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
            this.p.setColor(MpLobby.tint(-1140913, 136));
            canvas.drawPath(this.clip, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(height * 0.2f);
            this.p.setLetterSpacing(0.04f);
            this.p.setColor(MpLobby.ICE);
            this.p.setShadowLayer(height * 0.05f, 0.0f, 0.0f, -16777216);
            String str = this.download ? "↓ " : "";
            String str2 = str + Lang.t(this.name);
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
            setClickable(MpLobby.SOON);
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
                this.p.setColor(MpLobby.tint(-1140913, Math.round((sin * 70.0f) + 60.0f)));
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
            this.p.setColor(this.selected ? -16502 : 1442840575);
            canvas.drawPath(this.clip, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(width * 0.1f);
            this.p.setLetterSpacing(0.02f);
            this.p.setColor(MpLobby.ICE);
            this.p.setShadowLayer(0.02f * width, 0.0f, 0.0f, -16777216);
            List<String> wrap = wrap(Lang.t(this.title), f3 - (width * 0.12f));
            for (int i = 0; i < wrap.size(); i++) {
                float f7 = i;
                canvas.drawText(wrap.get(i), ((width * 0.05f) + f) - ((f7 * f) * 0.12f), (height * 0.1f) + (f7 * width * 0.115f), this.p);
            }
            this.p.setTextSize(width * 0.075f);
            this.p.setColor(-3550506);
            int i2 = this.count;
            String t = Lang.t(i2 > 0 ? i2 + " " + MpLobby.players(i2) : "ЖДЁТ ИГРОКОВ");
            MpLobby.shrink(this.p, t, width * 0.62f);
            float f8 = width * 0.14f;
            float f9 = height * 0.93f;
            Icons.draw(canvas, 4, f8, f9, width * 0.045f, -3550506, this.p);
            this.p.setStyle(Paint.Style.FILL);
            canvas.drawText(t, 0.22f * width, f9 - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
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
            this.p.setShader(new RadialGradient(f, f2, min, new int[]{MpLobby.shade(-1140913, 0.14f, 240), MpLobby.shade(-1140913, 0.08f, 240), MpLobby.shade(-1140913, 0.035f, 240)}, new float[]{0.0f, 0.7f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawCircle(f, f2, min, this.p);
            this.p.setShader(null);
            float f3 = this.spin ? (uptimeMillis * 110.0f) % 360.0f : 300.0f;
            canvas.save();
            canvas.rotate(f3, f, f2);
            int i = -16502;
            this.p.setShader(new SweepGradient(f, f2, new int[]{MpLobby.tint(-1140913, 0), MpLobby.tint(-1140913, 0), MpLobby.tint(-1140913, 102), MpLobby.tint(-16502, 204)}, new float[]{0.0f, 0.7f, 0.95f, 1.0f}));
            canvas.drawCircle(f, f2, min, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setColor(MpLobby.tint(-1140913, 85));
            this.p.setStrokeWidth(0.008f * min);
            float[] fArr = {0.3f, 0.55f, 0.8f};
            for (int i2 = 0; i2 < 3; i2++) {
                canvas.drawCircle(f, f2, fArr[i2] * min, this.p);
            }
            canvas.drawLine(f - min, f2, f + min, f2, this.p);
            canvas.drawLine(f, f2 - min, f, f2 + min, this.p);
            float f4 = min * 0.012f;
            this.p.setStrokeWidth(f4);
            this.p.setColor(MpLobby.tint(-1140913, 153));
            for (int i3 = 0; i3 < 72; i3++) {
                double radians = Math.toRadians(i3 * 5);
                float f5 = i3 % 6 == 0 ? 0.9f : 0.95f;
                canvas.drawLine(f + (((float) Math.cos(radians)) * min * f5), f2 + (((float) Math.sin(radians)) * min * f5), (((float) Math.cos(radians)) * min) + f, f2 + (((float) Math.sin(radians)) * min), this.p);
            }
            this.p.setStrokeWidth(0.03f * min);
            this.p.setColor(-1140913);
            this.p.setShadowLayer(min * 0.08f, 0.0f, 0.0f, -16502);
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
                    i = -16502;
                }
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(f4);
            this.p.setColor(-16502);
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
        private final XpBar xp;

        TopBar(Context context) {
            super(context);
            setClipChildren(false);
            View view = new View(context) { // from class: ru.stalker.anomaly.MpLobby.TopBar.1
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 8, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.3f, MpLobby.ICE, this.pp);
                }
            };
            view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$TopBar$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MpLobby.TopBar.this.m834lambda$new$0$rustalkeranomalyMpLobby$TopBar(view2);
                }
            });
            CsHome.put(this, view, 0.0f, 6.0f, 30.0f, 32.0f);
            Portrait portrait = new Portrait(context);
            this.portrait = portrait;
            portrait.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$TopBar$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MpLobby.TopBar.this.m835lambda$new$1$rustalkeranomalyMpLobby$TopBar(view2);
                }
            });
            CsHome.put(this, portrait, 32.0f, 5.0f, 34.0f, 34.0f);
            TextView fit = MpLobby.fit(CsHome.label(context, "", 16.0f, MpLobby.ICE, MpLobby.COND, 0.06f));
            this.nick = fit;
            CsHome.put(this, fit, 76.0f, 13.0f, 110.0f, 22.0f);
            CsHome.put(this, new View(context) { // from class: ru.stalker.anomaly.MpLobby.TopBar.2
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 7, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.45f, -1140913, this.pp);
                }
            }, 190.0f, 10.0f, 24.0f, 24.0f);
            TextView fit2 = MpLobby.fit(CsHome.label(context, "", 11.0f, MpLobby.ICE, MpLobby.COND, 0.08f));
            this.lvl = fit2;
            CsHome.put(this, fit2, 220.0f, 8.0f, 90.0f, 16.0f);
            XpBar xpBar = new XpBar(context);
            this.xp = xpBar;
            CsHome.put(this, xpBar, 220.0f, 26.0f, 110.0f, 5.0f);
            CsHome.put(this, new View(context) { // from class: ru.stalker.anomaly.MpLobby.TopBar.3
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 5, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.45f, -1525686, this.pp);
                }
            }, 652.0f, 10.0f, 24.0f, 24.0f);
            TextView fit3 = MpLobby.fit(CsHome.label(context, "", 15.0f, MpLobby.ICE, MpLobby.COND, 0.04f));
            this.coins = fit3;
            CsHome.put(this, fit3, 682.0f, 13.0f, 70.0f, 20.0f);
            View view2 = new View(context) { // from class: ru.stalker.anomaly.MpLobby.TopBar.4
                final Paint pp = new Paint(1);

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    Icons.draw(canvas, 6, getWidth() / 2.0f, getHeight() / 2.0f, getWidth() * 0.4f, MpLobby.ICE, this.pp);
                }
            };
            view2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MpLobby$TopBar$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    MpLobby.TopBar.this.m836lambda$new$2$rustalkeranomalyMpLobby$TopBar(view3);
                }
            });
            CsHome.put(this, view2, 758.0f, 8.0f, 30.0f, 28.0f);
            setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-536542461, 328451}));
        }

        /* renamed from: lambda$new$0$ru-stalker-anomaly-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m834lambda$new$0$rustalkeranomalyMpLobby$TopBar(View view) {
            if (MpLobby.this.back()) {
                return;
            }
            MpLobby.this.host.back();
        }

        /* renamed from: lambda$new$1$ru-stalker-anomaly-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m835lambda$new$1$rustalkeranomalyMpLobby$TopBar(View view) {
            MpLobby.this.m825lambda$openSection$0$rustalkeranomalyMpLobby(3);
            MpLobby mpLobby = MpLobby.this;
            mpLobby.show(mpLobby.hub);
        }

        /* renamed from: lambda$new$2$ru-stalker-anomaly-MpLobby$TopBar, reason: not valid java name */
        /* synthetic */ void m836lambda$new$2$rustalkeranomalyMpLobby$TopBar(View view) {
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
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, MpLobby.ACC_DARK, -16502, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width * this.k, height, this.p);
            this.p.setShader(null);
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
            setClickable(MpLobby.SOON);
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
            this.p.setColor(this.sel ? -16502 : MpLobby.tint(-1140913, 170));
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
            setClickable(MpLobby.SOON);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float height = getHeight();
            float f = 0.62f * height;
            float f2 = (height - f) / 2.0f;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(0.06f * height);
            this.p.setColor(this.on ? -16502 : -1996488705);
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
            String t = Lang.t(this.name);
            MpLobby.shrink(this.p, t, (getWidth() - f7) - (0.1f * height));
            canvas.drawText(t, f7, (height / 2.0f) - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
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
            setClickable(MpLobby.SOON);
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
            this.p.setColor(MpLobby.tint(-1140913, 136));
            canvas.drawPath(this.path, this.p);
            this.p.setStrokeWidth(Math.max(2.0f, 0.01f * width));
            this.p.setColor(-1140913);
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
            this.w = Math.round(CsHome.dp(context, 3.0f));
            this.h = Math.round(CsHome.dp(context, 18.0f));
            paint.setColor(-1140913);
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
            this.s = Math.round(CsHome.dp(context, 7.0f));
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
            this.s = Math.round(CsHome.dp(context, f));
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
                    paint2.setColor(-9749998);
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
                canvas.drawArc(rectF, (i * 120) - 150, 60.0f, MpLobby.SOON, paint);
            }
            paint.setColor((paint.getColor() & 16777215) | (-16777216));
            canvas.drawCircle(f, f2, f3 * 0.2f, paint);
        }
    }
}
